import 'package:app_auth/app_auth.dart';
import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:pocketbase/pocketbase.dart';

/// The collection PocketBase keeps its users in.
const String usersCollection = 'users';

/// [AuthService] over a PocketBase server's users, with email and password.
/// The sign-in is kept in secure storage by the server's auth store, so it
/// is restored on the next run. Never throws.
final class PocketBaseAuthService implements AuthService {
  /// Signs in to [_client], logging through [_logger].
  const new(this._client, this._logger);

  final PocketBase _client;
  final AppLogger _logger;

  @override
  AuthState get state => stateOf(_client.authStore);

  // A refreshed token must not look like a new sign-in to listeners.
  @override
  Stream<AuthState> get states => _client.authStore.onChange
      .map((_) => stateOf(_client.authStore))
      .distinct();

  /// Who [store] says is signed in.
  static AuthState stateOf(AuthStore store) =>
      Option.fromNullable(store.record)
          .filter((_) => store.isValid)
          .flatMap(userOf)
          .match(() => const AuthState.signedOut(), AuthState.signedIn);

  /// The person [record] stands for, or `None` for a malformed record.
  static Option<AuthUser> userOf(RecordModel record) =>
      UserId.create(record.id).toOption().map(
        (id) => AuthUser(
          id: id,
          email: AuthEmail.create(record.getStringValue('email')).toOption(),
          emailConfirmed: record.getBoolValue('verified'),
        ),
      );

  /// What [error] means to the person signing in.
  static AuthFailure failureOf(ClientException error) {
    if (error.isAbort || error.statusCode == 0) {
      return const AuthFailure.unavailable();
    }
    final fields = switch (error.response['data']) {
      final Map<String, dynamic> data => data,
      _ => const <String, dynamic>{},
    };
    String? codeOf(String field) => switch (fields[field]) {
      {'code': final String code} => code,
      _ => null,
    };
    return switch (error.statusCode) {
      400 when codeOf('email') == 'validation_not_unique' =>
        const AuthFailure.emailAlreadyRegistered(),
      400 when codeOf('password') != null => const AuthFailure.weakPassword(),
      400 => const AuthFailure.invalidCredentials(),
      401 || 404 => const AuthFailure.notSignedIn(),
      403 => const AuthFailure.emailNotConfirmed(),
      429 => const AuthFailure.rateLimited(),
      >= 500 => const AuthFailure.unavailable(),
      _ => const AuthFailure.failed(),
    };
  }

  Future<Either<AuthFailure, T>> _guard<T>(
    String what,
    Future<Either<AuthFailure, T>> Function() run,
  ) async {
    try {
      return await run();
    } on ClientException catch (error) {
      return left(failureOf(error));
    } on Object catch (error, stackTrace) {
      _logger.error('Could not $what', error: error, stackTrace: stackTrace);
      return left(const AuthFailure.failed());
    }
  }

  RecordService get _users => _client.collection(usersCollection);

  @override
  Future<Either<AuthFailure, SignUpOutcome>> signUp(
    AuthEmail email,
    AuthPassword password,
  ) => _guard('sign up', () async {
    final _ = await _users.create(
      body: {
        'email': email.value,
        'password': password.value,
        'passwordConfirm': password.value,
      },
    );
    // A server that only lets verified people in refuses the sign-in.
    final signedIn = await signInWithPassword(email, password);
    return right(
      signedIn.match(
        (_) => SignUpOutcome.confirmationRequired(email),
        SignUpOutcome.signedIn,
      ),
    );
  });

  @override
  Future<Either<AuthFailure, AuthUser>> signInWithPassword(
    AuthEmail email,
    AuthPassword password,
  ) => _guard('sign in', () async {
    final auth = await _users.authWithPassword(email.value, password.value);
    return userOf(auth.record).toEither(() => const AuthFailure.failed());
  });

  @override
  Future<Either<AuthFailure, Unit>> signInWithOAuth(
    OAuthProvider provider,
  ) async => left(const AuthFailure.failed());

  @override
  Future<Either<AuthFailure, Unit>> requestPasswordReset(AuthEmail email) =>
      _guard('request a password reset', () async {
        await _users.requestPasswordReset(email.value);
        return right(unit);
      });

  // PocketBase changes a password from the link its reset email sends, so
  // the app never sets one itself.
  @override
  Future<Either<AuthFailure, Unit>> updatePassword(
    AuthPassword password,
  ) async => left(const AuthFailure.failed());

  @override
  Future<Either<AuthFailure, Unit>> refreshSession() =>
      _guard('refresh the sign-in', () async {
        if (!_client.authStore.isValid) {
          return left(const AuthFailure.notSignedIn());
        }
        final _ = await _users.authRefresh();
        return right(unit);
      });

  @override
  Future<Either<AuthFailure, Unit>> signOut() async {
    _client.authStore.clear();
    return right(unit);
  }

  @override
  Future<Option<AccessToken>> accessToken() async =>
      Option.of(_client.authStore.token)
          .filter((_) => _client.authStore.isValid)
          .flatMap((token) => AccessToken.create(token).toOption());
}

/// [AuthService] for a build with no sync server: always signed out, and
/// every sign-in is unavailable.
final class NoAuthService implements AuthService {
  /// Creates the service.
  const new();

  @override
  AuthState get state => const AuthState.signedOut();

  @override
  Stream<AuthState> get states => const Stream.empty();

  @override
  Future<Either<AuthFailure, SignUpOutcome>> signUp(
    AuthEmail email,
    AuthPassword password,
  ) async => left(const AuthFailure.unavailable());

  @override
  Future<Either<AuthFailure, AuthUser>> signInWithPassword(
    AuthEmail email,
    AuthPassword password,
  ) async => left(const AuthFailure.unavailable());

  @override
  Future<Either<AuthFailure, Unit>> signInWithOAuth(
    OAuthProvider provider,
  ) async => left(const AuthFailure.unavailable());

  @override
  Future<Either<AuthFailure, Unit>> requestPasswordReset(
    AuthEmail email,
  ) async => left(const AuthFailure.unavailable());

  @override
  Future<Either<AuthFailure, Unit>> updatePassword(
    AuthPassword password,
  ) async => left(const AuthFailure.unavailable());

  @override
  Future<Either<AuthFailure, Unit>> refreshSession() async =>
      left(const AuthFailure.notSignedIn());

  @override
  Future<Either<AuthFailure, Unit>> signOut() async => right(unit);

  @override
  Future<Option<AccessToken>> accessToken() async => const None();
}
