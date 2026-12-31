import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:wherelog/features/places/domain/entities/place_map.dart';
import 'package:wherelog/features/places/domain/value_objects/map_view.dart';
import 'package:wherelog/features/places/domain/value_objects/place_ref.dart';

/// Lays a map's longitudes and latitudes out flat, north up, in map points.
///
/// The world is plate carrée (a degree is a point). The US is Albers USA,
/// like d3's `geoAlbersUsa`, with Alaska and Hawaii moved into insets on a
/// 975 x 610 frame. A country's regions are plate carrée squeezed by the
/// cosine of the country's middle latitude, so it keeps its shape.
final class FlatProjection {
  const new _(this._project);

  /// The projection for [map].
  factory of(PlaceMap map) => switch (map.view) {
    WorldView() => const FlatProjection._(_plateCarree),
    UsStatesView() || UsCountiesView() => const FlatProjection._(_albersUsa),
    RegionsView() || CitiesView() => _squeezed(map),
  };

  final Offset Function(PlaceRef place, double longitude, double latitude)
  _project;

  /// Where [longitude], [latitude] of [place] lands.
  Offset project(PlaceRef place, double longitude, double latitude) =>
      _project(place, longitude, latitude);

  /// [shape] as one path, holes cut out.
  Path pathOf(MapShape shape) {
    final path = Path()..fillType = PathFillType.evenOdd;
    for (final polygon in shape.polygons) {
      for (final ring in polygon) {
        for (var i = 0; i + 1 < ring.length; i += 2) {
          final point = _project(shape.place, ring[i], ring[i + 1]);
          if (i == 0) {
            path.moveTo(point.dx, point.dy);
          } else {
            path.lineTo(point.dx, point.dy);
          }
        }
        path.close();
      }
    }
    return path;
  }

  static Offset _plateCarree(PlaceRef _, double longitude, double latitude) =>
      Offset(longitude, -latitude);

  // ignore: prefer_constructors_over_static_methods (private helper of `of`)
  static FlatProjection _squeezed(PlaceMap map) {
    var south = 90.0;
    var north = -90.0;
    for (final shape in map.shapes) {
      for (final polygon in shape.polygons) {
        for (var i = 1; i < polygon.first.length; i += 2) {
          south = math.min(south, polygon.first[i]);
          north = math.max(north, polygon.first[i]);
        }
      }
    }
    final squeeze = south > north
        ? 1.0
        : math.cos((south + north) / 2 * math.pi / 180);
    return FlatProjection._(
      (_, longitude, latitude) => Offset(longitude * squeeze, -latitude),
    );
  }

  static Offset _albersUsa(PlaceRef place, double longitude, double latitude) {
    final state = switch (place) {
      UsStatePlace(:final fips) => fips.value,
      UsCountyPlace(:final fips) => fips.state.value,
      CountryPlace() || RegionPlace() || CityPlace() => '',
    };
    final conic = switch (state) {
      '02' => _Conic.alaska,
      '15' => _Conic.hawaii,
      _ => _Conic.lower48,
    };
    return conic.project(longitude, latitude);
  }
}

/// A conic equal-area projection, placed on the Albers USA frame.
final class _Conic {
  const new _({
    required this.rotate,
    required this.scale,
    required this._n,
    required this._c,
    required this._dx,
    required this._dy,
  });

  factory place({
    required double rotate,
    required (double, double) center,
    required (double, double) parallels,
    required double scale,
    required (double, double) translate,
  }) {
    final sin0 = math.sin(_rad(parallels.$1));
    final sin1 = math.sin(_rad(parallels.$2));
    final n = (sin0 + sin1) / 2;
    final unplaced = _Conic._(
      rotate: rotate,
      scale: scale,
      n: n,
      c: 1 + sin0 * sin1,
      dx: 0,
      dy: 0,
    );
    final (cx, cy) = unplaced._raw(_rad(center.$1), _rad(center.$2));
    return _Conic._(
      rotate: rotate,
      scale: scale,
      n: n,
      c: 1 + sin0 * sin1,
      dx: translate.$1 - cx * scale,
      dy: translate.$2 + cy * scale,
    );
  }

  static const double _k = 1070;
  static const (double, double) _t = (480 + 7.5, 250 + 55);

  static final _Conic lower48 = _Conic.place(
    rotate: 96,
    center: (-0.6, 38.7),
    parallels: (29.5, 45.5),
    scale: _k,
    translate: _t,
  );

  static final _Conic alaska = _Conic.place(
    rotate: 154,
    center: (-2, 58.5),
    parallels: (55, 65),
    scale: 0.35 * _k,
    translate: (_t.$1 - 0.307 * _k, _t.$2 + 0.201 * _k),
  );

  static final _Conic hawaii = _Conic.place(
    rotate: 157,
    center: (-3, 19.9),
    parallels: (8, 18),
    scale: _k,
    translate: (_t.$1 - 0.205 * _k, _t.$2 + 0.212 * _k),
  );

  final double rotate;
  final double scale;
  final double _n;
  final double _c;
  final double _dx;
  final double _dy;

  static double _rad(double degrees) => degrees * math.pi / 180;

  (double, double) _raw(double lambda, double phi) {
    final r = math.sqrt(math.max(_c - 2 * _n * math.sin(phi), 0)) / _n;
    final l = lambda * _n;
    return (r * math.sin(l), math.sqrt(_c) / _n - r * math.cos(l));
  }

  Offset project(double longitude, double latitude) {
    final lambda = _rad((longitude + rotate + 180) % 360 - 180);
    final (x, y) = _raw(lambda, _rad(latitude));
    return Offset(x * scale + _dx, _dy - y * scale);
  }
}
