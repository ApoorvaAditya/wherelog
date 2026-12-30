import 'dart:math' as math;

import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'geo_point.freezed.dart';

/// A spot on Earth, in degrees.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class GeoPoint with _$GeoPoint {
  const new _();

  const factory _internal(double latitude, double longitude) = _GeoPoint;

  /// Mean radius of the Earth, in kilometres.
  static const double earthRadiusKm = 6371;

  /// A point at [latitude] (-90 to 90) and [longitude] (-180 to 180).
  static Either<ValueFailure<String>, GeoPoint> create(
    double latitude,
    double longitude,
  ) =>
      latitude.isFinite &&
          longitude.isFinite &&
          latitude.abs() <= 90 &&
          longitude.abs() <= 180
      ? right(GeoPoint._internal(latitude, longitude))
      : left(ValueFailure.invalidFormat(failedValue: '$latitude,$longitude'));

  /// The distance to [other] along the Earth's surface, in kilometres.
  double distanceKmTo(GeoPoint other) {
    double radians(double degrees) => degrees * math.pi / 180;
    final dLat = radians(other.latitude - latitude);
    final dLon = radians(other.longitude - longitude);
    final a =
        math.pow(math.sin(dLat / 2), 2) +
        math.cos(radians(latitude)) *
            math.cos(radians(other.latitude)) *
            math.pow(math.sin(dLon / 2), 2);
    return 2 * earthRadiusKm * math.asin(math.min(1, math.sqrt(a)));
  }
}
