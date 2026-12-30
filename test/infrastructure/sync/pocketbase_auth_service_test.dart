import 'dart:convert';

import 'package:app_auth/app_auth.dart';
import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pocketbase/pocketbase.dart';
import 'package:wherelog/infrastructure/sync/pocketbase_auth_service.dart';

import '../../helpers/pocketbase_server.dart';

class _MockLogger extends Mock implements AppLogger;

final class _BrokenStore extends AuthStore {
  @override
  void save(String newToken, RecordModel? newRecord) =>
      throw StateError('no keychain');
}

AuthEmail _email() =>
    AuthEmail.create('apoorva@example.com').getOrElse((f) => fail('$f'));

AuthPassword _password() =>
    AuthPassword.create('correct horse').getOrElse((f) => fail('$f'));

void main() {
  late FakePocketBase server;
  late PocketBase client;
  late _MockLogger logger;
  late PocketBaseAuthService auth;

  setUp(() {
    server = FakePocketBase((_) => (404, {'message': 'Not found'}));
    client = PocketBase(
      'https://sync.example.com',
      httpClientFactory: server.client,
    );
    logger = _MockLogger();
    auth = PocketBaseAuthService(client, logger);
  });

  (int, Object?) signedIn(SeenRequest _) =>
      (200, {'token': validToken, 'record': userRecord()});

  test('starts signed out, and signs in with email and password', () async {
    expect(auth.state, const AuthState.signedOut());
    server.answer = signedIn;
    final states = auth.states.take(1).toList();
    final user = (await auth.signInWithPassword(
      _email(),
      _password(),
    )).getOrElse((f) => fail('$f'));
    expect(user.id.value, 'user12345');
    expect(user.email.map((e) => e.value), const Some('apoorva@example.com'));
    expect(user.emailConfirmed, isTrue);
    expect(auth.state, AuthState.signedIn(user));
    expect(await states, [AuthState.signedIn(user)]);
    expect(
      server.seen.single.path,
      '/api/collections/users/auth-with-password',
    );
    expect(server.seen.single.body, {
      'identity': 'apoorva@example.com',
      'password': 'correct horse',
    });
    expect(
      (await auth.accessToken()).map((token) => token.value),
      Some(validToken),
    );
  });

  test('signs up, then in', () async {
    server.answer = (request) => switch (request.path) {
      '/api/collections/users/records' => (200, userRecord(verified: false)),
      _ => signedIn(request),
    };
    final outcome = (await auth.signUp(
      _email(),
      _password(),
    )).getOrElse((f) => fail('$f'));
    expect(outcome, isA<SignedInAfterSignUp>());
    expect(server.seen.first.body, {
      'email': 'apoorva@example.com',
      'password': 'correct horse',
      'passwordConfirm': 'correct horse',
    });
  });

  test('a sign-up the server will not sign in waits for the email', () async {
    server.answer = (request) => switch (request.path) {
      '/api/collections/users/records' => (200, userRecord(verified: false)),
      _ => (403, {'message': 'Please verify your email.'}),
    };
    expect(
      await auth.signUp(_email(), _password()),
      right<AuthFailure, SignUpOutcome>(
        SignUpOutcome.confirmationRequired(_email()),
      ),
    );
  });

  test('server answers are named failures', () async {
    for (final (status, data, failure) in [
      (
        400,
        {
          'email': {'code': 'validation_not_unique'},
        },
        const AuthFailure.emailAlreadyRegistered(),
      ),
      (
        400,
        {
          'password': {'code': 'validation_length_out_of_range'},
        },
        const AuthFailure.weakPassword(),
      ),
      (400, const <String, dynamic>{}, const AuthFailure.invalidCredentials()),
      (401, const <String, dynamic>{}, const AuthFailure.notSignedIn()),
      (403, const <String, dynamic>{}, const AuthFailure.emailNotConfirmed()),
      (429, const <String, dynamic>{}, const AuthFailure.rateLimited()),
      (503, const <String, dynamic>{}, const AuthFailure.unavailable()),
      (418, const <String, dynamic>{}, const AuthFailure.failed()),
    ]) {
      server.answer = (_) => (status, {'message': 'no', 'data': data});
      expect(
        await auth.signUp(_email(), _password()),
        left<AuthFailure, SignUpOutcome>(failure),
        reason: '$status $data',
      );
    }
    expect(
      PocketBaseAuthService.failureOf(ClientException(response: {'data': 1})),
      const AuthFailure.unavailable(),
    );
  });

  test('anything else is logged and failed', () async {
    server.answer = signedIn;
    auth = PocketBaseAuthService(
      PocketBase(
        'https://sync.example.com',
        authStore: _BrokenStore(),
        httpClientFactory: server.client,
      ),
      logger,
    );
    expect(
      await auth.signInWithPassword(_email(), _password()),
      left<AuthFailure, AuthUser>(const AuthFailure.failed()),
    );
    verify(
      () => logger.error(
        'Could not sign in',
        error: any(named: 'error'),
        stackTrace: any(named: 'stackTrace'),
      ),
    ).called(1);
  });

  test('a user the server sends that does not parse is a failure', () async {
    server.answer = (_) =>
        (200, {'token': validToken, 'record': userRecord(id: '')});
    expect(
      await auth.signInWithPassword(_email(), _password()),
      left<AuthFailure, AuthUser>(const AuthFailure.failed()),
    );
  });

  test('asks for a reset email', () async {
    server.answer = (_) => (204, null);
    expect(
      await auth.requestPasswordReset(_email()),
      right<AuthFailure, Unit>(unit),
    );
    expect(
      server.seen.single.path,
      '/api/collections/users/request-password-reset',
    );
  });

  test('refreshes a sign-in, and signs out', () async {
    expect(
      await auth.refreshSession(),
      left<AuthFailure, Unit>(const AuthFailure.notSignedIn()),
    );
    server.answer = signedIn;
    await auth.signInWithPassword(_email(), _password());
    expect(await auth.refreshSession(), right<AuthFailure, Unit>(unit));
    expect(server.seen.last.path, '/api/collections/users/auth-refresh');

    expect(await auth.signOut(), right<AuthFailure, Unit>(unit));
    expect(auth.state, const AuthState.signedOut());
    expect(await auth.accessToken(), const None());
  });

  test('social sign-in and setting a password are not offered', () async {
    expect(
      await auth.signInWithOAuth(OAuthProvider.google),
      left<AuthFailure, Unit>(const AuthFailure.failed()),
    );
    expect(
      await auth.updatePassword(_password()),
      left<AuthFailure, Unit>(const AuthFailure.failed()),
    );
  });

  test('an expired sign-in is signed out', () {
    final expired = [
      base64Url.encode(utf8.encode('{"alg":"HS256"}')),
      base64Url.encode(utf8.encode('{"exp":1}')),
      'x',
    ].join('.').replaceAll('=', '');
    client.authStore.save(expired, RecordModel.fromJson(userRecord()));
    expect(auth.state, const AuthState.signedOut());
  });

  group('without a sync server', () {
    const none = NoAuthService();

    test('nobody is signed in and nothing can sign in', () async {
      expect(none.state, const AuthState.signedOut());
      expect(await none.states.isEmpty, isTrue);
      expect(await none.accessToken(), const None());
      expect(await none.signOut(), right<AuthFailure, Unit>(unit));
      expect(
        await none.refreshSession(),
        left<AuthFailure, Unit>(const AuthFailure.notSignedIn()),
      );
      for (final attempt in [
        none.signUp(_email(), _password()),
        none.signInWithPassword(_email(), _password()),
        none.signInWithOAuth(OAuthProvider.apple),
        none.requestPasswordReset(_email()),
        none.updatePassword(_password()),
      ]) {
        expect(
          (await attempt).getLeft(),
          const Some(AuthFailure.unavailable()),
        );
      }
    });
  });
}
