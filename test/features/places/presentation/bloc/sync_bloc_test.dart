import 'dart:async';

import 'package:app_auth/app_auth.dart';
import 'package:app_core/app_core.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:wherelog/features/places/application/sync_visits.dart';
import 'package:wherelog/features/places/domain/failures/sync_failure.dart';
import 'package:wherelog/features/places/domain/services/place_log.dart';
import 'package:wherelog/features/places/domain/value_objects/visit_level.dart';
import 'package:wherelog/features/places/presentation/bloc/sync_bloc.dart';

import '../../../../helpers/detection.dart';
import '../../../../helpers/places_fixtures.dart';

class _MockSync extends Mock implements SyncVisits;

class _MockAuth extends Mock implements AuthService;

AuthUser _user() => AuthUser(
  id: UserId.create('user12345').getOrElse((f) => fail('$f')),
  email: const None(),
  emailConfirmed: true,
);

void main() {
  late _MockSync sync;
  late _MockAuth auth;
  late StreamController<AuthState> states;
  final log = PlaceLog.of([recordOf(france, VisitLevel.lived)]);

  setUpAll(() => registerFallbackValue(const NoParams()));

  setUp(() {
    sync = _MockSync();
    auth = _MockAuth();
    states = StreamController<AuthState>.broadcast();
    when(() => auth.state).thenReturn(const AuthState.signedOut());
    when(() => auth.states).thenAnswer((_) => states.stream);
    when(() => sync(any())).thenAnswer(
      (_) async => right(SyncReport(pulled: 0, pushed: 1, log: log)),
    );
  });

  tearDown(() => unawaited(states.close()));

  SyncBloc build() => SyncBloc(sync, auth);

  test('starts with nobody to sync for', () {
    expect(build().state, idleSync);
  });

  blocTest<SyncBloc, SyncState>(
    'syncs when someone signs in, and keeps marks that came in',
    build: build,
    setUp: () => when(() => sync(any())).thenAnswer(
      (_) async => right(SyncReport(pulled: 2, pushed: 0, log: log)),
    ),
    act: (bloc) async {
      bloc.add(const SyncEvent.started());
      await Future<void>.delayed(Duration.zero);
      states.add(AuthState.signedIn(_user()));
    },
    wait: const Duration(milliseconds: 10),
    expect: () => [
      idleSync,
      idleSync.copyWith(signedIn: true),
      idleSync.copyWith(signedIn: true, log: Some(log)),
    ],
  );

  blocTest<SyncBloc, SyncState>(
    'syncs at once for someone already signed in',
    build: build,
    setUp: () => when(() => auth.state).thenReturn(AuthState.signedIn(_user())),
    act: (bloc) => bloc.add(const SyncEvent.started()),
    expect: () => [idleSync.copyWith(signedIn: true)],
    verify: (_) => verify(() => sync(any())).called(1),
  );

  blocTest<SyncBloc, SyncState>(
    'a change syncs only while someone is signed in',
    build: build,
    act: (bloc) => bloc.add(const SyncEvent.requested()),
    expect: () => <SyncState>[],
    verify: (_) => verifyNever(() => sync(any())),
  );

  blocTest<SyncBloc, SyncState>(
    'a sync that fails says so, and the next one clears it',
    build: build,
    seed: () => idleSync.copyWith(signedIn: true),
    setUp: () {
      var calls = 0;
      when(() => sync(any())).thenAnswer((_) async {
        calls++;
        return calls == 1
            ? left(const SyncFailure.unavailable())
            : right(SyncReport(pulled: 0, pushed: 0, log: log));
      });
    },
    act: (bloc) => bloc
      ..add(const SyncEvent.requested())
      ..add(const SyncEvent.requested()),
    expect: () => [
      idleSync.copyWith(
        signedIn: true,
        failure: const Some(SyncFailure.unavailable()),
      ),
      idleSync.copyWith(signedIn: true),
    ],
  );

  blocTest<SyncBloc, SyncState>(
    'signing out stops syncing',
    build: build,
    seed: () => idleSync.copyWith(signedIn: true),
    act: (bloc) => bloc
      ..add(const SyncEvent.signedInChanged(AuthState.signedOut()))
      ..add(const SyncEvent.requested()),
    expect: () => [idleSync],
    verify: (_) => verifyNever(() => sync(any())),
  );
}
