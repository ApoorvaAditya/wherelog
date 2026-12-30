import 'dart:async';

import 'package:app_core/app_core.dart';
import 'package:app_core/testing.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:wherelog/features/places/application/detect_place.dart';
import 'package:wherelog/features/places/application/detection_use_cases.dart';
import 'package:wherelog/features/places/application/get_place_log.dart';
import 'package:wherelog/features/places/application/locate_place.dart';
import 'package:wherelog/features/places/application/mark_place.dart';
import 'package:wherelog/features/places/domain/entities/detected_place.dart';
import 'package:wherelog/features/places/domain/entities/visit_record.dart';
import 'package:wherelog/features/places/domain/failures/map_failure.dart';
import 'package:wherelog/features/places/domain/failures/visit_failure.dart';
import 'package:wherelog/features/places/domain/repositories/i_detection_repository.dart';
import 'package:wherelog/features/places/domain/repositories/i_location_source.dart';
import 'package:wherelog/features/places/domain/services/place_log.dart';
import 'package:wherelog/features/places/domain/value_objects/geo_point.dart';
import 'package:wherelog/features/places/domain/value_objects/visit_level.dart';

import '../../../helpers/places_fixtures.dart';
import '../data/models/detected_place_model_test.dart';
import '../domain/value_objects/geo_point_test.dart' show pointAt;

class _MockLocate extends Mock implements LocatePlace;

class _MockGetPlaceLog extends Mock implements GetPlaceLog;

class _MockMarkPlace extends Mock implements MarkPlace;

class _MockLocation extends Mock implements ILocationSource;

class _MockDetectPlace extends Mock implements DetectPlace;

/// [IDetectionRepository] in memory, with switches to fail.
final class FakeDetections implements IDetectionRepository {
  List<DetectedPlace> saved = [];
  bool on = false;
  Option<VisitFailure> readFailure = const None();
  Option<VisitFailure> writeFailure = const None();

  @override
  Future<Either<VisitFailure, List<DetectedPlace>>> pending() async {
    if (readFailure case Some(value: final failure)) return left(failure);
    return right(saved);
  }

  @override
  Future<Either<VisitFailure, Unit>> savePending(
    List<DetectedPlace> places,
  ) async {
    if (writeFailure case Some(value: final failure)) return left(failure);
    saved = places;
    return right(unit);
  }

  @override
  Future<Either<VisitFailure, bool>> isOn() async {
    if (readFailure case Some(value: final failure)) return left(failure);
    return right(on);
  }

  @override
  Future<Either<VisitFailure, Unit>> setOn({required bool on}) async {
    if (writeFailure case Some(value: final failure)) return left(failure);
    this.on = on;
    return right(unit);
  }
}

