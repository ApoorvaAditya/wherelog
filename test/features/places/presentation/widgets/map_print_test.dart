import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wherelog/features/places/domain/entities/place_map.dart';
import 'package:wherelog/features/places/domain/value_objects/map_view.dart';
import 'package:wherelog/features/places/presentation/widgets/map_print.dart';

import '../../../../helpers/places_fixtures.dart';

MapShape _square(double x, double y) => MapShape(
  place: france,
  name: const PlaceName(en: 'Square', es: 'Cuadrado'),
  polygons: [
    [
      [x, y, x + 10, y, x + 10, y + 10, x, y + 10],
    ],
  ],
);

void main() {
  const red = Color(0xFFFF0000);
  const blue = Color(0xFF0000FF);

  test('the world is flipped north up, without Antarctica', () {
    final shapes = printShapesOf(
      PlaceMap(
        view: MapView.world,
        shapes: [_square(0, 40), _square(0, -80)],
        backdrop: const [],
      ),
      [red, blue],
    );
    expect(shapes, hasLength(1));
    final (path, ink) = shapes.single;
    expect(path.getBounds(), const Rect.fromLTRB(0, -50, 10, -40));
    expect(ink, red);
  });

  test('other maps are drawn as they are', () {
    for (final view in [
      MapView.usStates,
      MapView.usCounties,
      MapView.regions(
        countryOf('CA'),
        const PlaceName(en: 'Canada', es: 'Canadá'),
      ),
      MapView.cities,
    ]) {
      final shapes = printShapesOf(
        PlaceMap(
          view: view,
          shapes: [_square(0, 40), _square(0, -80)],
          backdrop: const [],
        ),
        [red, blue],
      );
      expect([for (final (_, ink) in shapes) ink], [red, blue]);
      expect(shapes.last.$1.getBounds(), const Rect.fromLTRB(0, -80, 10, -70));
    }
  });
}
