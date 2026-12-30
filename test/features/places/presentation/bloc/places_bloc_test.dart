import 'package:app_core/app_core.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:wherelog/features/places/application/clear_place.dart';
import 'package:wherelog/features/places/application/get_place_log.dart';
import 'package:wherelog/features/places/application/load_map.dart';
import 'package:wherelog/features/places/application/load_region_countries.dart';
import 'package:wherelog/features/places/application/mark_place.dart';
import 'package:wherelog/features/places/domain/entities/place_map.dart';
import 'package:wherelog/features/places/domain/entities/visit_record.dart';
import 'package:wherelog/features/places/domain/failures/map_failure.dart';
import 'package:wherelog/features/places/domain/failures/visit_failure.dart';
import 'package:wherelog/features/places/domain/services/place_log.dart';
import 'package:wherelog/features/places/domain/value_objects/country_code.dart';
import 'package:wherelog/features/places/domain/value_objects/map_view.dart';
import 'package:wherelog/features/places/domain/value_objects/place_kind.dart';
import 'package:wherelog/features/places/domain/value_objects/place_ref.dart';
import 'package:wherelog/features/places/domain/value_objects/visit_level.dart';
import 'package:wherelog/features/places/presentation/bloc/places_bloc.dart';

import '../../../../helpers/places_fixtures.dart';

class _MockLoadMap extends Mock implements LoadMap;

class _MockGetPlaceLog extends Mock implements GetPlaceLog;

class _MockMarkPlace extends Mock implements MarkPlace;

class _MockClearPlace extends Mock implements ClearPlace;

class _MockLoadRegionCountries extends Mock implements LoadRegionCountries;