void main() {
  const notice = (title: 'Finding', text: 'Places');
  final chicagoPoint = pointAt(41.88, -87.63);
  late FakeDetections detections;

  setUpAll(() {
    registerFallbackValue(chicagoPoint);
    registerFallbackValue(const NoParams());
    registerFallbackValue(
      MarkPlaceParams(
        place: france,
        level: VisitLevel.visited,
        date: const None(),
        source: VisitSource.detected,
      ),
    );
  });

  setUp(() => detections = FakeDetections());

  group('DetectPlace', () {
    late _MockLocate locate;
    late _MockGetPlaceLog getPlaceLog;
    late DetectPlace detect;

    setUp(() {
      locate = _MockLocate();
      getPlaceLog = _MockGetPlaceLog();
      detect = DetectPlace(
        locate,
        getPlaceLog,
        detections,
        FakeClock(detectedChicago.seenAt),
      );
      when(() => locate(any()))
          .thenAnswer((_) async => right(Some(detectedChicago.located)));
      when(() => getPlaceLog(any()))
          .thenAnswer((_) async => right(PlaceLog.of(const [])));
    });

    test('adds a new place to the review list', () async {
      expect(
        await detect(chicagoPoint),
        right<VisitFailure, Option<DetectedPlace>>(Some(detectedChicago)),
      );
      expect(detections.saved, [detectedChicago]);
    });

    test('skips a place already waiting or already marked', () async {
      detections.saved = [detectedChicago];
      expect(
        await detect(chicagoPoint),
        right<VisitFailure, Option<DetectedPlace>>(const None()),
      );
      detections.saved = [];
      when(() => getPlaceLog(any())).thenAnswer(
        (_) async => right(PlaceLog.of([recordOf(chicago, VisitLevel.lived)])),
      );
      expect(
        await detect(chicagoPoint),
        right<VisitFailure, Option<DetectedPlace>>(const None()),
      );
      expect(detections.saved, isEmpty);
    });

    test('nowhere, or a map that cannot be read, finds nothing', () async {
      when(() => locate(any())).thenAnswer((_) async => right(const None()));
      expect(
        await detect(chicagoPoint),
        right<VisitFailure, Option<DetectedPlace>>(const None()),
      );
      when(() => locate(any()))
          .thenAnswer((_) async => left(const MapFailure.unreadable()));
      expect(
        await detect(chicagoPoint),
        right<VisitFailure, Option<DetectedPlace>>(const None()),
      );
    });

    test('passes a storage failure on', () async {
      detections.readFailure = const Some(VisitFailure.storage());
      expect(
        await detect(chicagoPoint),
        left<VisitFailure, Option<DetectedPlace>>(const VisitFailure.storage()),
      );
      detections
        ..readFailure = const None()
        ..writeFailure = const Some(VisitFailure.storage());
      expect(
        await detect(chicagoPoint),
        left<VisitFailure, Option<DetectedPlace>>(const VisitFailure.storage()),
      );
    });
  });

  group('the switch and the list', () {
    test('reads the switch and the waiting places', () async {
      detections
        ..on = true
        ..saved = [detectedFrance];
      expect(
        await GetDetection(detections)(const NoParams()),
        right<VisitFailure, Detection>(
          Detection(on: true, pending: [detectedFrance]),
        ),
      );
      detections.readFailure = const Some(VisitFailure.corruptedData());
      expect(
        (await GetDetection(detections)(const NoParams())).isLeft(),
        isTrue,
      );
    });

    test('turns finding on', () async {
      await SetDetecting(detections)(true);
      expect(detections.on, isTrue);
    });

    test('dismissing takes the place off the list', () async {
      detections.saved = [detectedChicago, detectedFrance];
      await DismissDetectedPlace(detections)(detectedChicago);
      expect(detections.saved, [detectedFrance]);
      detections.readFailure = const Some(VisitFailure.storage());
      expect(
        await DismissDetectedPlace(detections)(detectedFrance),
        left<VisitFailure, Unit>(const VisitFailure.storage()),
      );
    });

    test('confirming marks the place on the day it was seen', () async {
      final markPlace = _MockMarkPlace();
      final log = PlaceLog.of([recordOf(chicago, VisitLevel.visited)]);
      when(() => markPlace(any())).thenAnswer((_) async => right(log));
      detections.saved = [detectedChicago, detectedFrance];
      expect(
        await ConfirmDetectedPlace(markPlace, detections)(
          ConfirmDetectedPlaceParams(detectedChicago, VisitLevel.visited),
        ),
        right<VisitFailure, PlaceLog>(log),
      );
      verify(
        () => markPlace(
          MarkPlaceParams(
            place: chicago,
            level: VisitLevel.visited,
            date: Some(CalendarDate.of(detectedChicago.seenAt)),
            source: VisitSource.detected,
          ),
        ),
      ).called(1);
      expect(detections.saved, [detectedFrance]);
    });

    test('a mark that fails keeps the place on the list', () async {
      final markPlace = _MockMarkPlace();
      when(() => markPlace(any()))
          .thenAnswer((_) async => left(const VisitFailure.storage()));
      detections.saved = [detectedChicago];
      expect(
        await ConfirmDetectedPlace(markPlace, detections)(
          ConfirmDetectedPlaceParams(detectedChicago, VisitLevel.visited),
        ),
        left<VisitFailure, PlaceLog>(const VisitFailure.storage()),
      );
      expect(detections.saved, [detectedChicago]);
    });
  });

  group('the location', () {
    test('asks for access', () async {
      final location = _MockLocation();
      when(location.requestAccess)
          .thenAnswer((_) async => LocationAccess.whileOpen);
      expect(
        (await RequestLocationAccess(location)(const NoParams()))
            .getOrElse(identity),
        LocationAccess.whileOpen,
      );
    });

    test('passes on each new place, skipping the rest', () async {
      final location = _MockLocation();
      final detect = _MockDetectPlace();
      final points = StreamController<GeoPoint>();
      addTearDown(points.close);
      when(() => location.watch(notice)).thenAnswer((_) => points.stream);
      var calls = 0;
      when(() => detect(any())).thenAnswer((_) async {
        calls++;
        return switch (calls) {
          1 => right(Some(detectedChicago)),
          2 => right(const None()),
          _ => left(const VisitFailure.storage()),
        };
      });
      final found = (await WatchDetectedPlaces(location, detect)(notice))
          .getOrElse(identity)
          .toList();
      points
        ..add(chicagoPoint)
        ..add(chicagoPoint)
        ..add(chicagoPoint);
      await points.close();
      expect(await found, [detectedChicago]);
    });
  });
}
