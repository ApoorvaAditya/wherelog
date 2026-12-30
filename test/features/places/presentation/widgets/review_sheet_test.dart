import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:wherelog/features/places/domain/failures/visit_failure.dart';
import 'package:wherelog/features/places/domain/repositories/i_location_source.dart';
import 'package:wherelog/features/places/domain/value_objects/visit_level.dart';
import 'package:wherelog/features/places/presentation/bloc/detection_bloc.dart';
import 'package:wherelog/features/places/presentation/widgets/review_sheet.dart';
import 'package:wherelog/theme/app_theme.dart';

import '../../../../helpers/detection.dart';
import '../../../../helpers/pump_app.dart';
import '../../data/models/detected_place_model_test.dart';

/// Chicago and France waiting, finding on.
final DetectionState sampleReview = DetectionState.ready(
  on: true,
  pending: [detectedChicago, detectedFrance],
  access: const Some(LocationAccess.whileOpen),
  failure: const None(),
  log: const None(),
);

void main() {
  late MockDetectionBloc bloc;

  setUpAll(() => registerFallbackValue(const DetectionEvent.turnedOff()));

  Future<void> pumpSheet(
    WidgetTester tester,
    DetectionState state, {
    ThemeData? theme,
  }) async {
    bloc = detectionBlocIn(state);
    await tester.pumpApp(
      Scaffold(body: withDetection(const ReviewSheet(), bloc: bloc)),
      theme: theme,
    );
  }

  testWidgets('shows a spinner while loading', (tester) async {
    await pumpSheet(tester, const DetectionState.loading());
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('says when the list cannot be read', (tester) async {
    await pumpSheet(tester, const DetectionState.error(VisitFailure.storage()));
    expect(find.text('Your places could not be loaded.'), findsOneWidget);
  });

  testWidgets('lists the newest first, with where and when', (tester) async {
    await pumpSheet(tester, sampleReview);
    expect(
      tester.getTopLeft(find.text('France')).dy,
      lessThan(tester.getTopLeft(find.text('Chicago')).dy),
    );
    expect(find.text('Cook, Illinois · Seen Dec 29'), findsOneWidget);
    expect(find.text('Seen Dec 29'), findsOneWidget);
    expect(find.textContaining('only while Wherelog is open'), findsOneWidget);
  });

  testWidgets('the switch turns finding on and off', (tester) async {
    await pumpSheet(tester, sampleReview);
    await tester.tap(find.byType(Switch));
    verify(() => bloc.add(const DetectionEvent.turnedOff())).called(1);

    await pumpSheet(tester, idleDetection);
    await tester.tap(find.byType(Switch));
    verify(
      () => bloc.add(
        const DetectionEvent.turnedOn((
          title: 'Wherelog is finding places',
          text: 'Turn this off under Places from your location.',
        )),
      ),
    ).called(1);
    expect(find.text('Nothing to review.'), findsOneWidget);
  });

  testWidgets('says why location is not on', (tester) async {
    for (final (access, words) in [
      (LocationAccess.denied, 'Location access is off'),
      (LocationAccess.deniedForever, 'Location access is off'),
      (LocationAccess.unavailable, "Location isn't available"),
    ]) {
      await pumpSheet(
        tester,
        DetectionState.ready(
          on: false,
          pending: const [],
          access: Some(access),
          failure: const Some(VisitFailure.storage()),
          log: const None(),
        ),
      );
      expect(find.textContaining(words), findsOneWidget);
      expect(find.text('That change could not be saved.'), findsOneWidget);
    }
    await pumpSheet(
      tester,
      const DetectionState.ready(
        on: true,
        pending: [],
        access: Some(LocationAccess.always),
        failure: None(),
        log: None(),
      ),
    );
    expect(find.textContaining('settings'), findsNothing);
  });

  testWidgets('a place is dismissed or confirmed at a level', (tester) async {
    await pumpSheet(tester, sampleReview);
    await tester.tap(find.byTooltip('Dismiss France'));
    verify(() => bloc.add(DetectionEvent.dismissed(detectedFrance))).called(1);

    await tester.tap(find.text('Chicago'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Stayed overnight'));
    await tester.pumpAndSettle();
    verify(
      () => bloc.add(
        DetectionEvent.confirmed(detectedChicago, VisitLevel.stayedOvernight),
      ),
    ).called(1);
    expect(find.text('Stayed overnight'), findsNothing);
  });

  group('accessibility guidelines', () {
    for (final MapEntry(key: name, value: theme) in {
      'light': AppTheme.light(),
      'dark': AppTheme.dark(),
    }.entries) {
      testWidgets('$name meets guidelines', (tester) async {
        final semantics = tester.ensureSemantics();
        await pumpSheet(tester, sampleReview, theme: theme);
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
        await expectLater(tester, meetsGuideline(textContrastGuideline));
        semantics.dispose();
      });
    }
  });
}
