import 'dart:convert';

import 'package:app_core/app_core.dart';
import 'package:app_core/testing.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:wherelog/features/places/data/datasources/visit_local_data_source.dart';
import 'package:wherelog/features/places/data/datasources/visit_local_data_source_impl.dart';
import 'package:wherelog/features/places/data/models/visit_record_model.dart';
import 'package:wherelog/features/places/domain/value_objects/visit_level.dart';

import '../../../../helpers/places_fixtures.dart';

void main() {
  const key = VisitLocalDataSourceImpl.recordsKey;
  final model = VisitRecordModel.fromDomain(recordOf(france, VisitLevel.lived));

  late FakeStorage storage;
  late VisitLocalDataSourceImpl dataSource;

  setUp(() {
    storage = FakeStorage();
    dataSource = VisitLocalDataSourceImpl(storage);
  });

  test('the records key is pinned', () => expect(key, 'records'));

  test('reads nothing when nothing is stored', () async {
    expect(
      await dataSource.getRecords(),
      right<StorageFailure, StoredVisitRecords>(
        const StoredVisitRecords(models: [], unreadable: 0),
      ),
    );
  });

  test('saves the records and reads them back', () async {
    expect(
      await dataSource.saveRecords([model]),
      right<StorageFailure, Unit>(unit),
    );
    expect(
      await dataSource.getRecords(),
      right<StorageFailure, StoredVisitRecords>(
        StoredVisitRecords(models: [model], unreadable: 0),
      ),
    );
  });

  test('skips entries that are not records and counts them', () async {
    storage.data[key] = jsonEncode([
      model.toJson(),
      {'id': 1},
      'text',
    ]);
    expect(
      await dataSource.getRecords(),
      right<StorageFailure, StoredVisitRecords>(
        StoredVisitRecords(models: [model], unreadable: 2),
      ),
    );
  });

  test('reports a store that does not hold a list as corrupted', () async {
    storage.data[key] = '{"not": "a list"}';
    expect(
      await dataSource.getRecords(),
      left<StorageFailure, StoredVisitRecords>(
        const StorageFailure.corrupted(),
      ),
    );
  });

  test('passes storage failures on', () async {
    storage.failAll(const Some(StorageFailure.unavailable()));
    expect(
      await dataSource.getRecords(),
      left<StorageFailure, StoredVisitRecords>(
        const StorageFailure.unavailable(),
      ),
    );
    expect(
      await dataSource.saveRecords([model]),
      left<StorageFailure, Unit>(const StorageFailure.unavailable()),
    );
  });
}
