import 'package:alchemist/alchemist.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wherelog/features/places/presentation/widgets/review_sheet.dart';
import 'package:wherelog/theme/app_theme.dart';

import '../../../../helpers/detection.dart';
import '../../../../helpers/golden.dart';
import 'review_sheet_test.dart' show sampleReview;

Widget _sheet({ThemeData? theme}) => goldenScreen(
  Scaffold(
    body: withDetection(
      const ReviewSheet(),
      bloc: detectionBlocIn(sampleReview),
    ),
  ),
  theme: theme,
);

Future<void> main() async {
  await goldenTest(
    'ReviewSheet',
    fileName: 'review_sheet',
    builder: () => GoldenTestGroup(
      columns: 2,
      children: [
        GoldenTestScenario(name: 'light', child: _sheet()),
        GoldenTestScenario(
          name: 'dark',
          child: _sheet(theme: AppTheme.dark()),
        ),
      ],
    ),
  );
}
