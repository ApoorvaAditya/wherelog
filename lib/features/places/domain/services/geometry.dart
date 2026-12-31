import 'package:wherelog/features/places/domain/entities/place_map.dart';

/// Whether [x], [y] (on a world map: longitude, latitude) lies inside
/// [polygons] (holes excluded), by counting the rings a ray to the east
/// crosses.
bool polygonsContain(List<MapPolygon> polygons, double x, double y) {
  var inside = false;
  for (final polygon in polygons) {
    for (final ring in polygon) {
      final n = ring.length ~/ 2;
      for (var i = 0, j = n - 1; i < n; j = i++) {
        final xi = ring[2 * i];
        final yi = ring[2 * i + 1];
        final xj = ring[2 * j];
        final yj = ring[2 * j + 1];
        if ((yi > y) != (yj > y) && x < (xj - xi) * (y - yi) / (yj - yi) + xi) {
          inside = !inside;
        }
      }
    }
  }
  return inside;
}
