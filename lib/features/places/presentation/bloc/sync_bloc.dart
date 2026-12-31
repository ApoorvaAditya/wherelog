import 'package:app_auth/app_auth.dart';
import 'package:app_core/app_core.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:wherelog/features/places/application/sync_visits.dart';
import 'package:wherelog/features/places/domain/failures/sync_failure.dart';
import 'package:wherelog/features/places/domain/services/place_log.dart';

part 'sync_bloc.freezed.dart';

/// What the places screen asks of sync.
@freezed
sealed class SyncEvent with _$SyncEvent {
  /// Sync now if someone is signed in, and again each time someone signs in.
  const factory started() = SyncStarted;

  /// The marks here changed: sync if someone is signed in.
  const factory requested() = SyncRequested;

  /// Someone signed in or out.
  const factory signedInChanged(AuthState auth) = SyncSignedInChanged;
}

/// Where sync stands.
@freezed
abstract class SyncState with _$SyncState {
  /// [signedIn] says whether there is anyone to sync for; [failure] is the
  /// last sync that failed; [log] the marks after the last sync that brought
  /// any in.
  const factory({
    required bool signedIn,
    required Option<SyncFailure> failure,
    required Option<PlaceLog> log,
  }) = _SyncState;
}

/// Syncs the marks whenever someone signs in and whenever they change.
@injectable
class SyncBloc extends Bloc<SyncEvent, SyncState> {
  /// Creates the bloc.
  new(this._sync, this._auth)
    : super(const SyncState(signedIn: false, failure: None(), log: None())) {
    on<SyncStarted>(_onStarted, transformer: restartable());
    on<SyncRequested>(_onRequested, transformer: sequential());
    on<SyncSignedInChanged>(_onSignedInChanged, transformer: sequential());
  }

  final SyncVisits _sync;
  final AuthService _auth;

  Future<void> _onStarted(SyncStarted event, Emitter<SyncState> emit) async {
    add(SyncEvent.signedInChanged(_auth.state));
    await emit.onEach<AuthState>(
      _auth.states,
      onData: (auth) => add(SyncEvent.signedInChanged(auth)),
    );
  }

  Future<void> _onSignedInChanged(
    SyncSignedInChanged event,
    Emitter<SyncState> emit,
  ) async {
    final signedIn = switch (event.auth) {
      AuthSignedIn() || AuthRecoveringPassword() => true,
      AuthSignedOut() => false,
    };
    emit(state.copyWith(signedIn: signedIn));
    if (signedIn) await _run(emit);
  }

  Future<void> _onRequested(
    SyncRequested event,
    Emitter<SyncState> emit,
  ) async {
    if (state.signedIn) await _run(emit);
  }

  Future<void> _run(Emitter<SyncState> emit) async {
    final result = await _sync(const NoParams());
    emit(
      result.match(
        (failure) => state.copyWith(failure: Some(failure)),
        (report) => state.copyWith(
          failure: const None(),
          log: report.pulled > 0 ? Some(report.log) : state.log,
        ),
      ),
    );
  }
}
