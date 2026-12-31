import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wherelog/features/places/domain/entities/place_map.dart';
import 'package:wherelog/features/places/domain/services/place_log.dart';
import 'package:wherelog/features/places/domain/value_objects/visit_level.dart';
import 'package:wherelog/theme/map_inks.dart';

/// The ink of a place at [level], or of an unmarked place.
Color inkOf(MapInks inks, Option<VisitLevel> level) => switch (level) {
  None() => inks.unmarked,
  Some(value: VisitLevel.lived) => inks.lived,
  Some(value: VisitLevel.stayedOvernight) => inks.stayedOvernight,
  Some(value: VisitLevel.visited) => inks.visited,
  Some(value: VisitLevel.passedThrough) => inks.passedThrough,
  Some(value: VisitLevel.airportOnly) => inks.airportOnly,
};

/// The ink of every shape of [map], in order.
List<Color> inksOf(PlaceMap map, PlaceLog log, MapInks inks) => [
  for (final shape in map.shapes) inkOf(inks, log.levelOf(shape.place)),
];
