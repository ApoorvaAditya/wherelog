import 'dart:async';

import 'package:app_core/app_core.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:wherelog/features/places/application/detection_use_cases.dart';
import 'package:wherelog/features/places/domain/entities/detected_place.dart';
import 'package:wherelog/features/places/domain/failures/visit_failure.dart';
import 'package:wherelog/features/places/domain/repositories/i_location_source.dart';
import 'package:wherelog/features/places/domain/services/place_log.dart';
import 'package:wherelog/features/places/domain/value_objects/visit_level.dart';
import 'package:wherelog/features/places/presentation/bloc/detection_bloc.dart';

import '../../../../helpers/detection.dart';
import '../../../../helpers/places_fixtures.dart';
import '../../data/models/detected_place_model_test.dart';

class _MockGetDetection extends Mock implements GetDetection;

class _MockSetDetecting extends Mock implements SetDetecting;

class _MockRequestAccess extends Mock implements RequestLocationAccess;

class _MockWatch extends Mock implements WatchDetectedPlaces;

class _MockConfirm extends Mock implements ConfirmDetectedPlace;

class _MockDismiss extends Mock implements DismissDetectedPlace;

void main() {
  const notice = (title: 'Finding', text: 'Places');
  late _MockGetDetection getDetection;
  late _MockSetDetecting setDetecting;
  late _MockRequestAccess requestAccess;
  late _MockWatch watch;
  late _MockConfirm confirm;
  late _MockDismiss dismiss;
  late StreamController<DetectedPlace> found;
  final log = PlaceLog.of([recordOf(chicago, VisitLevel.visited)]);

  DetectionState ready({
    bool on = false,
    List<DetectedPlace> pending = const [],
    Option<LocationAccess> access = const None(),
    Option<VisitFailure> failure = const None(),
    Option<PlaceLog> log = const None(),
  }) => DetectionState.ready(
    on: on,
    pending: pending,
    access: access,
    failure: failure,
    log: log,
  );

  setUpAll(() {
    registerFallbackValue(const NoParams());
    registerFallbackValue(
      ConfirmDetectedPlaceParams(detectedChicago, VisitLevel.visited),
    );
    registerFallbackValue(detectedChicago);
  });

  setUp(() {
    getDetection = _MockGetDetection();
    setDetecting = _MockSetDetecting();
    requestAccess = _MockRequestAccess();
    watch = _MockWatch();
    confirm = _MockConfirm();
    dismiss = _MockDismiss();
    found = StreamController<DetectedPlace>();
    when(() => watch(notice)).thenAnswer((_) async => right(found.stream));
    when(() => setDetecting(any())).thenAnswer((_) async => right(unit));
  });

  tearDown(() => unawaited(found.close()));

  DetectionBloc build() => DetectionBloc(
    getDetection,
    setDetecting,
    requestAccess,
    watch,
    confirm,
    dismiss,
  );

  blocTest<DetectionBloc, DetectionState>(
    'reads the list, and finds nothing while off',
    build: build,
    setUp: () => when(() => getDetection(any())).thenAnswer(
      (_) async => right(Detection(on: false, pending: [detectedFrance])),
    ),
    act: (bloc) => bloc.add(const DetectionEvent.started(notice)),
    expect: () => [
      ready(pending: [detectedFrance]),
    ],
    verify: (_) => verifyNever(() => watch(notice)),
  );

  blocTest<DetectionBloc, DetectionState>(
    'when on, adds each place found to the list',
    build: build,
    setUp: () => when(() => getDetection(any()))
        .thenAnswer((_) async => right(const Detection(on: true, pending: []))),
    act: (bloc) async {
      bloc.add(const DetectionEvent.started(notice));
      await Future<void>.delayed(Duration.zero);
      found.add(detectedChicago);
    },
    expect: () => [
      ready(on: true),
      ready(on: true, pending: [detectedChicago]),
    ],
  );

  blocTest<DetectionBloc, DetectionState>(
    'a list that cannot be read is an error',
    build: build,
    setUp: () =>
        when(() => getDetection(any()))
            .thenAnswer((_) async => left(const VisitFailure.storage())),
    act: (bloc) => bloc.add(const DetectionEvent.started(notice)),
    expect: () => [const DetectionState.error(VisitFailure.storage())],
  );

  blocTest<DetectionBloc, DetectionState>(
    'turning on asks for access, saves the switch and starts finding',
    build: build,
    seed: ready,
    setUp: () =>
        when(() => requestAccess(any()))
            .thenAnswer((_) async => right(LocationAccess.always)),
    act: (bloc) async {
      bloc.add(const DetectionEvent.turnedOn(notice));
      await Future<void>.delayed(Duration.zero);
      found.add(detectedChicago);
    },
    expect: () => [
      ready(on: true, access: const Some(LocationAccess.always)),
      ready(
        on: true,
        access: const Some(LocationAccess.always),
        pending: [detectedChicago],
      ),
    ],
    verify: (_) => verify(() => setDetecting(true)).called(1),
  );

  for (final refused in [
    LocationAccess.denied,
    LocationAccess.deniedForever,
    LocationAccess.unavailable,
  ]) {
    blocTest<DetectionBloc, DetectionState>(
      'access that is ${refused.name} leaves it off',
      build: build,
      seed: ready,
      setUp: () =>
          when(() => requestAccess(any()))
              .thenAnswer((_) async => right(refused)),
      act: (bloc) => bloc.add(const DetectionEvent.turnedOn(notice)),
      expect: () => [ready(access: Some(refused))],
      verify: (_) => verifyNever(() => setDetecting(any())),
    );
  }

  blocTest<DetectionBloc, DetectionState>(
    'a switch that cannot be saved stays off',
    build: build,
    seed: ready,
    setUp: () {
      when(() => requestAccess(any()))
          .thenAnswer((_) async => right(LocationAccess.whileOpen));
      when(() => setDetecting(true))
          .thenAnswer((_) async => left(const VisitFailure.storage()));
    },
    act: (bloc) => bloc.add(const DetectionEvent.turnedOn(notice)),
    expect: () => [
      ready(
        access: const Some(LocationAccess.whileOpen),
        failure: const Some(VisitFailure.storage()),
      ),
    ],
    verify: (_) => verifyNever(() => watch(notice)),
  );

  blocTest<DetectionBloc, DetectionState>(
    'turning off stops finding, and says when it cannot be saved',
    build: build,
    seed: () => ready(on: true),
    setUp: () =>
        when(() => setDetecting(false))
            .thenAnswer((_) async => left(const VisitFailure.storage())),
    act: (bloc) async {
      bloc
        ..add(const DetectionEvent.watched(Some(notice)))
        ..add(const DetectionEvent.turnedOff());
      await Future<void>.delayed(Duration.zero);
      found.add(detectedChicago);
    },
    expect: () => [ready(failure: const Some(VisitFailure.storage()))],
  );

  blocTest<DetectionBloc, DetectionState>(
    'turning off saves the switch',
    build: build,
    seed: () => ready(on: true),
    act: (bloc) => bloc.add(const DetectionEvent.turnedOff()),
    expect: () => [ready()],
  );

  blocTest<DetectionBloc, DetectionState>(
    'confirming takes the place off the list and passes the marks on',
    build: build,
    seed: () => ready(pending: [detectedChicago, detectedFrance]),
    setUp: () => when(() => confirm(any())).thenAnswer((_) async => right(log)),
    act: (bloc) =>
        bloc.add(DetectionEvent.confirmed(detectedChicago, VisitLevel.visited)),
    expect: () => [
      ready(pending: [detectedFrance], log: Some(log)),
    ],
  );

  blocTest<DetectionBloc, DetectionState>(
    'dismissing keeps the last marks',
    build: build,
    seed: () => ready(pending: [detectedFrance], log: Some(log)),
    setUp: () =>
        when(() => dismiss(any())).thenAnswer((_) async => right(unit)),
    act: (bloc) => bloc.add(DetectionEvent.dismissed(detectedFrance)),
    expect: () => [ready(log: Some(log))],
  );

  blocTest<DetectionBloc, DetectionState>(
    'a confirm that fails keeps the place, and says so',
    build: build,
    seed: () => ready(pending: [detectedChicago]),
    setUp: () =>
        when(() => confirm(any()))
            .thenAnswer((_) async => left(const VisitFailure.storage())),
    act: (bloc) =>
        bloc.add(DetectionEvent.confirmed(detectedChicago, VisitLevel.lived)),
    expect: () => [
      ready(
        pending: [detectedChicago],
        failure: const Some(VisitFailure.storage()),
      ),
    ],
  );

  blocTest<DetectionBloc, DetectionState>(
    'nothing is changed before the list is read',
    build: build,
    setUp: () =>
        when(() => requestAccess(any()))
            .thenAnswer((_) async => right(LocationAccess.always)),
    act: (bloc) => bloc
      ..add(DetectionEvent.dismissed(detectedChicago))
      ..add(const DetectionEvent.turnedOn(notice))
      ..add(const DetectionEvent.turnedOff()),
    expect: () => <DetectionState>[],
  );

  blocTest<DetectionBloc, DetectionState>(
    'places found while off are not added',
    build: build,
    seed: ready,
    act: (bloc) async {
      bloc.add(const DetectionEvent.watched(Some(notice)));
      await Future<void>.delayed(Duration.zero);
      found.add(detectedChicago);
    },
    expect: () => <DetectionState>[],
  );

  test('the idle state used by screens is off with nothing waiting', () {
    expect(idleDetection, ready());
  });
}
