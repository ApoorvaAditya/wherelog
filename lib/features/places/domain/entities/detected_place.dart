import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wherelog/features/places/domain/entities/place_map.dart';
import 'package:wherelog/features/places/domain/value_objects/place_ref.dart';

part 'detected_place.freezed.dart';

/// The place a spot falls in, as finely as the bundled maps tell: a city
/// when one is near, else the country.
@freezed
abstract class LocatedPlace with _$LocatedPlace {
  /// [place] called [name], in [where] (a city's state or country).
  const factory({
    required PlaceRef place,
    required PlaceName name,
    required Option<PlaceName> where,
  }) = _LocatedPlace;
}

/// A place the phone's location was seen in, waiting to be confirmed with
/// a level or dismissed.
@freezed
abstract class DetectedPlace with _$DetectedPlace {
  /// [located], first seen at [seenAt].
  const factory(LocatedPlace located, DateTime seenAt) = _DetectedPlace;
}

/// Whether places are found from the phone's location, and the ones
/// waiting for review.
@freezed
abstract class Detection with _$Detection {
  /// Finding is [on]; [pending] wait for review, oldest first.
  const factory({required bool on, required List<DetectedPlace> pending}) =
      _Detection;
}
