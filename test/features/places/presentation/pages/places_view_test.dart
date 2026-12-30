import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:wherelog/features/places/domain/entities/place_map.dart';
import 'package:wherelog/features/places/domain/failures/map_failure.dart';
import 'package:wherelog/features/places/domain/failures/visit_failure.dart';
import 'package:wherelog/features/places/domain/services/place_log.dart';
import 'package:wherelog/features/places/domain/value_objects/country_code.dart';
import 'package:wherelog/features/places/domain/value_objects/map_view.dart';
import 'package:wherelog/features/places/domain/value_objects/visit_level.dart';
import 'package:wherelog/features/places/presentation/bloc/detection_bloc.dart';
import 'package:wherelog/features/places/presentation/bloc/places_bloc.dart';
import 'package:wherelog/features/places/presentation/bloc/sync_bloc.dart';
import 'package:wherelog/features/places/presentation/pages/places_view.dart';
import 'package:wherelog/features/places/presentation/widgets/flat_place_map.dart';
import 'package:wherelog/features/places/presentation/widgets/globe_place_map.dart';
import 'package:wherelog/features/places/presentation/widgets/place_sheet.dart';
import 'package:wherelog/features/places/presentation/widgets/review_sheet.dart';
import 'package:wherelog/theme/app_theme.dart';

import '../../../../helpers/detection.dart';
import '../../../../helpers/places_fixtures.dart';
import '../../../../helpers/pump_app.dart';
import '../widgets/review_sheet_test.dart' show sampleReview;

class _MockPlacesBloc extends MockBloc<PlacesEvent, PlacesState>
    implements PlacesBloc;

/// Two squares side by side: Illinois on the left, Cook County's square on
/// the right (any place will do for a flat map).
final PlaceMap _states = PlaceMap(
  view: MapView.usStates,
  shapes: [
    MapShape(
      place: illinois,
      name: const PlaceName(en: 'Illinois', es: 'Illinois'),
      polygons: const [
        [
          [0, 0, 100, 0, 100, 100, 0, 100],
        ],
      ],
    ),
    MapShape(
      place: cookCounty,
      name: const PlaceName(en: 'Cook', es: 'Cook'),
      polygons: const [
        [
          [100, 0, 200, 0, 200, 100, 100, 100],
        ],
      ],
    ),
  ],
  backdrop: const [],
);

/// A country around the point the globe faces first, and land without a
/// code.
final PlaceMap _world = PlaceMap(
  view: MapView.world,
  shapes: [
    MapShape(
      place: france,
      name: const PlaceName(en: 'France', es: 'Francia'),
      polygons: const [
        [
          [-40, 15, -20, 15, -20, 35, -40, 35],
        ],
      ],
    ),
  ],
  backdrop: const [
    [
      [10, 10, 20, 10, 20, 20],
    ],
  ],
);

PlacesState _loaded(
  PlaceMap map,
  PlaceLog log, [
  VisitFailure? failure,
  Set<CountryCode> regionCountries = const {},
]) => PlacesState.loaded(
  view: map.view,
  map: map,
  log: log,
  regionCountries: regionCountries,
  saveFailure: Option.fromNullable(failure),
);

final MapView _canada = MapView.regions(
  countryOf('CA'),
  const PlaceName(en: 'Canada', es: 'Canadá'),
);

/// Ontario on its own, as on Canada's regions map.
final PlaceMap _ontario = PlaceMap(
  view: _canada,
  shapes: [
    MapShape(
      place: ontario,
      name: const PlaceName(en: 'Ontario', es: 'Ontario'),
      polygons: const [
        [
          [0, 0, 100, 0, 100, 100, 0, 100],
        ],
      ],
    ),
  ],
  backdrop: const [],
);

/// The `CustomPaint` drawn by a painter of type [T].
Finder _painted<T>() => find.byWidgetPredicate(
  (widget) => widget is CustomPaint && widget.painter is T,
);

