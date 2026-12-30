import 'package:material_ui/material_ui.dart';
import 'package:wherelog/features/places/domain/entities/place_map.dart';
import 'package:wherelog/features/places/domain/services/place_milestones.dart';
import 'package:wherelog/features/places/domain/value_objects/map_view.dart';
import 'package:wherelog/features/places/domain/value_objects/place_kind.dart';
import 'package:wherelog/features/places/domain/value_objects/visit_level.dart';
import 'package:wherelog/l10n/l10n.dart';

/// The words for a visit level.
extension VisitLevelLabel on VisitLevel {
  /// What the level is called.
  String label(AppLocalizations l10n) => switch (this) {
    VisitLevel.lived => l10n.visitLevelLived,
    VisitLevel.stayedOvernight => l10n.visitLevelStayedOvernight,
    VisitLevel.visited => l10n.visitLevelVisited,
    VisitLevel.passedThrough => l10n.visitLevelPassedThrough,
    VisitLevel.airportOnly => l10n.visitLevelAirportOnly,
  };

  /// Whether the level counts, in words.
  String countsLabel(AppLocalizations l10n) =>
      countsAsVisited ? l10n.visitLevelCounts : l10n.visitLevelDoesNotCount;
}

/// The words for a map.
extension MapViewLabel on MapView {
  /// What the map is called, in the language of [l10n].
  String label(AppLocalizations l10n) => switch (this) {
    WorldView() => l10n.mapViewWorld,
    UsStatesView() => l10n.mapViewUsStates,
    UsCountiesView() => l10n.mapViewUsCounties,
    CitiesView() => l10n.mapViewCities,
    RegionsView(:final countryName) => l10n.mapViewRegionsOf(
      countryName.inLocale(Locale(l10n.localeName)).$1,
    ),
  };
}

/// The words for a kind of place, as a stats row.
extension PlaceKindLabel on PlaceKind {
  /// What places of this kind are called, in the plural.
  String pluralLabel(AppLocalizations l10n) => switch (this) {
    PlaceKind.country => l10n.placeKindCountries,
    PlaceKind.usState => l10n.placeKindUsStates,
    PlaceKind.usCounty => l10n.placeKindUsCounties,
    PlaceKind.region => l10n.placeKindRegions,
    PlaceKind.city => l10n.placeKindCities,
  };
}

/// The words for a milestone.
extension MilestoneGoalLabel on MilestoneGoal {
  /// What the milestone is called.
  String label(AppLocalizations l10n) => switch (this) {
    CountriesGoal(:final count) => l10n.milestoneCountries(count),
    ContinentsGoal(count: 6) => l10n.milestoneEveryContinent,
    ContinentsGoal(:final count) => l10n.milestoneContinents(count),
    UsStatesGoal(count: 25) => l10n.milestoneHalfTheStates,
    UsStatesGoal(count: 50) => l10n.milestoneAllStates,
    UsStatesGoal(:final count) => l10n.milestoneUsStates(count),
    StateGroupGoal(group: StateGroup.greatLakes) => l10n.milestoneGreatLakes,
    StateGroupGoal(group: StateGroup.westCoast) => l10n.milestoneWestCoast,
    StateGroupGoal(group: StateGroup.fourCorners) => l10n.milestoneFourCorners,
    UsCountiesGoal(:final count) => l10n.milestoneUsCounties(count),
    EveryCountyOfAStateGoal() => l10n.milestoneEveryCountyOfAState,
  };
}

/// A place's name in the app's language.
extension PlaceNameIn on PlaceName {
  /// The name in the language of [locale], and the locale it is written in
  /// (so screen readers say it right).
  (String, Locale) inLocale(Locale locale) => switch (locale.languageCode) {
    'es' => (es, const Locale('es')),
    _ => (en, const Locale('en')),
  };
}
