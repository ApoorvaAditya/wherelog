import 'package:app_auth/app_auth.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:wherelog/config/app_config.dart';

part 'account_bloc.freezed.dart';

/// What the account screen asks for.
@freezed
sealed class AccountEvent with _$AccountEvent {
  /// Show who is signed in, and follow sign-ins and sign-outs.
  const factory started() = AccountStarted;

  /// Sign in with [email] and [password].
  const factory signInRequested(AuthEmail email, AuthPassword password) =
      AccountSignInRequested;

  /// Make an account with [email] and [password], and sign in.
  const factory signUpRequested(AuthEmail email, AuthPassword password) =
      AccountSignUpRequested;

  /// Email a link to choose a new password.
  const factory resetRequested(AuthEmail email) = AccountResetRequested;

  /// Sign out. The marks stay on this device.
  const factory signOutRequested() = AccountSignOutRequested;

  /// The sign-in changed.
  const factory authChanged(AuthState auth) = AccountAuthChanged;
}

/// Something done that the person should hear about.
@freezed
sealed class AccountNotice with _$AccountNotice {
  /// The account was made; the server waits for [email] to be confirmed.
  const factory confirmationSent(AuthEmail email) = AccountConfirmationSent;

  /// A link to choose a new password went to [email].
  const factory resetSent(AuthEmail email) = AccountResetSent;
}

/// The account screen.
@freezed
sealed class AccountState with _$AccountState {
  /// This build has no sync server, so there is no account.
  const factory unavailable() = AccountUnavailable;

  /// Nobody is signed in. [busy] while a request runs; [failure] and
  /// [notice] say how the last one went.
  const factory signedOut({
    required bool busy,
    required Option<AuthFailure> failure,
    required Option<AccountNotice> notice,
  }) = AccountSignedOut;

  /// [user] is signed in, and the marks sync.
  const factory signedIn({
    required AuthUser user,
    required bool busy,
    required Option<AuthFailure> failure,
  }) = AccountSignedIn;
}

/// Signs in to, out of and up for the sync server.
@injectable
class AccountBloc extends Bloc<AccountEvent, AccountState> {
  /// Creates the bloc.
  new(this._auth, AppConfig config)
    : super(
        config.syncUrl.isSome()
            ? _stateOf(_auth.state)
            : const AccountState.unavailable(),
      ) {
    on<AccountStarted>(_onStarted, transformer: restartable());
    on<AccountEvent>(_onEvent, transformer: droppable());
  }

  final AuthService _auth;

  static AccountState _stateOf(AuthState auth) => switch (auth) {
    AuthSignedIn(:final user) || AuthRecoveringPassword(:final user) =>
      AccountState.signedIn(user: user, busy: false, failure: const None()),
    AuthSignedOut() => const AccountState.signedOut(
      busy: false,
      failure: None(),
      notice: None(),
    ),
  };

  Future<void> _onStarted(
    AccountStarted event,
    Emitter<AccountState> emit,
  ) async {
    if (state is AccountUnavailable) return;
    await emit.onEach<AuthState>(
      _auth.states,
      onData: (auth) => add(AccountEvent.authChanged(auth)),
    );
  }

  Future<void> _onEvent(AccountEvent event, Emitter<AccountState> emit) async {
    if (state is AccountUnavailable) return;
    switch (event) {
      case AccountStarted():
        return;
      case AccountAuthChanged(:final auth):
        emit(_stateOf(auth));
      case AccountSignInRequested(:final email, :final password):
        await _signedOut(
          emit,
          () async => (await _auth.signInWithPassword(
            email,
            password,
          )).map((_) => const None()),
        );
      case AccountSignUpRequested(:final email, :final password):
        await _signedOut(
          emit,
          () async => (await _auth.signUp(email, password)).map(
            (outcome) => switch (outcome) {
              SignedInAfterSignUp() => const None(),
              ConfirmationRequired(:final email) => Some(
                AccountNotice.confirmationSent(email),
              ),
            },
          ),
        );
      case AccountResetRequested(:final email):
        await _signedOut(
          emit,
          () async =>
              (await _auth.requestPasswordReset(email))
                  .map((_) => Some(AccountNotice.resetSent(email))),
        );
      case AccountSignOutRequested():
        if (state case final AccountSignedIn signedIn) {
          emit(signedIn.copyWith(busy: true));
          final result = await _auth.signOut();
          emit(
            result.match(
              (failure) =>
                  signedIn.copyWith(busy: false, failure: Some(failure)),
              (_) => _stateOf(const AuthState.signedOut()),
            ),
          );
        }
    }
  }

  Future<void> _signedOut(
    Emitter<AccountState> emit,
    Future<Either<AuthFailure, Option<AccountNotice>>> Function() run,
  ) async {
    if (state case final AccountSignedOut signedOut) {
      emit(
        signedOut.copyWith(
          busy: true,
          failure: const None(),
          notice: const None(),
        ),
      );
      final result = await run();
      emit(
        result.match(
          (failure) => signedOut.copyWith(
            busy: false,
            failure: Some(failure),
            notice: const None(),
          ),
          // A sign-in shows the account; anything else stays signed out
          // with what happened.
          (notice) => _auth.state is AuthSignedIn
              ? _stateOf(_auth.state)
              : signedOut.copyWith(
                  busy: false,
                  failure: const None(),
                  notice: notice,
                ),
        ),
      );
    }
  }
}
