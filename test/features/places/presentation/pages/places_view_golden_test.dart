import 'package:alchemist/alchemist.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wherelog/features/places/domain/entities/place_map.dart';
import 'package:wherelog/features/places/domain/failures/map_failure.dart';
import 'package:wherelog/features/places/domain/services/place_log.dart';
import 'package:wherelog/features/places/domain/value_objects/map_view.dart';
import 'package:wherelog/features/places/domain/value_objects/visit_level.dart';
import 'package:wherelog/features/places/presentation/bloc/places_bloc.dart';
import 'package:wherelog/features/places/presentation/pages/places_view.dart';
import 'package:wherelog/theme/app_theme.dart';

import '../../../../helpers/detection.dart';
import '../../../../helpers/golden.dart';
import '../../../../helpers/places_fixtures.dart';
import '../../../../helpers/places_maps.dart';

class _MockPlacesBloc extends MockBloc<PlacesEvent, PlacesState>
    implements PlacesBloc;

final PlaceLog _log = PlaceLog.of([
  recordOf(chicago, VisitLevel.lived),
  recordOf(france, VisitLevel.stayedOvernight, n: 2),
  recordOf(ontario, VisitLevel.passedThrough, n: 3),
  recordOf(illinois, VisitLevel.lived, n: 4),
  recordOf(cookCounty, VisitLevel.lived, n: 5),
]);

PlacesState _loaded(MapView view) => PlacesState.loaded(
  view: view,
  map: bundledMap(view),
  log: _log,
  regionCountries: const {},
  saveFailure: const None(),
);

Widget _view(
  PlacesState state, {
  ThemeData? theme,
  TextDirection textDirection = TextDirection.ltr,
}) {
  final bloc = _MockPlacesBloc();
  whenListen(bloc, const Stream<PlacesState>.empty(), initialState: state);
  return goldenScreen(
    withDetection(
      BlocProvider<PlacesBloc>.value(value: bloc, child: const PlacesView()),
    ),
    theme: theme,
    textDirection: textDirection,
  );
}

Future<void> main() async {
  await goldenTest(
    'PlacesView',
    fileName: 'places_view',
    builder: () => GoldenTestGroup(
      columns: 2,
      children: [
        GoldenTestScenario(
          name: 'world globe',
          child: _view(_loaded(MapView.world)),
        ),
        GoldenTestScenario(
          name: 'regions of Canada',
          child: _view(
            _loaded(
              MapView.regions(
                countryOf('CA'),
                const PlaceName(en: 'Canada', es: 'Canadá'),
              ),
            ),
          ),
        ),
        GoldenTestScenario(
          name: 'US states',
          child: _view(_loaded(MapView.usStates)),
        ),
        GoldenTestScenario(
          name: 'US counties / dark',
          child: _view(_loaded(MapView.usCounties), theme: AppTheme.dark()),
        ),
        GoldenTestScenario(
          name: 'error',
          child: _view(
            const PlacesState.error(
              MapView.world,
              PlacesLoadFailure.map(MapFailure.unreadable()),
            ),
          ),
        ),
        GoldenTestScenario.withTextScaleFactor(
          name: 'US states / 2x text',
          textScaler: const TextScaler.linear(2),
          child: _view(_loaded(MapView.usStates)),
        ),
        GoldenTestScenario(
          name: 'US states / right to left',
          child: _view(
            _loaded(MapView.usStates),
            textDirection: TextDirection.rtl,
          ),
        ),
      ],
    ),
  );
}
