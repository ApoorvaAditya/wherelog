import 'package:app_core/app_core.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wherelog/features/places/domain/entities/place_map.dart';
import 'package:wherelog/features/places/domain/services/place_log.dart';
import 'package:wherelog/features/places/domain/value_objects/place_ref.dart';
import 'package:wherelog/features/places/presentation/l10n/place_labels.dart';
import 'package:wherelog/features/places/presentation/l10n/us_state_postal.dart';
import 'package:wherelog/l10n/l10n.dart';
import 'package:wherelog/theme/theme_context.dart';

/// A shape's name as the list and the sheet show it: a county gets its
/// state's abbreviation, since many share a name.
(String, Locale) displayNameOf(MapShape shape, Locale locale) {
  final (name, nameLocale) = shape.name.inLocale(locale);
  return switch (shape.place) {
    UsCountyPlace(:final fips) => (
      usStatePostal(fips.state).match(() => name, (postal) => '$name, $postal'),
      nameLocale,
    ),
    _ => (name, nameLocale),
  };
}

/// The places of a map as a searchable list, the way to mark places without
/// the map (and with a screen reader).
class PlaceList extends HookWidget {
  /// Creates the list.
  const new({
    required this.map,
    required this.log,
    required this.onSelected,
    super.key,
  });

  /// The places.
  final PlaceMap map;

  /// Their levels.
  final PlaceLog log;

  /// Called with the place tapped.
  final ValueChanged<MapShape> onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final spacing = context.spacing;
    final locale = Localizations.localeOf(context);
    final search = useTextEditingController();
    final query = useValueListenable(search).text;
    final sorted = useMemoized(
      () =>
          [
            for (final shape in map.shapes)
              (shape, displayNameOf(shape, locale)),
          ]..sort(
            (a, b) => SearchText.of(a.$2.$1).compareTo(SearchText.of(b.$2.$1)),
          ),
      [map, locale],
    );
    final wanted = SearchText.of(query);
    final shown = [
      for (final entry in sorted)
        if (wanted.finds(SearchText.of(entry.$2.$1))) entry,
    ];
    final field = Padding(
      padding: EdgeInsets.all(spacing.md),
      child: TextField(
        controller: search,
        decoration: InputDecoration(labelText: l10n.placesSearchLabel),
      ),
    );
    // The field scrolls with the list, so a short screen with large text
    // still fits.
    return Material(
      type: MaterialType.transparency,
      child: ListView.builder(
        itemCount: 1 + (shown.isEmpty ? 1 : shown.length),
        itemBuilder: (context, index) {
          if (index == 0) return field;
          if (shown.isEmpty) {
            return Padding(
              padding: EdgeInsets.all(spacing.md),
              child: Text(l10n.placesNoMatches, textAlign: TextAlign.center),
            );
          }
          final (shape, (name, nameLocale)) = shown[index - 1];
          final level = log.levelOf(shape.place);
          return ListTile(
            title: Text(name, locale: nameLocale),
            subtitle: Text(
              [
                if (shape.where case Some(:final value))
                  value.inLocale(locale).$1,
                level.match(
                  () => l10n.placeNotMarked,
                  (level) => level.label(l10n),
                ),
              ].join(' · '),
            ),
            onTap: () => onSelected(shape),
          );
        },
      ),
    );
  }
}
