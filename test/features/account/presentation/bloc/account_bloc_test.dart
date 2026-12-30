import 'dart:async';

import 'package:app_auth/app_auth.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:wherelog/config/app_config.dart';
import 'package:wherelog/features/account/presentation/bloc/account_bloc.dart';

class _MockAuth extends Mock implements AuthService;

/// A config with a sync server, or with none.
AppConfig configWithSync({bool sync = true}) => AppConfig.parse(
  appEnv: '',
  apiBaseUrl: '',
  sentryDsn: '',
  syncUrl: sync ? 'https://sync.example.com' : '',
).getOrElse((f) => fail('$f'));

AuthEmail sampleEmail() =>
    AuthEmail.create('apoorva@example.com').getOrElse((f) => fail('$f'));

AuthPassword samplePassword() =>
    AuthPassword.create('correct horse').getOrElse((f) => fail('$f'));

AuthUser sampleUser() => AuthUser(
  id: UserId.create('user12345').getOrElse((f) => fail('$f')),
  email: Some(sampleEmail()),
  emailConfirmed: true,
);

void main() {
  late _MockAuth auth;
  late StreamController<AuthState> states;
  const signedOut = AccountState.signedOut(
    busy: false,
    failure: None(),
    notice: None(),
  );
  final signedIn = AccountState.signedIn(
    user: sampleUser(),
    busy: false,
    failure: const None(),
  );

  setUpAll(() {
    registerFallbackValue(sampleEmail());
    registerFallbackValue(samplePassword());
  });

  setUp(() {
    auth = _MockAuth();
    states = StreamController<AuthState>.broadcast();
    when(() => auth.state).thenReturn(const AuthState.signedOut());
    when(() => auth.states).thenAnswer((_) => states.stream);
  });

  tearDown(() => unawaited(states.close()));

  AccountBloc build({bool sync = true}) =>
      AccountBloc(auth, configWithSync(sync: sync));

  test('a build without a sync server has no account', () {
    expect(build(sync: false).state, const AccountState.unavailable());
  });

  blocTest<AccountBloc, AccountState>(
    'nothing is done without a sync server',
    build: () => build(sync: false),
    act: (bloc) => bloc
      ..add(const AccountEvent.started())
      ..add(AccountEvent.signInRequested(sampleEmail(), samplePassword())),
    expect: () => <AccountState>[],
    verify: (_) => verifyNever(() => auth.signInWithPassword(any(), any())),
  );

  blocTest<AccountBloc, AccountState>(
    'follows sign-ins made anywhere',
    build: build,
    act: (bloc) async {
      bloc.add(const AccountEvent.started());
      await Future<void>.delayed(Duration.zero);
      states.add(AuthState.signedIn(sampleUser()));
    },
    expect: () => [signedIn],
  );

  blocTest<AccountBloc, AccountState>(
    'signs in',
    build: build,
    setUp: () =>
        when(() => auth.signInWithPassword(sampleEmail(), samplePassword()))
            .thenAnswer((_) async {
              when(() => auth.state)
                  .thenReturn(AuthState.signedIn(sampleUser()));
              return right(sampleUser());
            }),
    act: (bloc) =>
        bloc.add(AccountEvent.signInRequested(sampleEmail(), samplePassword())),
    expect: () => [
      const AccountState.signedOut(busy: true, failure: None(), notice: None()),
      signedIn,
    ],
  );

  blocTest<AccountBloc, AccountState>(
    'a sign-in that fails says why',
    build: build,
    setUp: () => when(() => auth.signInWithPassword(any(), any()))
        .thenAnswer((_) async => left(const AuthFailure.invalidCredentials())),
    act: (bloc) =>
        bloc.add(AccountEvent.signInRequested(sampleEmail(), samplePassword())),
    expect: () => [
      const AccountState.signedOut(busy: true, failure: None(), notice: None()),
      const AccountState.signedOut(
        busy: false,
        failure: Some(AuthFailure.invalidCredentials()),
        notice: None(),
      ),
    ],
  );

  blocTest<AccountBloc, AccountState>(
    'a new account that waits for its email says where to look',
    build: build,
    setUp: () => when(() => auth.signUp(any(), any())).thenAnswer(
      (_) async => right(SignUpOutcome.confirmationRequired(sampleEmail())),
    ),
    act: (bloc) =>
        bloc.add(AccountEvent.signUpRequested(sampleEmail(), samplePassword())),
    skip: 1,
    expect: () => [
      AccountState.signedOut(
        busy: false,
        failure: const None(),
        notice: Some(AccountNotice.confirmationSent(sampleEmail())),
      ),
    ],
  );

  blocTest<AccountBloc, AccountState>(
    'a new account that signs in shows it',
    build: build,
    setUp: () => when(() => auth.signUp(any(), any())).thenAnswer((_) async {
      when(() => auth.state).thenReturn(AuthState.signedIn(sampleUser()));
      return right(SignUpOutcome.signedIn(sampleUser()));
    }),
    act: (bloc) =>
        bloc.add(AccountEvent.signUpRequested(sampleEmail(), samplePassword())),
    skip: 1,
    expect: () => [signedIn],
  );

  blocTest<AccountBloc, AccountState>(
    'asks for a reset link',
    build: build,
    setUp: () =>
        when(() => auth.requestPasswordReset(any()))
            .thenAnswer((_) async => right(unit)),
    act: (bloc) => bloc.add(AccountEvent.resetRequested(sampleEmail())),
    skip: 1,
    expect: () => [
      AccountState.signedOut(
        busy: false,
        failure: const None(),
        notice: Some(AccountNotice.resetSent(sampleEmail())),
      ),
    ],
  );

  blocTest<AccountBloc, AccountState>(
    'signs out, and says when it could not',
    build: build,
    seed: () => signedIn,
    setUp: () {
      var calls = 0;
      when(auth.signOut).thenAnswer((_) async {
        calls++;
        return calls == 1 ? left(const AuthFailure.unavailable()) : right(unit);
      });
    },
    act: (bloc) async {
      bloc.add(const AccountEvent.signOutRequested());
      await Future<void>.delayed(Duration.zero);
      bloc.add(const AccountEvent.signOutRequested());
    },
    expect: () => [
      AccountState.signedIn(
        user: sampleUser(),
        busy: true,
        failure: const None(),
      ),
      AccountState.signedIn(
        user: sampleUser(),
        busy: false,
        failure: const Some(AuthFailure.unavailable()),
      ),
      AccountState.signedIn(
        user: sampleUser(),
        busy: true,
        failure: const Some(AuthFailure.unavailable()),
      ),
      signedOut,
    ],
  );

  blocTest<AccountBloc, AccountState>(
    'signing in while signed in, or out while out, does nothing',
    build: build,
    act: (bloc) => bloc.add(const AccountEvent.signOutRequested()),
    expect: () => <AccountState>[],
  );

  blocTest<AccountBloc, AccountState>(
    'a request while signed in does nothing',
    build: build,
    seed: () => signedIn,
    act: (bloc) => bloc.add(AccountEvent.resetRequested(sampleEmail())),
    expect: () => <AccountState>[],
  );
}
