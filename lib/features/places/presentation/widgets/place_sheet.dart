import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wherelog/design_system/adaptive_buttons.dart';
import 'package:wherelog/design_system/grouped_list.dart';
import 'package:wherelog/features/places/domain/value_objects/visit_level.dart';
import 'package:wherelog/features/places/presentation/l10n/place_labels.dart';
import 'package:wherelog/l10n/l10n.dart';
import 'package:wherelog/theme/theme_context.dart';

/// One place: its name, its level, and the levels to mark it at.
class PlaceSheet extends StatelessWidget {
  /// Creates the sheet.
  const new({
    required this.name,
    required this.nameLocale,
    required this.level,
    required this.markedByHand,
    required this.onMarked,
    required this.onCleared,
    this.onShowRegions = const None(),
    super.key,
  });

  /// The place's name.
  final String name;

  /// The language [name] is written in.
  final Locale nameLocale;

  /// The level the place shows, if any.
  final Option<VisitLevel> level;

  /// Whether [level] is the place's own mark rather than rolled up.
  final bool markedByHand;

  /// Called with the level chosen.
  final ValueChanged<VisitLevel> onMarked;

  /// Called when the mark is removed.
  final VoidCallback onCleared;

  /// Opens the map of the place's regions, for a country that has one.
  final Option<VoidCallback> onShowRegions;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final spacing = context.spacing;
    final status = switch ((level, markedByHand)) {
      (None(), _) => l10n.placeNotMarked,
      (Some(:final value), true) => value.label(l10n),
      (Some(:final value), false) => l10n.placeLevelFromInside(
        value.label(l10n),
      ),
    };
    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(vertical: spacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: spacing.md),
              child: Semantics(
                header: true,
                child: Text(
                  name,
                  locale: nameLocale,
                  style: context.textTheme.headlineSmall,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(
                spacing.md,
                spacing.xs,
                spacing.md,
                spacing.md,
              ),
              child: Text(status, style: context.textTheme.bodyMedium),
            ),
            if (onShowRegions case Some(value: final show))
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(
                  spacing.md,
                  0,
                  spacing.md,
                  spacing.md,
                ),
                child: AdaptiveButton(
                  label: l10n.placeShowRegions,
                  onPressed: show,
                ),
              ),
            GroupedSection(
              header: l10n.placeSheetHeader,
              children: [
                for (final choice in VisitLevel.values.reversed)
                  GroupedRow.choice(
                    title: Text(choice.label(l10n)),
                    subtitle: Text(choice.countsLabel(l10n)),
                    isChosen: markedByHand && level == Some(choice),
                    onTap: () => onMarked(choice),
                  ),
              ],
            ),
            if (markedByHand)
              Padding(
                padding: EdgeInsets.all(spacing.md),
                child: AdaptiveButton(
                  label: l10n.placeClearMark,
                  emphasis: ButtonEmphasis.destructive,
                  onPressed: onCleared,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
