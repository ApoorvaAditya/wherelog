import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wherelog/features/places/domain/entities/place_map.dart';
import 'package:wherelog/features/places/domain/value_objects/country_code.dart';
import 'package:wherelog/features/places/domain/value_objects/place_kind.dart';

part 'map_view.freezed.dart';

/// The maps the app can show.
///
/// `copyWith` is disabled: a map is one of the constants or `regions`.
@Freezed(copyWith: false)
sealed class MapView with _$MapView {
  const new _();

  /// Every country, on a globe. Use [world].
  const factory worldMap() = WorldView;

  /// The US states. Use [usStates].
  const factory usStatesMap() = UsStatesView;

  /// The US counties. Use [usCounties].
  const factory usCountiesMap() = UsCountiesView;

  /// Every city, as a list. Use [cities].
  const factory citiesList() = CitiesView;

  /// The first-level regions of [country], called [countryName], such as
  /// Canada's provinces. Never the US, whose states are `usStates`.
  const factory regions(CountryCode country, PlaceName countryName) =
      RegionsView;

  /// Every country, on a globe.
  static const MapView world = MapView.worldMap();

  /// The US states.
  static const MapView usStates = MapView.usStatesMap();

  /// The US counties.
  static const MapView usCounties = MapView.usCountiesMap();

  /// Every city the app knows, as a list: cities have no outlines.
  static const MapView cities = MapView.citiesList();

  /// The maps the screen offers side by side. A country's regions open from
  /// that country.
  static const List<MapView> values = [world, usStates, usCounties, cities];

  /// The kind of place each shape of this map is.
  PlaceKind get kind => switch (this) {
    WorldView() => PlaceKind.country,
    UsStatesView() => PlaceKind.usState,
    UsCountiesView() => PlaceKind.usCounty,
    RegionsView() => PlaceKind.region,
    CitiesView() => PlaceKind.city,
  };

  /// A short name for logs, such as `world` or `regions-CA`.
  String get name => switch (this) {
    WorldView() => 'world',
    UsStatesView() => 'usStates',
    UsCountiesView() => 'usCounties',
    RegionsView(:final country) => 'regions-${country.value}',
    CitiesView() => 'cities',
  };
}
