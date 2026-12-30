import 'dart:convert';

import 'package:app_core/app_core.dart';
import 'package:app_core/testing.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:wherelog/features/places/data/models/detected_place_model.dart';
import 'package:wherelog/features/places/data/repositories/detection_repository_impl.dart';
import 'package:wherelog/features/places/domain/entities/detected_place.dart';
import 'package:wherelog/features/places/domain/failures/visit_failure.dart';

import '../models/detected_place_model_test.dart';

class _MockLogger extends Mock implements AppLogger;

void main() {
  late FakeStorage storage;
  late _MockLogger logger;
  late DetectionRepositoryImpl repository;

  setUp(() {
    storage = FakeStorage();
    logger = _MockLogger();
    repository = DetectionRepositoryImpl(storage, logger);
  });

  test('the keys are pinned', () {
    expect(DetectionRepositoryImpl.pendingKey, 'detected');
    expect(DetectionRepositoryImpl.onKey, 'detecting');
  });

  test('nothing waits and finding is off at first', () async {
    expect((await repository.pending()).getOrElse((f) => fail('$f')), isEmpty);
    expect(await repository.isOn(), right<VisitFailure, bool>(false));
  });

  test('saves the waiting places and reads them back', () async {
    await repository.savePending([detectedChicago, detectedFrance]);
    expect((await repository.pending()).getOrElse((f) => fail('$f')), [
      detectedChicago,
      detectedFrance,
    ]);
  });

  test('turns finding on and off', () async {
    await repository.setOn(on: true);
    expect(await repository.isOn(), right<VisitFailure, bool>(true));
    await repository.setOn(on: false);
    expect(await repository.isOn(), right<VisitFailure, bool>(false));
  });

  test('drops entries that do not parse, and says so', () async {
    storage.data[DetectionRepositoryImpl.pendingKey] = jsonEncode([
      DetectedPlaceModel.fromDomain(detectedChicago).toJson(),
      {'place': 'moon:1'},
      'not a place',
    ]);
    expect((await repository.pending()).getOrElse((f) => fail('$f')), [
      detectedChicago,
    ]);
    verify(
      () => logger.warning(
        'Dropped unreadable detected places',
        fields: {'count': 2},
      ),
    ).called(1);
  });

  test('a list that is not JSON is corrupted', () async {
    storage.data[DetectionRepositoryImpl.pendingKey] = '{';
    expect(
      await repository.pending(),
      left<VisitFailure, List<DetectedPlace>>(
        const VisitFailure.corruptedData(),
      ),
    );
  });

  test('storage failures are visit failures, and logged', () async {
    storage.failAll(const Some(StorageFailure.unavailable()));
    expect(
      await repository.pending(),
      left<VisitFailure, List<DetectedPlace>>(const VisitFailure.storage()),
    );
    expect(
      await repository.isOn(),
      left<VisitFailure, bool>(const VisitFailure.storage()),
    );
    storage.failAll(const Some(StorageFailure.corrupted()));
    expect(
      await repository.savePending(const []),
      left<VisitFailure, Unit>(const VisitFailure.corruptedData()),
    );
    expect(
      await repository.setOn(on: true),
      left<VisitFailure, Unit>(const VisitFailure.corruptedData()),
    );
    verify(() => logger.error(any())).called(4);
  });
}