void main() {
  late _MockPlacesBloc bloc;

  setUp(() => bloc = _MockPlacesBloc());

  Future<void> pumpView(
    WidgetTester tester,
    PlacesState state, {
    Stream<PlacesState> changes = const Stream.empty(),
    ThemeData? theme,
    Locale locale = const Locale('en'),
    DetectionBloc? detection,
    SyncBloc? sync,
  }) async {
    whenListen(bloc, changes, initialState: state);
    await tester.pumpApp(
      withDetection(
        BlocProvider<PlacesBloc>.value(value: bloc, child: const PlacesView()),
        bloc: detection,
        sync: sync,
      ),
      theme: theme,
      locale: locale,
    );
  }

  testWidgets('shows a spinner while loading', (tester) async {
    await pumpView(tester, const PlacesState.loading(MapView.world));
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('offers to try again when loading failed', (tester) async {
    await pumpView(
      tester,
      const PlacesState.error(
        MapView.world,
        PlacesLoadFailure.map(MapFailure.unreadable()),
      ),
    );
    expect(find.text('Your places could not be loaded.'), findsOneWidget);
    await tester.tap(find.text('Try again'));
    verify(() => bloc.add(const PlacesEvent.retried())).called(1);
  });

  testWidgets('counts the places that count as visited', (tester) async {
    await pumpView(
      tester,
      _loaded(
        _states,
        PlaceLog.of([
          recordOf(illinois, VisitLevel.visited),
          recordOf(cookCounty, VisitLevel.airportOnly, n: 2),
        ]),
      ),
    );
    expect(find.text('1 of 2 visited'), findsOneWidget);
  });

  testWidgets('the segmented control switches maps', (tester) async {
    await pumpView(tester, _loaded(_states, PlaceLog.empty));
    await tester.tap(find.text('US counties'));
    verify(() => bloc.add(const PlacesEvent.viewChanged(MapView.usCounties)))
        .called(1);
  });

  testWidgets('tapping a place on a flat map opens its sheet', (tester) async {
    await pumpView(tester, _loaded(_states, PlaceLog.empty));
    final map = tester.getRect(_painted<FlatMapPainter>());
    await tester.tapAt(map.centerLeft + Offset(map.width / 4, 0));
    await tester.pumpAndSettle();
    expect(find.byType(PlaceSheet), findsOneWidget);
    expect(find.text('Illinois'), findsOneWidget);
    expect(find.text('Not marked'), findsOneWidget);

    await tester.tap(find.text('Stayed overnight'));
    await tester.pumpAndSettle();
    verify(
      () => bloc.add(PlacesEvent.marked(illinois, VisitLevel.stayedOvernight)),
    ).called(1);
    expect(find.byType(PlaceSheet), findsNothing);
  });

  testWidgets('a tap outside every place opens nothing', (tester) async {
    await pumpView(tester, _loaded(_states, PlaceLog.empty));
    await tester.tapAt(const Offset(5, 590));
    await tester.pumpAndSettle();
    expect(find.byType(PlaceSheet), findsNothing);
  });

  testWidgets('the globe turns with a finger and opens a tapped country', (
    tester,
  ) async {
    await pumpView(tester, _loaded(_world, PlaceLog.empty));
    final globe = _painted<GlobePainter>();
    await tester.tapAt(tester.getCenter(globe));
    await tester.pumpAndSettle();
    expect(find.text('France'), findsOneWidget);
    Navigator.pop(tester.element(find.byType(PlaceSheet)));
    await tester.pumpAndSettle();

    // Off the globe, and on the sea: nothing opens.
    await tester.tapAt(tester.getTopLeft(globe) + const Offset(2, 2));
    await tester.pumpAndSettle();
    await tester.drag(globe, const Offset(300, 0));
    await tester.pumpAndSettle();
    await tester.tapAt(tester.getCenter(globe));
    await tester.pumpAndSettle();
    expect(find.byType(PlaceSheet), findsNothing);
  });

  group('cities', () {
    final cities = PlaceMap(
      view: MapView.cities,
      shapes: [
        MapShape(
          place: chicago,
          name: const PlaceName(en: 'Chicago', es: 'Chicago'),
          polygons: const [],
          where: const Some(
            PlaceName(en: 'Cook, Illinois', es: 'Cook, Illinois'),
          ),
        ),
      ],
      backdrop: const [],
    );

    testWidgets('lists cities with where they are, and no map to switch to', (
      tester,
    ) async {
      await pumpView(
        tester,
        _loaded(cities, PlaceLog.of([recordOf(chicago, VisitLevel.lived)])),
      );
      expect(find.text('1 city visited'), findsOneWidget);
      expect(find.text('Cook, Illinois · Lived'), findsOneWidget);
      expect(find.byTooltip('Show list'), findsNothing);
      await tester.tap(find.text('Chicago'));
      await tester.pumpAndSettle();
      expect(find.byType(PlaceSheet), findsOneWidget);
    });

    testWidgets('the Cities segment opens the list', (tester) async {
      await pumpView(tester, _loaded(_states, PlaceLog.empty));
      await tester.tap(find.text('Cities'));
      verify(() => bloc.add(const PlacesEvent.viewChanged(MapView.cities)))
          .called(1);
    });

    testWidgets('while the list loads there is no map to switch to', (
      tester,
    ) async {
      await pumpView(tester, const PlacesState.loading(MapView.cities));
      expect(find.byTooltip('Show list'), findsNothing);
    });
  });

  group('regions', () {
    testWidgets('a country with regions offers to show them', (tester) async {
      await pumpView(
        tester,
        _loaded(_world, PlaceLog.empty, null, {countryOf('FR')}),
      );
      await tester.tap(find.byTooltip('Show list'));
      await tester.pump();
      await tester.tap(find.text('France'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Show regions'));
      await tester.pumpAndSettle();
      verify(
        () => bloc.add(
          PlacesEvent.viewChanged(
            MapView.regions(
              countryOf('FR'),
              const PlaceName(en: 'France', es: 'Francia'),
            ),
          ),
        ),
      ).called(1);
      expect(find.byType(PlaceSheet), findsNothing);
    });

    testWidgets('a country without regions offers none', (tester) async {
      await pumpView(tester, _loaded(_world, PlaceLog.empty));
      await tester.tap(find.byTooltip('Show list'));
      await tester.pump();
      await tester.tap(find.text('France'));
      await tester.pumpAndSettle();
      expect(find.text('Show regions'), findsNothing);
    });

    testWidgets('a regions map is titled and goes back to the world', (
      tester,
    ) async {
      await pumpView(tester, _loaded(_ontario, PlaceLog.empty));
      expect(find.text('Regions of Canada'), findsOneWidget);
      expect(find.byType(FlatPlaceMap), findsOneWidget);
      await tester.tap(find.text('World'));
      verify(() => bloc.add(const PlacesEvent.viewChanged(MapView.world)))
          .called(1);
    });
  });

  group('list', () {
    final log = PlaceLog.of([recordOf(chicago, VisitLevel.lived)]);

    Future<void> showList(WidgetTester tester, {Locale? locale}) async {
      await pumpView(
        tester,
        _loaded(_states, log),
        locale: locale ?? const Locale('en'),
      );
      await tester.tap(
        find.byTooltip(locale == null ? 'Show list' : 'Ver lista'),
      );
      await tester.pump();
    }

    testWidgets('lists places by name with their levels', (tester) async {
      await showList(tester);
      expect(find.text('Cook, IL'), findsOneWidget);
      expect(find.text('Illinois'), findsOneWidget);
      // Chicago's mark rolls up to both.
      expect(find.text('Lived'), findsNWidgets(2));

      await tester.tap(find.byTooltip('Show map'));
      await tester.pump();
      expect(find.byType(ListTile), findsNothing);
    });

    testWidgets('searches by the start of a word, without accents', (
      tester,
    ) async {
      await showList(tester);
      await tester.enterText(find.byType(TextField), 'ill');
      await tester.pump();
      expect(find.byType(ListTile), findsOneWidget);
      await tester.enterText(find.byType(TextField), 'xyz');
      await tester.pump();
      expect(find.text('No places match'), findsOneWidget);
    });

    testWidgets('a rolled-up level is offered, not ticked', (tester) async {
      await showList(tester);
      await tester.tap(find.text('Illinois'));
      await tester.pumpAndSettle();
      expect(find.text('Lived, from places inside it'), findsOneWidget);
      expect(find.text('Clear mark'), findsNothing);
    });

    testWidgets('clears a mark made by hand', (tester) async {
      await pumpView(
        tester,
        _loaded(_states, PlaceLog.of([recordOf(illinois, VisitLevel.visited)])),
      );
      await tester.tap(find.byTooltip('Show list'));
      await tester.pump();
      await tester.tap(find.text('Illinois'));
      await tester.pumpAndSettle();
      expect(find.text('Visited'), findsNWidgets(3));
      await tester.tap(find.text('Clear mark'));
      await tester.pumpAndSettle();
      verify(() => bloc.add(PlacesEvent.cleared(illinois))).called(1);
    });

    testWidgets('shows names in the app language', (tester) async {
      await pumpView(
        tester,
        _loaded(_world, PlaceLog.empty),
        locale: const Locale('es'),
      );
      await tester.tap(find.byTooltip('Ver lista'));
      await tester.pump();
      expect(find.text('Francia'), findsOneWidget);
    });
  });

  testWidgets('reports a change that could not be saved', (tester) async {
    final before = _loaded(_states, PlaceLog.empty);
    await pumpView(
      tester,
      before,
      changes: Stream.value(
        _loaded(_states, PlaceLog.empty, const VisitFailure.storage()),
      ),
    );
    await tester.pump();
    expect(find.text('That change could not be saved.'), findsOneWidget);
  });

  group('places from your location', () {
    testWidgets('starts finding places, with the notice in the app language', (
      tester,
    ) async {
      final detection = detectionBlocIn();
      await pumpView(
        tester,
        _loaded(_states, PlaceLog.of(const [])),
        detection: detection,
        locale: const Locale('es'),
      );
      verify(
        () => detection.add(
          const DetectionEvent.started((
            title: 'Wherelog está buscando lugares',
            text: 'Desactívalo en Lugares según tu ubicación.',
          )),
        ),
      ).called(1);
    });

    testWidgets('the app bar opens the review list', (tester) async {
      await pumpView(tester, _loaded(_states, PlaceLog.of(const [])));
      expect(find.text('Review'), findsNothing);
      await tester.tap(find.byTooltip('Places from your location'));
      await tester.pumpAndSettle();
      expect(find.byType(ReviewSheet), findsOneWidget);
    });

    testWidgets('a banner counts the places waiting and opens them', (
      tester,
    ) async {
      await pumpView(
        tester,
        _loaded(_states, PlaceLog.of(const [])),
        detection: detectionBlocIn(sampleReview),
      );
      expect(find.text('2 places to review'), findsOneWidget);
      await tester.tap(find.text('Review'));
      await tester.pumpAndSettle();
      expect(find.byType(ReviewSheet), findsOneWidget);
    });

    testWidgets('a confirmed place updates the map', (tester) async {
      final log = PlaceLog.of([recordOf(illinois, VisitLevel.visited)]);
      final detection = MockDetectionBloc();
      whenListen(
        detection,
        Stream.fromIterable([
          const DetectionState.loading(),
          DetectionState.ready(
            on: false,
            pending: const [],
            access: const None(),
            failure: const None(),
            log: Some(log),
          ),
        ]),
        initialState: const DetectionState.loading(),
      );
      await pumpView(
        tester,
        _loaded(_states, PlaceLog.of(const [])),
        detection: detection,
      );
      await tester.pump();
      verify(() => bloc.add(PlacesEvent.logChanged(log))).called(1);
    });
  });

  group('sync', () {
    testWidgets('marks that came in from another device update the map', (
      tester,
    ) async {
      final log = PlaceLog.of([recordOf(illinois, VisitLevel.lived)]);
      await pumpView(
        tester,
        _loaded(_states, PlaceLog.of(const [])),
        sync: syncBlocIn(
          idleSync,
          Stream.value(idleSync.copyWith(signedIn: true, log: Some(log))),
        ),
      );
      await tester.pump();
      verify(() => bloc.add(PlacesEvent.logChanged(log))).called(1);
    });

    testWidgets('a mark made here starts a sync', (tester) async {
      final sync = syncBlocIn();
      await pumpView(
        tester,
        _loaded(_states, PlaceLog.of(const [])),
        changes: Stream.value(
          _loaded(_states, PlaceLog.of([recordOf(illinois, VisitLevel.lived)])),
        ),
        sync: sync,
      );
      await tester.pump();
      verify(() => sync.add(const SyncEvent.requested())).called(1);
    });
  });

  group('accessibility guidelines', () {
    final states = <String, PlacesState>{
      'states': _loaded(_states, PlaceLog.empty),
      'world': _loaded(_world, PlaceLog.empty),
      'error': const PlacesState.error(
        MapView.world,
        PlacesLoadFailure.visits(VisitFailure.storage()),
      ),
    };
    final themes = <String, ThemeData>{
      'light': AppTheme.light(),
      'dark': AppTheme.dark(),
    };
    for (final MapEntry(key: stateName, value: state) in states.entries) {
      for (final MapEntry(key: themeName, value: theme) in themes.entries) {
        testWidgets('$stateName / $themeName meets guidelines', (tester) async {
          final semantics = tester.ensureSemantics();
          await pumpView(tester, state, theme: theme);
          await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
          await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
          await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
          await expectLater(tester, meetsGuideline(textContrastGuideline));
          semantics.dispose();
        });
      }
    }
  });
}
