import 'package:alchemist/alchemist.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wherelog/features/places/domain/services/place_log.dart';
import 'package:wherelog/features/places/domain/services/place_stats.dart';
import 'package:wherelog/features/places/domain/value_objects/place_ref.dart';
import 'package:wherelog/features/places/domain/value_objects/visit_level.dart';
import 'package:wherelog/features/places/presentation/bloc/stats_bloc.dart';
import 'package:wherelog/features/places/presentation/pages/stats_view.dart';
import 'package:wherelog/theme/app_theme.dart';

import '../../../../helpers/golden.dart';
import '../../../../helpers/places_fixtures.dart';

class _MockStatsBloc extends MockBloc<StatsEvent, StatsState>
    implements StatsBloc;

final StatsState _stats = StatsState.loaded(
  PlaceStats.of(
    PlaceLog.of([
      recordOf(chicago, VisitLevel.lived),
      recordOf(toronto, VisitLevel.visited, n: 2),
      recordOf(france, VisitLevel.stayedOvernight, n: 3),
      recordOf(PlaceRef.country(countryOf('IS')), VisitLevel.airportOnly, n: 4),
    ]),
  ),
);

Widget _view({ThemeData? theme}) {
  final bloc = _MockStatsBloc();
  whenListen(bloc, const Stream<StatsState>.empty(), initialState: _stats);
  return goldenScreen(
    BlocProvider<StatsBloc>.value(value: bloc, child: const StatsView()),
    theme: theme,
  );
}

Future<void> main() async {
  await goldenTest(
    'StatsView',
    fileName: 'stats_view',
    builder: () => GoldenTestGroup(
      columns: 2,
      children: [
        GoldenTestScenario(name: 'light', child: _view()),
        GoldenTestScenario(
          name: 'dark',
          child: _view(theme: AppTheme.dark()),
        ),
      ],
    ),
  );
}
