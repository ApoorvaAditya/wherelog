import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:wherelog/features/places/domain/failures/visit_failure.dart';
import 'package:wherelog/features/places/domain/services/place_log.dart';
import 'package:wherelog/features/places/domain/services/place_stats.dart';
import 'package:wherelog/features/places/domain/value_objects/place_ref.dart';
import 'package:wherelog/features/places/domain/value_objects/visit_level.dart';
import 'package:wherelog/features/places/presentation/bloc/stats_bloc.dart';
import 'package:wherelog/features/places/presentation/pages/stats_view.dart';
import 'package:wherelog/theme/app_theme.dart';

import '../../../../helpers/places_fixtures.dart';
import '../../../../helpers/pump_app.dart';

class _MockStatsBloc extends MockBloc<StatsEvent, StatsState>
    implements StatsBloc;

/// Sample tallies: Chicago (rolling up to Illinois and the US), Toronto
/// (Ontario, Canada) and a layover in Iceland.
final StatsState sampleStats = StatsState.loaded(
  PlaceStats.of(
    PlaceLog.of([
      recordOf(chicago, VisitLevel.lived),
      recordOf(toronto, VisitLevel.visited, n: 2),
      recordOf(PlaceRef.country(countryOf('IS')), VisitLevel.airportOnly, n: 3),
    ]),
  ),
);

void main() {
  late _MockStatsBloc bloc;

  setUp(() => bloc = _MockStatsBloc());

  Future<void> pumpView(
    WidgetTester tester,
    StatsState state, {
    ThemeData? theme,
  }) async {
    whenListen(bloc, const Stream<StatsState>.empty(), initialState: state);
    await tester.pumpApp(
      BlocProvider<StatsBloc>.value(value: bloc, child: const StatsView()),
      theme: theme,
    );
  }

  testWidgets('shows a spinner while loading', (tester) async {
    await pumpView(tester, const StatsState.loading());
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('offers to try again when loading failed', (tester) async {
    await pumpView(tester, const StatsState.error(VisitFailure.storage()));
    await tester.tap(find.text('Try again'));
    verify(() => bloc.add(const StatsEvent.requested())).called(1);
  });

  testWidgets('shows each count out of its total, with its share', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await pumpView(tester, sampleStats);
    expect(find.text('Countries'), findsOneWidget);
    expect(find.text('of 195'), findsOneWidget);
    expect(find.text('1%'), findsOneWidget);
    expect(find.text('1 more passed through or airport only'), findsOneWidget);
    expect(find.text('of 50'), findsOneWidget);
    expect(find.text('of 3,143'), findsOneWidget);
    expect(find.text('Regions'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Cities'), 100);
    expect(find.text('marked'), findsNWidgets(2));
    expect(
      find.bySemanticsLabel('Countries: 2 visited of 195'),
      findsOneWidget,
    );
    semantics.dispose();
  });

  group('accessibility guidelines', () {
    for (final MapEntry(key: name, value: theme) in {
      'light': AppTheme.light(),
      'dark': AppTheme.dark(),
    }.entries) {
      testWidgets('$name meets guidelines', (tester) async {
        final semantics = tester.ensureSemantics();
        await pumpView(tester, sampleStats, theme: theme);
        await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
        await expectLater(tester, meetsGuideline(textContrastGuideline));
        semantics.dispose();
      });
    }
  });
}