void main() {
  late _MockLoadMap loadMap;
  late _MockGetPlaceLog getPlaceLog;
  late _MockMarkPlace markPlace;
  late _MockClearPlace clearPlace;
  late _MockLoadRegionCountries loadRegionCountries;

  const world = PlaceMap(view: MapView.world, shapes: [], backdrop: []);
  const states = PlaceMap(view: MapView.usStates, shapes: [], backdrop: []);
  final marked = PlaceLog.of([recordOf(illinois, VisitLevel.lived)]);

  setUpAll(() {
    registerFallbackValue(MapView.world);
    registerFallbackValue(const NoParams());
    registerFallbackValue(france);
    registerFallbackValue(
      MarkPlaceParams(
        place: france,
        level: VisitLevel.visited,
        date: const None(),
        source: VisitSource.manual,
      ),
    );
  });

  setUp(() {
    loadMap = _MockLoadMap();
    getPlaceLog = _MockGetPlaceLog();
    markPlace = _MockMarkPlace();
    clearPlace = _MockClearPlace();
    loadRegionCountries = _MockLoadRegionCountries();
    when(() => loadRegionCountries(any()))
        .thenAnswer((_) async => left(const MapFailure.unreadable()));
    when(() => loadMap(MapView.world)).thenAnswer((_) async => right(world));
    when(() => loadMap(MapView.usStates))
        .thenAnswer((_) async => right(states));
    when(() => getPlaceLog(any()))
        .thenAnswer((_) async => right(PlaceLog.empty));
  });

  PlacesBloc build() => PlacesBloc(
    loadMap,
    getPlaceLog,
    markPlace,
    clearPlace,
    loadRegionCountries,
  );

  PlacesState loaded(PlaceMap map, PlaceLog log, [VisitFailure? failure]) =>
      PlacesState.loaded(
        view: map.view,
        map: map,
        log: log,
        regionCountries: const {},
        saveFailure: Option.fromNullable(failure),
      );

  blocTest<PlacesBloc, PlacesState>(
    'starts on the world map with the saved levels',
    build: build,
    act: (bloc) => bloc.add(const PlacesEvent.started()),
    expect: () => [
      const PlacesState.loading(MapView.world),
      loaded(world, PlaceLog.empty),
    ],
  );

  blocTest<PlacesBloc, PlacesState>(
    'opens the regions of a country that has them',
    build: build,
    setUp: () {
      final canada = MapView.regions(
        countryOf('CA'),
        const PlaceName(en: 'Canada', es: 'Canadá'),
      );
      when(() => loadMap(canada)).thenAnswer(
        (_) async => right(PlaceMap(view: canada, shapes: [], backdrop: [])),
      );
      when(() => loadRegionCountries(any())).thenAnswer(
        (_) async => right<MapFailure, Set<CountryCode>>({countryOf('CA')}),
      );
    },
    act: (bloc) => bloc.add(
      PlacesEvent.viewChanged(
        MapView.regions(
          countryOf('CA'),
          const PlaceName(en: 'Canada', es: 'Canadá'),
        ),
      ),
    ),
    skip: 1,
    expect: () => [
      isA<PlacesLoaded>()
          .having((state) => state.view.kind, 'kind', PlaceKind.region)
          .having((state) => state.regionCountries, 'regionCountries', {
            countryOf('CA'),
          }),
    ],
  );

  blocTest<PlacesBloc, PlacesState>(
    'switches to another map',
    build: build,
    act: (bloc) => bloc.add(const PlacesEvent.viewChanged(MapView.usStates)),
    expect: () => [
      const PlacesState.loading(MapView.usStates),
      loaded(states, PlaceLog.empty),
    ],
  );

  blocTest<PlacesBloc, PlacesState>(
    'shows a map that cannot be read, and retries the same map',
    build: build,
    setUp: () =>
        when(() => loadMap(MapView.usStates))
            .thenAnswer((_) async => left(const MapFailure.unreadable())),
    act: (bloc) => bloc
      ..add(const PlacesEvent.viewChanged(MapView.usStates))
      ..add(const PlacesEvent.retried()),
    expect: () => [
      const PlacesState.loading(MapView.usStates),
      const PlacesState.error(
        MapView.usStates,
        PlacesLoadFailure.map(MapFailure.unreadable()),
      ),
      const PlacesState.loading(MapView.usStates),
      const PlacesState.error(
        MapView.usStates,
        PlacesLoadFailure.map(MapFailure.unreadable()),
      ),
    ],
  );

  blocTest<PlacesBloc, PlacesState>(
    'shows saved places that cannot be read',
    build: build,
    setUp: () =>
        when(() => getPlaceLog(any()))
            .thenAnswer((_) async => left(const VisitFailure.storage())),
    act: (bloc) => bloc.add(const PlacesEvent.retried()),
    expect: () => [
      const PlacesState.loading(MapView.world),
      const PlacesState.error(
        MapView.world,
        PlacesLoadFailure.visits(VisitFailure.storage()),
      ),
    ],
  );

  blocTest<PlacesBloc, PlacesState>(
    'retrying while loading reloads the map being loaded',
    build: build,
    seed: () => const PlacesState.loading(MapView.usStates),
    act: (bloc) => bloc.add(const PlacesEvent.retried()),
    // The loading state is the seed already, so only the result is new.
    expect: () => [loaded(states, PlaceLog.empty)],
  );

  blocTest<PlacesBloc, PlacesState>(
    'retrying a loaded map reloads it',
    build: build,
    seed: () => loaded(states, PlaceLog.empty),
    act: (bloc) => bloc.add(const PlacesEvent.retried()),
    expect: () => [
      const PlacesState.loading(MapView.usStates),
      loaded(states, PlaceLog.empty),
    ],
  );

  blocTest<PlacesBloc, PlacesState>(
    'marks a place by hand and shows the new levels',
    build: build,
    seed: () => loaded(world, PlaceLog.empty, const VisitFailure.storage()),
    setUp: () =>
        when(() => markPlace(any())).thenAnswer((_) async => right(marked)),
    act: (bloc) => bloc.add(PlacesEvent.marked(illinois, VisitLevel.lived)),
    expect: () => [loaded(world, marked)],
    verify: (_) => verify(
      () => markPlace(
        MarkPlaceParams(
          place: illinois,
          level: VisitLevel.lived,
          date: const None(),
          source: VisitSource.manual,
        ),
      ),
    ).called(1),
  );

  blocTest<PlacesBloc, PlacesState>(
    'shows marks made elsewhere',
    build: build,
    seed: () => loaded(world, PlaceLog.empty),
    act: (bloc) => bloc.add(PlacesEvent.logChanged(marked)),
    expect: () => [loaded(world, marked)],
  );

  blocTest<PlacesBloc, PlacesState>(
    'keeps the levels and reports a change that could not be saved',
    build: build,
    seed: () => loaded(world, marked),
    setUp: () =>
        when(() => clearPlace(any()))
            .thenAnswer((_) async => left(const VisitFailure.storage())),
    act: (bloc) => bloc.add(PlacesEvent.cleared(illinois)),
    expect: () => [loaded(world, marked, const VisitFailure.storage())],
  );

  blocTest<PlacesBloc, PlacesState>(
    'changes nothing before a map is shown',
    build: build,
    act: (bloc) => bloc.add(PlacesEvent.cleared(illinois)),
    expect: () => <PlacesState>[],
    verify: (_) => verifyNever(() => clearPlace(any<PlaceRef>())),
  );
}
