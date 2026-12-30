import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wherelog/features/places/domain/value_objects/visit_level.dart';
import 'package:wherelog/features/places/presentation/widgets/map_ink.dart';
import 'package:wherelog/theme/app_theme.dart';
import 'package:wherelog/theme/map_inks.dart';
import 'package:wherelog/theme/theme_context.dart';

void main() {
  const inks = MapInks.riso;

  test('every theme prints maps in the same inks', () {
    for (final theme in [
      AppTheme.light(),
      AppTheme.dark(),
      AppTheme.highContrastLight(),
      AppTheme.highContrastDark(),
    ]) {
      expect(theme.extension<MapInks>(), inks);
    }
  });

  test('copyWith keeps what it is not given', () {
    expect(inks.copyWith(), isA<MapInks>());
    final changed = inks.copyWith(
      paper: inks.lived,
      unmarked: inks.lived,
      border: inks.lived,
      stayedOvernight: inks.lived,
      visited: inks.lived,
      passedThrough: inks.lived,
      airportOnly: inks.lived,
      night: inks.lived,
      lived: inks.paper,
      borderWidth: 2,
    );
    expect(changed.paper, inks.lived);
    expect(changed.lived, inks.paper);
    expect(changed.borderWidth, 2);
    expect(inks.copyWith().paper, inks.paper);
  });

  test('lerp goes from one set to the other', () {
    final other = inks.copyWith(paper: inks.lived, borderWidth: 2);
    expect(inks.lerp(null, 0.5), inks);
    expect(inks.lerp(other, 1).paper, inks.lived);
    expect(inks.lerp(other, 0.5).borderWidth, closeTo(1.3, 1e-9));
  });

  test('each level has its own ink, and pink ones count', () {
    final byLevel = {
      for (final level in VisitLevel.values) level: inkOf(inks, Some(level)),
    };
    expect(byLevel.values.toSet(), hasLength(VisitLevel.values.length));
    expect(inkOf(inks, const None()), inks.unmarked);
  });

  testWidgets('context.mapInks falls back to the design inks', (tester) async {
    late MapInks read;
    await tester.pumpWidget(
      Theme(
        data: ThemeData(),
        child: Builder(
          builder: (context) {
            read = context.mapInks;
            return const SizedBox();
          },
        ),
      ),
    );
    expect(read, inks);
  });
}
