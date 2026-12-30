import 'dart:math' as math;

import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wherelog/features/places/domain/entities/place_map.dart';

part 'globe_projection.freezed.dart';

/// Which way the globe faces: the longitude and latitude at its centre.
///
/// `copyWith` is disabled: [turned] keeps the latitude within the poles.
@Freezed(copyWith: false)
abstract class GlobeFacing with _$GlobeFacing {
  const new _();

  const factory _internal({
    required double longitude,
    required double latitude,
  }) = _GlobeFacing;

  /// Facing [longitude], [latitude] (degrees): the longitude wraps around,
  /// the latitude stops at the poles.
  // ignore: prefer_constructors_over_static_methods (a public constructor with arguments would look like it takes any latitude)
  static GlobeFacing toward(double longitude, double latitude) =>
      GlobeFacing._internal(
        longitude: (longitude + 180) % 360 - 180,
        latitude: latitude.clamp(-90, 90).toDouble(),
      );

  /// Where the globe faces at first: the Atlantic, with the Americas, Europe
  /// and Africa in sight.
  static final GlobeFacing start = toward(-30, 25);

  /// The facing after a finger moved by [delta] on a globe of [radius].
  GlobeFacing turned(Offset delta, double radius) => toward(
    longitude - delta.dx / radius * 180 / math.pi,
    latitude + delta.dy / radius * 180 / math.pi,
  );
}

/// The orthographic projection of a globe of [radius] around [center],
/// facing [facing]: the earth as seen from far away.
final class GlobeProjection {
  /// Creates the projection.
  new({required this.facing, required this.center, required this.radius})
    : _sinLat0 = math.sin(_rad(facing.latitude)),
      _cosLat0 = math.cos(_rad(facing.latitude));

  /// Which way the globe faces.
  final GlobeFacing facing;

  /// The centre of the globe on screen.
  final Offset center;

  /// The radius of the globe on screen.
  final double radius;

  final double _sinLat0;
  final double _cosLat0;

  static double _rad(double degrees) => degrees * math.pi / 180;

  /// Where [longitude], [latitude] lands, and whether it is on the near side.
  /// A point on the far side lands on the rim, so a shape that is partly
  /// hidden is drawn up to the edge.
  (Offset, bool) project(double longitude, double latitude) {
    final lat = _rad(latitude);
    final dLon = _rad(longitude - facing.longitude);
    final cosLat = math.cos(lat);
    final x = cosLat * math.sin(dLon);
    final y = _cosLat0 * math.sin(lat) - _sinLat0 * cosLat * math.cos(dLon);
    final cosC = _sinLat0 * math.sin(lat) + _cosLat0 * cosLat * math.cos(dLon);
    if (cosC >= 0) {
      return (center + Offset(x, -y) * radius, true);
    }
    final length = math.sqrt(x * x + y * y);
    final rim = length == 0 ? Offset.zero : Offset(x, -y) / length;
    return (center + rim * radius, false);
  }

  /// The longitude and latitude under [point], or `None` off the globe.
  Option<(double, double)> unproject(Offset point) {
    final x = (point.dx - center.dx) / radius;
    final y = -(point.dy - center.dy) / radius;
    final rho = math.sqrt(x * x + y * y);
    if (rho > 1) return const None();
    if (rho == 0) return Some((facing.longitude, facing.latitude));
    final c = math.asin(rho);
    final sinC = math.sin(c);
    final cosC = math.cos(c);
    final lat = math.asin(cosC * _sinLat0 + y * sinC * _cosLat0 / rho);
    final lon = math.atan2(
      x * sinC,
      rho * cosC * _cosLat0 - y * sinC * _sinLat0,
    );
    return Some((
      (facing.longitude + lon * 180 / math.pi + 180) % 360 - 180,
      lat * 180 / math.pi,
    ));
  }

  /// [polygons] as one path on screen, or `None` when all of it is on the
  /// far side.
  Option<Path> pathOf(List<MapPolygon> polygons) {
    final path = Path()..fillType = PathFillType.evenOdd;
    var seen = false;
    for (final polygon in polygons) {
      for (final ring in polygon) {
        for (var i = 0; i + 1 < ring.length; i += 2) {
          final (point, near) = project(ring[i], ring[i + 1]);
          seen = seen || near;
          if (i == 0) {
            path.moveTo(point.dx, point.dy);
          } else {
            path.lineTo(point.dx, point.dy);
          }
        }
        path.close();
      }
    }
    return seen ? Some(path) : const None();
  }
}

/// Whether [longitude], [latitude] lies inside [polygons] (holes excluded),
/// by counting the rings a ray to the east crosses.
bool polygonsContain(
  List<MapPolygon> polygons,
  double longitude,
  double latitude,
) {
  var inside = false;
  for (final polygon in polygons) {
    for (final ring in polygon) {
      final n = ring.length ~/ 2;
      for (var i = 0, j = n - 1; i < n; j = i++) {
        final xi = ring[2 * i];
        final yi = ring[2 * i + 1];
        final xj = ring[2 * j];
        final yj = ring[2 * j + 1];
        if ((yi > latitude) != (yj > latitude) &&
            longitude < (xj - xi) * (latitude - yi) / (yj - yi) + xi) {
          inside = !inside;
        }
      }
    }
  }
  return inside;
}
