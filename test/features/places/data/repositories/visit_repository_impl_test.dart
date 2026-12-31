import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:wherelog/features/places/data/datasources/visit_local_data_source.dart';
import 'package:wherelog/features/places/data/models/visit_record_model.dart';
import 'package:wherelog/features/places/data/repositories/visit_repository_impl.dart';
import 'package:wherelog/features/places/domain/entities/visit_record.dart';
import 'package:wherelog/features/places/domain/failures/visit_failure.dart';
import 'package:wherelog/features/places/domain/value_objects/visit_level.dart';

import '../../../../helpers/places_fixtures.dart';

class _MockDataSource extends Mock implements VisitLocalDataSource;

class _MockLogger extends Mock implements AppLogger;

void main() {
  final record = recordOf(chicago, VisitLevel.lived);
  final model = VisitRecordModel.fromDomain(record);

  late _MockDataSource dataSource;
  late _MockLogger logger;
  late VisitRepositoryImpl repository;

  setUpAll(() => registerFallbackValue(<VisitRecordModel>[]));

  setUp(() {
    dataSource = _MockDataSource();
    logger = _MockLogger();
    repository = VisitRepositoryImpl(dataSource, logger);
  });

  void givenStored(StoredVisitRecords stored) =>
      when(dataSource.getRecords).thenAnswer((_) async => right(stored));

  group('getRecords', () {
    test('returns the stored records', () async {
      givenStored(StoredVisitRecords(models: [model], unreadable: 0));
      expect((await repository.getRecords()).getRight().toNullable(), [record]);
      verifyNever(() => logger.warning(any(), fields: any(named: 'fields')));
    });

    test('skips invalid and unreadable records and reports them', () async {
      givenStored(
        StoredVisitRecords(
          models: [
            model,
            model.copyWith(level: 'unknown'),
          ],
          unreadable: 1,
        ),
      );
      expect((await repository.getRecords()).getRight().toNullable(), [record]);
      verify(
        () => logger.warning(
          'Skipped unreadable visit records',
          fields: {'count': 2},
        ),
      ).called(1);
    });

    test('maps storage failures and logs them', () async {
      for (final (storage, visit) in [
        (const StorageFailure.unavailable(), const VisitFailure.storage()),
        (const StorageFailure.corrupted(), const VisitFailure.corruptedData()),
      ]) {
        when(dataSource.getRecords).thenAnswer((_) async => left(storage));
        expect(
          await repository.getRecords(),
          left<VisitFailure, List<VisitRecord>>(visit),
        );
      }
      verify(() => logger.error(any())).called(2);
    });
  });

  group('saveRecords', () {
    test('saves the records as models', () async {
      when(() => dataSource.saveRecords(any()))
          .thenAnswer((_) async => right(unit));
      expect(
        await repository.saveRecords([record]),
        right<VisitFailure, Unit>(unit),
      );
      verify(() => dataSource.saveRecords([model])).called(1);
    });

    test('maps a failed save and logs it', () async {
      when(() => dataSource.saveRecords(any()))
          .thenAnswer((_) async => left(const StorageFailure.unavailable()));
      expect(
        await repository.saveRecords([record]),
        left<VisitFailure, Unit>(const VisitFailure.storage()),
      );
      verify(() => logger.error(any())).called(1);
    });
  });
}
