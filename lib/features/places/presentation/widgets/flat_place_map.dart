import 'dart:math' as math;

import 'package:flutter/foundation.dart' show listEquals;
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wherelog/features/places/domain/entities/place_map.dart';
import 'package:wherelog/features/places/presentation/widgets/flat_projection.dart';

/// A flat map (the US and a country's regions): pinch to zoom, drag to
/// move, tap a place.
class FlatPlaceMap extends HookWidget {
  /// Creates the map.
  const new({
    required this.map,
    required this.fills,
    required this.paper,
    required this.border,
    required this.borderWidth,
    required this.onSelected,
    super.key,
  });

  /// The shapes to draw.
  final PlaceMap map;

  /// The ink of each shape of [map], in order.
  final List<Color> fills;

  /// Behind the land.
  final Color paper;

  /// The lines between places.
  final Color border;

  /// How wide those lines are on screen.
  final double borderWidth;

  /// Called with the shape under a tap.
  final ValueChanged<MapShape> onSelected;

  @override
  Widget build(BuildContext context) {
    final paths = useMemoized(() {
      final projection = FlatProjection.of(map);
      return [for (final shape in map.shapes) projection.pathOf(shape)];
    }, [map]);
    final bounds = useMemoized(
      () => paths
          .map((path) => path.getBounds())
          .fold<Rect?>(null, (all, rect) => all?.expandToInclude(rect) ?? rect),
      [paths],
    );
    return ColoredBox(
      color: paper,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final area = bounds ?? Rect.zero;
          final scale = area.isEmpty
              ? 1.0
              : math.min(
                  constraints.maxWidth / area.width,
                  constraints.maxHeight / area.height,
                );
          return InteractiveViewer(
            maxScale: 40,
            child: Center(
              child: GestureDetector(
                onTapUp: (details) {
                  final point = details.localPosition / scale + area.topLeft;
                  final index = paths.indexWhere((p) => p.contains(point));
                  if (index >= 0) onSelected(map.shapes[index]);
                },
                child: CustomPaint(
                  size: area.size * scale,
                  isComplex: true,
                  painter: FlatMapPainter(
                    paths: paths,
                    fills: fills,
                    origin: area.topLeft,
                    scale: scale,
                    border: border,
                    borderWidth: borderWidth,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

/// Paints [paths] in their [fills], scaled to fit.
class FlatMapPainter extends CustomPainter {
  /// Creates the painter.
  const new({
    required this.paths,
    required this.fills,
    required this.origin,
    required this.scale,
    required this.border,
    required this.borderWidth,
  });

  /// The shapes, in map coordinates.
  final List<Path> paths;

  /// The ink of each path.
  final List<Color> fills;

  /// The top left of the map, in map coordinates.
  final Offset origin;

  /// Screen points per map point.
  final double scale;

  /// The lines between places.
  final Color border;

  /// How wide those lines are on screen.
  final double borderWidth;

  @override
  void paint(Canvas canvas, Size size) {
    canvas
      ..scale(scale)
      ..translate(-origin.dx, -origin.dy);
    final fill = Paint()..style = PaintingStyle.fill;
    final line = Paint()
      ..style = PaintingStyle.stroke
      ..color = border
      ..strokeWidth = borderWidth / scale;
    for (final (index, path) in paths.indexed) {
      canvas
        ..drawPath(path, fill..color = fills[index])
        ..drawPath(path, line);
    }
  }

  @override
  bool shouldRepaint(FlatMapPainter oldDelegate) =>
      !identical(paths, oldDelegate.paths) ||
      !listEquals(fills, oldDelegate.fills) ||
      scale != oldDelegate.scale ||
      border != oldDelegate.border ||
      borderWidth != oldDelegate.borderWidth;
}
