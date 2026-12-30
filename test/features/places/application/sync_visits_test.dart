import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:wherelog/features/places/application/sync_visits.dart';
import 'package:wherelog/features/places/data/datasources/no_sync_remote.dart';
import 'package:wherelog/features/places/domain/entities/visit_record.dart';
import 'package:wherelog/features/places/domain/failures/sync_failure.dart';
import 'package:wherelog/features/places/domain/failures/visit_failure.dart';
import 'package:wherelog/features/places/domain/repositories/i_sync_remote.dart';
import 'package:wherelog/features/places/domain/repositories/i_visit_repository.dart';
import 'package:wherelog/features/places/domain/services/place_log.dart';
import 'package:wherelog/features/places/domain/value_objects/visit_level.dart';

import '../../../helpers/places_fixtures.dart';

class _MockLocal extends Mock implements IVisitRepository;

class _MockRemote extends Mock implements ISyncRemote;

void main() {
  late _MockLocal local;
  late _MockRemote remote;
  late SyncVisits sync;
  final chicagoHere = recordOf(chicago, VisitLevel.lived);
  final franceThere = recordOf(france, VisitLevel.visited, n: 2);

  setUpAll(() => registerFallbackValue(<VisitRecord>[]));

  setUp(() {
    local = _MockLocal();
    remote = _MockRemote();
    sync = SyncVisits(local, remote);
    when(local.getRecords).thenAnswer((_) async => right([chicagoHere]));
    when(remote.pull).thenAnswer((_) async => right([franceThere]));
    when(() => local.saveRecords(any())).thenAnswer((_) async => right(unit));
    when(() => remote.push(any())).thenAnswer((_) async => right(unit));
  });

  test('pulls what is new there and pushes what is new here', () async {
    final report = (await sync(const NoParams()))
        .getOrElse((failure) => fail('$failure'));
    expect(report.pulled, 1);
    expect(report.pushed, 1);
    expect(report.log, PlaceLog.of([chicagoHere, franceThere]));
    verify(() => local.saveRecords([chicagoHere, franceThere])).called(1);
    verify(() => remote.push([chicagoHere])).called(1);
  });

  test('saves and sends nothing when both sides agree', () async {
    when(remote.pull).thenAnswer((_) async => right([chicagoHere]));
    final report = (await sync(const NoParams()))
        .getOrElse((failure) => fail('$failure'));
    expect((report.pulled, report.pushed), (0, 0));
    verifyNever(() => local.saveRecords(any()));
    verifyNever(() => remote.push(any()));
  });

  test('a server that cannot be reached changes nothing here', () async {
    when(remote.pull)
        .thenAnswer((_) async => left(const SyncFailure.unavailable()));
    expect(
      await sync(const NoParams()),
      left<SyncFailure, SyncReport>(const SyncFailure.unavailable()),
    );
    verifyNever(() => local.saveRecords(any()));
  });

  test('marks here that cannot be read or saved stop the sync', () async {
    when(local.getRecords)
        .thenAnswer((_) async => left(const VisitFailure.storage()));
    expect(
      await sync(const NoParams()),
      left<SyncFailure, SyncReport>(
        const SyncFailure.storage(VisitFailure.storage()),
      ),
    );
    when(local.getRecords).thenAnswer((_) async => right([chicagoHere]));
    when(() => local.saveRecords(any()))
        .thenAnswer((_) async => left(const VisitFailure.corruptedData()));
    expect(
      await sync(const NoParams()),
      left<SyncFailure, SyncReport>(
        const SyncFailure.storage(VisitFailure.corruptedData()),
      ),
    );
    verifyNever(() => remote.push(any()));
  });

  test('a push the server refuses is passed on', () async {
    when(() => remote.push(any()))
        .thenAnswer((_) async => left(const SyncFailure.rejected()));
    expect(
      await sync(const NoParams()),
      left<SyncFailure, SyncReport>(const SyncFailure.rejected()),
    );
  });

  test('a build with no sync server has nobody signed in', () async {
    const none = NoSyncRemote();
    expect(
      await none.pull(),
      left<SyncFailure, List<VisitRecord>>(const SyncFailure.notSignedIn()),
    );
    expect(
      await none.push(const []),
      left<SyncFailure, Unit>(const SyncFailure.notSignedIn()),
    );
  });
}
