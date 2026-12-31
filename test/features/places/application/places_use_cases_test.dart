import 'package:app_core/app_core.dart';
import 'package:app_core/testing.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:wherelog/features/places/application/clear_place.dart';
import 'package:wherelog/features/places/application/get_place_log.dart';
import 'package:wherelog/features/places/application/mark_place.dart';
import 'package:wherelog/features/places/domain/entities/visit_record.dart';
import 'package:wherelog/features/places/domain/failures/visit_failure.dart';
import 'package:wherelog/features/places/domain/repositories/i_visit_repository.dart';
import 'package:wherelog/features/places/domain/services/place_log.dart';
import 'package:wherelog/features/places/domain/value_objects/visit_level.dart';

import '../../../helpers/places_fixtures.dart';

class _MockRepository extends Mock implements IVisitRepository;

void main() {
  late _MockRepository repository;
  late FakeClock clock;
  late SequentialIdGenerator ids;

  setUpAll(() => registerFallbackValue(<VisitRecord>[]));

  setUp(() {
    repository = _MockRepository();
    clock = FakeClock(DateTime.utc(2027, 1, 2));
    ids = SequentialIdGenerator();
    when(() => repository.saveRecords(any()))
        .thenAnswer((_) async => right(unit));
  });

  void givenRecords(List<VisitRecord> records) =>
      when(repository.getRecords).thenAnswer((_) async => right(records));

  List<VisitRecord> saved() =>
      verify(() => repository.saveRecords(captureAny())).captured.single
          as List<VisitRecord>;

  group('GetPlaceLog', () {
    test('builds the log of the saved records', () async {
      final records = [recordOf(chicago, VisitLevel.lived)];
      givenRecords(records);
      expect(
        await GetPlaceLog(repository)(const NoParams()),
        right<VisitFailure, PlaceLog>(PlaceLog.of(records)),
      );
    });

    test('passes a failure on', () async {
      when(repository.getRecords)
          .thenAnswer((_) async => left(const VisitFailure.storage()));
      expect(
        await GetPlaceLog(repository)(const NoParams()),
        left<VisitFailure, PlaceLog>(const VisitFailure.storage()),
      );
    });
  });

  group('MarkPlace', () {
    MarkPlaceParams params(VisitLevel level) => MarkPlaceParams(
      place: chicago,
      level: level,
      date: const None(),
      source: VisitSource.manual,
    );

    test('adds a new record with a new id and the time', () async {
      final other = recordOf(france, VisitLevel.visited, n: 9);
      givenRecords([other]);
      final result = await MarkPlace(repository, clock, ids)(
        params(VisitLevel.stayedOvernight),
      );
      final record = VisitRecord(
        id: SequentialIdGenerator().next(),
        place: chicago,
        level: VisitLevel.stayedOvernight,
        date: const None(),
        source: VisitSource.manual,
        updatedAt: DateTime.utc(2027, 1, 2),
      );
      expect(saved(), [other, record]);
      expect(
        result,
        right<VisitFailure, PlaceLog>(PlaceLog.of([other, record])),
      );
    });

    test('replaces the mark of a place and keeps its id', () async {
      final existing = recordOf(chicago, VisitLevel.visited, n: 7);
      givenRecords([existing]);
      final _ = await MarkPlace(repository, clock, ids)(
        params(VisitLevel.lived),
      );
      expect(saved(), [
        existing.copyWith(
          level: VisitLevel.lived,
          updatedAt: DateTime.utc(2027, 1, 2),
        ),
      ]);
    });

    test('saves nothing when the records cannot be read', () async {
      when(repository.getRecords)
          .thenAnswer((_) async => left(const VisitFailure.corruptedData()));
      expect(
        await MarkPlace(repository, clock, ids)(params(VisitLevel.lived)),
        left<VisitFailure, PlaceLog>(const VisitFailure.corruptedData()),
      );
      verifyNever(() => repository.saveRecords(any()));
    });

    test('passes a failed save on', () async {
      givenRecords([]);
      when(() => repository.saveRecords(any()))
          .thenAnswer((_) async => left(const VisitFailure.storage()));
      expect(
        await MarkPlace(repository, clock, ids)(params(VisitLevel.lived)),
        left<VisitFailure, PlaceLog>(const VisitFailure.storage()),
      );
    });
  });

  group('ClearPlace', () {
    test(
      'clears the records of the place only, keeping them to sync',
      () async {
        final other = recordOf(chicago, VisitLevel.lived);
        final cleared = recordOf(illinois, VisitLevel.visited, n: 2);
        final before = recordOf(
          france,
          VisitLevel.visited,
          n: 3,
        ).copyWith(removed: true);
        givenRecords([other, cleared, before]);
        final result = await ClearPlace(repository, clock)(illinois);
        expect(saved(), [
          other,
          cleared.copyWith(removed: true, updatedAt: clock.now()),
          before,
        ]);
        expect(result, right<VisitFailure, PlaceLog>(PlaceLog.of([other])));
      },
    );

    test('a cleared place marked again keeps its id', () async {
      final cleared = recordOf(
        illinois,
        VisitLevel.visited,
      ).copyWith(removed: true);
      givenRecords([cleared]);
      await MarkPlace(repository, clock, ids)(
        MarkPlaceParams(
          place: illinois,
          level: VisitLevel.lived,
          date: const None(),
          source: VisitSource.manual,
        ),
      );
      final record = saved().single;
      expect(record.id, cleared.id);
      expect(record.removed, isFalse);
    });
  });
}
