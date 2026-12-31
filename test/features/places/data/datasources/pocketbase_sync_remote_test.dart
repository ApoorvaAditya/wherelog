import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pocketbase/pocketbase.dart';
import 'package:wherelog/features/places/data/datasources/pocketbase_sync_remote.dart';
import 'package:wherelog/features/places/domain/entities/visit_record.dart';
import 'package:wherelog/features/places/domain/failures/sync_failure.dart';
import 'package:wherelog/features/places/domain/value_objects/visit_level.dart';

import '../../../../helpers/places_fixtures.dart';
import '../../../../helpers/pocketbase_server.dart';

class _MockLogger extends Mock implements AppLogger;

void main() {
  late FakePocketBase server;
  late PocketBase client;
  late _MockLogger logger;
  late PocketBaseSyncRemote remote;
  final chicagoMark = recordOf(
    chicago,
    VisitLevel.stayedOvernight,
    date: Some(CalendarDate.parse('2026-07-04').getOrElse((f) => fail('$f'))),
  );
  final franceCleared = recordOf(
    france,
    VisitLevel.visited,
    n: 2,
  ).copyWith(removed: true);

  Map<String, dynamic> rowOf(VisitRecord record, String id) => {
    'id': id,
    'collectionId': 'visits0000',
    'collectionName': visitsCollection,
    ...PocketBaseSyncRemote.bodyOf(record, 'user12345'),
  };

  setUp(() {
    server = FakePocketBase((_) => (200, pageOf(const [])));
    client = PocketBase(
      'https://sync.example.com',
      httpClientFactory: server.client,
    );
    client.authStore.save(validToken, RecordModel.fromJson(userRecord()));
    logger = _MockLogger();
    remote = PocketBaseSyncRemote(client, logger);
  });

  test('a row holds the mark as the app stores it', () {
    expect(PocketBaseSyncRemote.bodyOf(chicagoMark, 'user12345'), {
      'user': 'user12345',
      'uid': chicagoMark.id.value,
      'place': 'city:4887398@us-county:17031',
      'level': 'stayed_overnight',
      'source': 'manual',
      'date': '2026-07-04',
      'changed_at': '2026-12-29T12:00:00.000Z',
      'removed': false,
    });
    expect(PocketBaseSyncRemote.bodyOf(franceCleared, 'u')['date'], '');
  });

  test(
    'pulls the signed-in person rows, skipping ones that do not parse',
    () async {
      server.answer = (_) => (
        200,
        pageOf([
          rowOf(chicagoMark, 'row1'),
          rowOf(franceCleared, 'row2'),
          {...rowOf(chicagoMark, 'row3'), 'level': 'teleported'},
        ]),
      );
      final records = (await remote.pull()).getOrElse((f) => fail('$f'));
      expect(records, [chicagoMark, franceCleared]);
      expect(server.seen.single.path, '/api/collections/visits/records');
      expect(server.seen.single.query['filter'], 'user = "user12345"');
      verify(
        () => logger.warning(
          'Skipped unreadable synced marks',
          fields: {'count': 1},
        ),
      ).called(1);
    },
  );

  test('pushes new places as new rows and known places onto theirs', () async {
    server.answer = (request) => switch (request.method) {
      'GET' => (
        200,
        pageOf([
          {'id': 'row9', 'place': 'country:FR'},
        ]),
      ),
      _ => (200, rowOf(chicagoMark, 'rowX')),
    };
    expect(
      await remote.push([chicagoMark, franceCleared]),
      right<SyncFailure, Unit>(unit),
    );
    final writes = server.seen.skip(1).toList();
    expect(
      [for (final w in writes) (w.method, w.path)],
      [
        ('POST', '/api/collections/visits/records'),
        ('PATCH', '/api/collections/visits/records/row9'),
      ],
    );
    expect(
      writes.last.body,
      PocketBaseSyncRemote.bodyOf(franceCleared, 'user12345'),
    );
  });

  test('nobody signed in is not signed in', () async {
    client.authStore.clear();
    expect(
      await remote.pull(),
      left<SyncFailure, List<VisitRecord>>(const SyncFailure.notSignedIn()),
    );
    expect(server.seen, isEmpty);
  });

  test('server answers are named failures', () async {
    for (final (status, failure) in [
      (403, const SyncFailure.rejected()),
      (500, const SyncFailure.unavailable()),
      (401, const SyncFailure.notSignedIn()),
    ]) {
      server.answer = (_) => (status, {'message': 'no'});
      expect(
        await remote.push([chicagoMark]),
        left<SyncFailure, Unit>(failure),
      );
    }
    expect(
      PocketBaseSyncRemote.failureOf(ClientException()),
      const SyncFailure.unavailable(),
    );
  });

  test('anything else is logged and rejected', () async {
    server.answer = (_) => (200, pageOf(const []));
    final store = _SignedInButBroken();
    final broken = PocketBaseSyncRemote(
      PocketBase(
        'https://sync.example.com',
        authStore: store,
        httpClientFactory: server.client,
      ),
      logger,
    );
    store.broken = true;
    expect(
      await broken.pull(),
      left<SyncFailure, List<VisitRecord>>(const SyncFailure.rejected()),
    );
    verify(
      () => logger.error(
        'Could not read the marks',
        error: any(named: 'error'),
        stackTrace: any(named: 'stackTrace'),
      ),
    ).called(1);
  });
}

/// Signed in, but its token makes every request fail before it is sent.
final class _SignedInButBroken extends AuthStore {
  new() {
    save(validToken, RecordModel.fromJson(userRecord()));
  }

  /// Makes the token unreadable from now on.
  bool broken = false;

  @override
  String get token => broken ? throw StateError('no keychain') : super.token;
}
