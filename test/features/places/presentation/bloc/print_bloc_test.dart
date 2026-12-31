import 'package:app_core/app_core.dart';
import 'package:app_share/app_share.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:wherelog/features/places/application/get_place_log.dart';
import 'package:wherelog/features/places/application/load_map.dart';
import 'package:wherelog/features/places/application/share_print.dart';
import 'package:wherelog/features/places/domain/entities/place_map.dart';
import 'package:wherelog/features/places/domain/failures/map_failure.dart';
import 'package:wherelog/features/places/domain/failures/visit_failure.dart';
import 'package:wherelog/features/places/domain/services/place_log.dart';
import 'package:wherelog/features/places/domain/value_objects/map_view.dart';
import 'package:wherelog/features/places/domain/value_objects/visit_level.dart';
import 'package:wherelog/features/places/presentation/bloc/places_bloc.dart';
import 'package:wherelog/features/places/presentation/bloc/print_bloc.dart';

import '../../../../helpers/places_fixtures.dart';
import '../../application/share_print_test.dart';

class _MockLoadMap extends Mock implements LoadMap;

class _MockGetPlaceLog extends Mock implements GetPlaceLog;

class _MockSharePrint extends Mock implements SharePrint;

void main() {
  late _MockLoadMap loadMap;
  late _MockGetPlaceLog getPlaceLog;
  late _MockSharePrint sharePrint;
  const map = PlaceMap(view: MapView.world, shapes: [], backdrop: []);
  final log = PlaceLog.of([recordOf(france, VisitLevel.lived)]);
  final loaded = PrintState.loaded(
    view: MapView.world,
    map: map,
    log: log,
    shareFailure: const None(),
  );

  setUpAll(() {
    registerFallbackValue(const NoParams());
    registerFallbackValue(MapView.world);
    registerFallbackValue(SharePrintParams(sampleImage(), sampleAnchor()));
  });

  setUp(() {
    loadMap = _MockLoadMap();
    getPlaceLog = _MockGetPlaceLog();
    sharePrint = _MockSharePrint();
    when(() => loadMap(any())).thenAnswer((_) async => right(map));
    when(() => getPlaceLog(any())).thenAnswer((_) async => right(log));
  });

  PrintBloc build() => PrintBloc(loadMap, getPlaceLog, sharePrint);

  test('starts loading the world', () {
    expect(build().state, const PrintState.loading(MapView.world));
  });

  blocTest<PrintBloc, PrintState>(
    'loads the map and the log',
    build: build,
    act: (bloc) => bloc.add(const PrintEvent.shown(MapView.world)),
    expect: () => [const PrintState.loading(MapView.world), loaded],
  );

  blocTest<PrintBloc, PrintState>(
    'a map that cannot be read is an error',
    build: build,
    setUp: () =>
        when(() => loadMap(any()))
            .thenAnswer((_) async => left(const MapFailure.unreadable())),
    act: (bloc) => bloc.add(const PrintEvent.shown(MapView.usStates)),
    expect: () => [
      const PrintState.loading(MapView.usStates),
      const PrintState.error(
        MapView.usStates,
        PlacesLoadFailure.map(MapFailure.unreadable()),
      ),
    ],
  );

  blocTest<PrintBloc, PrintState>(
    'saved places that cannot be read are an error',
    build: build,
    setUp: () =>
        when(() => getPlaceLog(any()))
            .thenAnswer((_) async => left(const VisitFailure.storage())),
    act: (bloc) => bloc.add(const PrintEvent.shown(MapView.world)),
    expect: () => [
      const PrintState.loading(MapView.world),
      const PrintState.error(
        MapView.world,
        PlacesLoadFailure.visits(VisitFailure.storage()),
      ),
    ],
  );

  blocTest<PrintBloc, PrintState>(
    'a shared print clears the last failure',
    build: build,
    seed: () => PrintState.loaded(
      view: MapView.world,
      map: map,
      log: log,
      shareFailure: const Some(ShareFailure.unavailable()),
    ),
    setUp: () =>
        when(() => sharePrint(any()))
            .thenAnswer((_) async => right(ShareOutcome.dismissed)),
    act: (bloc) =>
        bloc.add(PrintEvent.shared(Some(sampleImage()), sampleAnchor())),
    expect: () => [loaded],
  );

  blocTest<PrintBloc, PrintState>(
    'a share sheet that fails to open is shown',
    build: build,
    seed: () => loaded,
    setUp: () =>
        when(() => sharePrint(any()))
            .thenAnswer((_) async => left(const ShareFailure.unavailable())),
    act: (bloc) =>
        bloc.add(PrintEvent.shared(Some(sampleImage()), sampleAnchor())),
    expect: () => [
      PrintState.loaded(
        view: MapView.world,
        map: map,
        log: log,
        shareFailure: const Some(ShareFailure.unavailable()),
      ),
    ],
  );

  blocTest<PrintBloc, PrintState>(
    'a print that could not be drawn is a failure, with nothing shared',
    build: build,
    seed: () => loaded,
    act: (bloc) => bloc.add(PrintEvent.shared(const None(), sampleAnchor())),
    expect: () => [
      PrintState.loaded(
        view: MapView.world,
        map: map,
        log: log,
        shareFailure: const Some(ShareFailure.unavailable()),
      ),
    ],
    verify: (_) => verifyNever(() => sharePrint(any())),
  );

  blocTest<PrintBloc, PrintState>(
    'a share while loading changes nothing',
    build: build,
    act: (bloc) => bloc.add(PrintEvent.shared(const None(), sampleAnchor())),
    expect: () => <PrintState>[],
  );
}
