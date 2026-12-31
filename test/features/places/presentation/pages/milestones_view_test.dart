import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:wherelog/features/places/domain/failures/visit_failure.dart';
import 'package:wherelog/features/places/domain/services/place_log.dart';
import 'package:wherelog/features/places/domain/services/place_milestones.dart';
import 'package:wherelog/features/places/domain/value_objects/place_ref.dart';
import 'package:wherelog/features/places/domain/value_objects/visit_level.dart';
import 'package:wherelog/features/places/presentation/bloc/milestones_bloc.dart';
import 'package:wherelog/features/places/presentation/pages/milestones_view.dart';
import 'package:wherelog/theme/app_theme.dart';

import '../../../../helpers/places_fixtures.dart';
import '../../../../helpers/pump_app.dart';

class _MockMilestonesBloc extends MockBloc<MilestonesEvent, MilestonesState>
    implements MilestonesBloc;

/// The West Coast and 3 continents, earned, and 3 of the 10 countries.
final MilestonesState sampleMilestones = MilestonesState.loaded(
  PlaceMilestones.of(
    PlaceLog.of([
      for (final (index, fips) in ['06', '41', '53'].indexed)
        recordOf(PlaceRef.usState(stateOf(fips)), VisitLevel.lived, n: index),
      recordOf(france, VisitLevel.visited, n: 10),
      recordOf(PlaceRef.country(countryOf('JP')), VisitLevel.visited, n: 11),
    ]),
  ),
);

void main() {
  late _MockMilestonesBloc bloc;

  setUp(() => bloc = _MockMilestonesBloc());

  Future<void> pumpView(
    WidgetTester tester,
    MilestonesState state, {
    ThemeData? theme,
  }) async {
    whenListen(
      bloc,
      const Stream<MilestonesState>.empty(),
      initialState: state,
    );
    await tester.pumpApp(
      BlocProvider<MilestonesBloc>.value(
        value: bloc,
        child: const MilestonesView(),
      ),
      theme: theme,
    );
  }

  testWidgets('shows a spinner while loading', (tester) async {
    await pumpView(tester, const MilestonesState.loading());
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('offers to try again when loading failed', (tester) async {
    await pumpView(tester, const MilestonesState.error(VisitFailure.storage()));
    await tester.tap(find.text('Try again'));
    verify(() => bloc.add(const MilestonesEvent.requested())).called(1);
  });

  testWidgets('shows earned stickers and the next one up', (tester) async {
    final semantics = tester.ensureSemantics();
    await pumpView(tester, sampleMilestones);
    // West Coast, and 3 continents (France, Japan and the US).
    expect(find.text('2 earned'), findsOneWidget);
    // The closest: 3 of the 6 continents.
    expect(find.text('Next up: Every continent, 3 of 6'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('West Coast'), 200);
    expect(find.bySemanticsLabel('West Coast: Earned'), findsOneWidget);
    expect(find.bySemanticsLabel('Great Lakes states: 0 of 8'), findsOneWidget);
    semantics.dispose();
  });

  testWidgets('says so when every milestone is earned', (tester) async {
    await pumpView(tester, const MilestonesState.loaded([]));
    expect(find.text('Every milestone is earned.'), findsOneWidget);
  });

  group('accessibility guidelines', () {
    for (final MapEntry(key: name, value: theme) in {
      'light': AppTheme.light(),
      'dark': AppTheme.dark(),
    }.entries) {
      testWidgets('$name meets guidelines', (tester) async {
        final semantics = tester.ensureSemantics();
        await pumpView(tester, sampleMilestones, theme: theme);
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
        await expectLater(tester, meetsGuideline(textContrastGuideline));
        semantics.dispose();
      });
    }
  });
}
