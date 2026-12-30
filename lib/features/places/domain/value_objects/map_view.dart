import 'package:wherelog/features/places/domain/value_objects/place_kind.dart';

/// The maps the app can show.
enum MapView {
  /// Every country, on a globe.
  world,

  /// The US states.
  usStates,

  /// The US counties.
  usCounties;

  /// The kind of place each shape of this map is.
  PlaceKind get kind => switch (this) {
    world => PlaceKind.country,
    usStates => PlaceKind.usState,
    usCounties => PlaceKind.usCounty,
  };
}
