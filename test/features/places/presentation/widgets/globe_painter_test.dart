import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wherelog/features/places/domain/entities/place_map.dart';
import 'package:wherelog/features/places/domain/value_objects/map_view.dart';
import 'package:wherelog/features/places/presentation/widgets/globe_place_map.dart';
import 'package:wherelog/features/places/presentation/widgets/globe_projection.dart';

void main() {
  const map = PlaceMap(view: MapView.world, shapes: [], backdrop: []);
  const blue = Color(0xFF0000FF);
  const red = Color(0xFFFF0000);

  GlobePainter painterWith({
    double radius = 100,
    Color sea = blue,
    Color land = blue,
    Color border = blue,
    double borderWidth = 1,
  }) => GlobePainter(
    projection: GlobeProjection(
      facing: GlobeFacing.start,
      center: Offset.zero,
      radius: radius,
    ),
    map: map,
    fills: const [],
    sea: sea,
    land: land,
    border: border,
    borderWidth: borderWidth,
  );

  test('repaints only when something it draws changes', () {
    final painter = painterWith();
    expect(painter.shouldRepaint(painterWith()), isFalse);
    for (final changed in [
      painterWith(radius: 50),
      painterWith(sea: red),
      painterWith(land: red),
      painterWith(border: red),
      painterWith(borderWidth: 2),
    ]) {
      expect(painter.shouldRepaint(changed), isTrue);
    }
  });
}
