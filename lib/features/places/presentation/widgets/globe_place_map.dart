import 'dart:math' as math;

import 'package:flutter/foundation.dart' show listEquals;
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wherelog/features/places/domain/entities/place_map.dart';
import 'package:wherelog/features/places/domain/services/geometry.dart';
import 'package:wherelog/features/places/presentation/widgets/globe_projection.dart';

/// The world on a globe: drag to turn it, tap a country.
class GlobePlaceMap extends HookWidget {
  /// Creates the globe.
  const new({
    required this.map,
    required this.fills,
    required this.paper,
    required this.sea,
    required this.land,
    required this.border,
    required this.borderWidth,
    required this.onSelected,
    super.key,
  });

  /// The countries, and the land no country covers.
  final PlaceMap map;

  /// The ink of each shape of [map], in order.
  final List<Color> fills;

  /// Around the globe.
  final Color paper;

  /// The sea.
  final Color sea;

  /// Land that is not a markable place.
  final Color land;

  /// The lines between places.
  final Color border;

  /// How wide those lines are.
  final double borderWidth;

  /// Called with the shape under a tap.
  final ValueChanged<MapShape> onSelected;

  @override
  Widget build(BuildContext context) {
    final facing = useState(GlobeFacing.start);
    return ColoredBox(
      color: paper,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final size = constraints.biggest;
          final projection = GlobeProjection(
            facing: facing.value,
            center: size.center(Offset.zero),
            radius: math.min(size.width, size.height) / 2 * 0.94,
          );
          return GestureDetector(
            onPanUpdate: (details) => facing.value = facing.value.turned(
              details.delta,
              projection.radius,
            ),
            onTapUp: (details) {
              if (projection.unproject(details.localPosition) case Some(
                value: (final longitude, final latitude),
              )) {
                if (shapeAt(map.shapes, longitude, latitude) case Some(
                  value: final shape,
                )) {
                  onSelected(shape);
                }
              }
            },
            child: CustomPaint(
              size: size,
              painter: GlobePainter(
                projection: projection,
                map: map,
                fills: fills,
                sea: sea,
                land: land,
                border: border,
                borderWidth: borderWidth,
              ),
            ),
          );
        },
      ),
    );
  }
}

/// Paints the globe: the sea, the backdrop land, then each country.
class GlobePainter extends CustomPainter {
  /// Creates the painter.
  const new({
    required this.projection,
    required this.map,
    required this.fills,
    required this.sea,
    required this.land,
    required this.border,
    required this.borderWidth,
  });

  /// Where everything lands on screen.
  final GlobeProjection projection;

  /// The shapes.
  final PlaceMap map;

  /// The ink of each shape of [map].
  final List<Color> fills;

  /// The sea.
  final Color sea;

  /// Land that is not a markable place.
  final Color land;

  /// The lines between places.
  final Color border;

  /// How wide those lines are.
  final double borderWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final globe = Rect.fromCircle(
      center: projection.center,
      radius: projection.radius,
    );
    canvas
      ..drawOval(globe, Paint()..color = sea)
      ..save()
      ..clipPath(Path()..addOval(globe));
    final fill = Paint()..style = PaintingStyle.fill;
    final line = Paint()
      ..style = PaintingStyle.stroke
      ..color = border
      ..strokeWidth = borderWidth;
    if (projection.pathOf(map.backdrop) case Some(value: final path)) {
      canvas.drawPath(path, fill..color = land);
    }
    for (final (index, shape) in map.shapes.indexed) {
      if (projection.pathOf(shape.polygons) case Some(value: final path)) {
        canvas
          ..drawPath(path, fill..color = fills[index])
          ..drawPath(path, line);
      }
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(GlobePainter oldDelegate) =>
      projection.facing != oldDelegate.projection.facing ||
      projection.radius != oldDelegate.projection.radius ||
      projection.center != oldDelegate.projection.center ||
      !identical(map, oldDelegate.map) ||
      !listEquals(fills, oldDelegate.fills) ||
      sea != oldDelegate.sea ||
      land != oldDelegate.land ||
      border != oldDelegate.border ||
      borderWidth != oldDelegate.borderWidth;
}

/// The first of [shapes] that holds [longitude], [latitude].
Option<MapShape> shapeAt(
  List<MapShape> shapes,
  double longitude,
  double latitude,
) {
  for (final shape in shapes) {
    if (polygonsContain(shape.polygons, longitude, latitude)) {
      return Some(shape);
    }
  }
  return const None();
}
