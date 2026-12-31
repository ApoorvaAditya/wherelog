import 'package:flutter_test/flutter_test.dart';
import 'package:wherelog/features/places/domain/entities/place_map.dart';
import 'package:wherelog/features/places/domain/services/geometry.dart';
import 'package:wherelog/features/places/domain/value_objects/geo_point.dart';

GeoPoint pointAt(double latitude, double longitude) =>
    GeoPoint.create(latitude, longitude).getOrElse((f) => fail('$f'));

void main() {
  test('a point is on Earth', () {
    expect(GeoPoint.create(41.88, -87.63).isRight(), isTrue);
    for (final (lat, lon) in [
      (90.5, 0.0),
      (0.0, -180.5),
      (double.nan, 0.0),
      (0.0, double.infinity),
    ]) {
      expect(GeoPoint.create(lat, lon).isLeft(), isTrue, reason: '$lat,$lon');
    }
  });

  test('measures along the surface', () {
    // Chicago to New York is about 1,150 km.
    final distance = pointAt(41.88, -87.63).distanceKmTo(pointAt(40.71, -74));
    expect(distance, closeTo(1145, 10));
    expect(pointAt(10, 10).distanceKmTo(pointAt(10, 10)), 0);
  });

  test('a ray counts the rings it crosses, so holes are left out', () {
    final square = <MapPolygon>[
      [
        [0, 0, 10, 0, 10, 10, 0, 10],
        [4, 4, 6, 4, 6, 6, 4, 6],
      ],
    ];
    expect(polygonsContain(square, 2, 2), isTrue);
    expect(polygonsContain(square, 5, 5), isFalse);
    expect(polygonsContain(square, 12, 5), isFalse);
  });
}
