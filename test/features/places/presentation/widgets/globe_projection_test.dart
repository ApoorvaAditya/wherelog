import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wherelog/features/places/domain/entities/place_map.dart';
import 'package:wherelog/features/places/domain/services/geometry.dart';
import 'package:wherelog/features/places/presentation/widgets/globe_projection.dart';

void main() {
  final facingZero = GlobeFacing.toward(0, 0);
  GlobeProjection projectionOf(GlobeFacing facing) => GlobeProjection(
    facing: facing,
    center: const Offset(100, 100),
    radius: 100,
  );

  group('GlobeFacing', () {
    test('wraps the longitude and stops the latitude at the poles', () {
      final facing = GlobeFacing.toward(190, 120);
      expect(facing.longitude, closeTo(-170, 1e-9));
      expect(facing.latitude, 90);
      expect(GlobeFacing.toward(0, -100).latitude, -90);
    });

    test('a finger moving right turns the globe east to west', () {
      final turned = facingZero.turned(const Offset(10, -5), 100);
      expect(turned.longitude, lessThan(0));
      expect(turned.latitude, lessThan(0));
    });

    test('starts over the Atlantic', () {
      expect(GlobeFacing.start, GlobeFacing.toward(-30, 25));
    });
  });

  group('GlobeProjection', () {
    final projection = projectionOf(facingZero);

    test('puts the point it faces in the middle, north up', () {
      expect(projection.project(0, 0), (const Offset(100, 100), true));
      final (north, nearNorth) = projection.project(0, 45);
      expect(nearNorth, isTrue);
      expect(north.dy, lessThan(100));
      final (east, _) = projection.project(45, 0);
      expect(east.dx, greaterThan(100));
    });

    test('moves far-side points onto the rim', () {
      final (point, near) = projection.project(135, 0);
      expect(near, isFalse);
      expect((point - const Offset(100, 100)).distance, closeTo(100, 1e-9));
      final (behind, nearBehind) = projection.project(180, 0);
      expect(nearBehind, isFalse);
      expect((behind - const Offset(100, 100)).distance, closeTo(100, 1e-6));
    });

    test('finds the longitude and latitude under a point', () {
      for (final (lon, lat) in [(0.0, 0.0), (30.0, 20.0), (60.0, 50.0)]) {
        final (point, _) = projectionOf(GlobeFacing.toward(20, 30))
            .project(lon, lat);
        final back = projectionOf(GlobeFacing.toward(20, 30))
            .unproject(point)
            .getOrElse(() => fail('on the globe'));
        expect(back.$1, closeTo(lon, 1e-6));
        expect(back.$2, closeTo(lat, 1e-6));
      }
      expect(
        projection.unproject(const Offset(100, 100)),
        const Some((0.0, 0.0)),
      );
      expect(projection.unproject(Offset.zero), const None());
    });

    test('draws what is in sight and nothing that is all behind', () {
      const near = <MapPolygon>[
        [
          [0, 0, 10, 0, 10, 10],
        ],
      ];
      const far = <MapPolygon>[
        [
          [170, 0, 175, 0, 175, 5],
        ],
      ];
      expect(projection.pathOf(near), isA<Some<Path>>());
      expect(projection.pathOf(far), const None());
    });
  });

  test('polygonsContain counts holes out', () {
    const square = <MapPolygon>[
      [
        [0, 0, 10, 0, 10, 10, 0, 10],
        [4, 4, 6, 4, 6, 6, 4, 6],
      ],
    ];
    expect(polygonsContain(square, 2, 2), isTrue);
    expect(polygonsContain(square, 5, 5), isFalse);
    expect(polygonsContain(square, 20, 5), isFalse);
  });
}
