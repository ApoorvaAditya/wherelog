import 'dart:typed_data';

import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wherelog/features/places/domain/entities/place_map.dart';
import 'package:wherelog/features/places/domain/services/place_log.dart';
import 'package:wherelog/features/places/domain/services/place_stats.dart';
import 'package:wherelog/features/places/domain/value_objects/map_view.dart';
import 'package:wherelog/features/places/domain/value_objects/place_kind.dart';
import 'package:wherelog/features/places/presentation/l10n/place_labels.dart';
import 'package:wherelog/features/places/presentation/widgets/flat_place_map.dart';
import 'package:wherelog/features/places/presentation/widgets/map_ink.dart';
import 'package:wherelog/l10n/l10n.dart';
import 'package:wherelog/theme/map_inks.dart';
import 'package:wherelog/theme/theme_context.dart';

/// Width over height of a print: a portrait post.
const double printAspectRatio = 4 / 5;

/// The shareable print: a headline, [map] inked from [log], and how many
/// countries, states and counties count as visited.
class MapPrint extends StatelessWidget {
  /// Creates the print.
  const new({required this.map, required this.log, super.key});

  /// The map to print.
  final PlaceMap map;

  /// What has been marked.
  final PlaceLog log;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final inks = context.mapInks;
    final spacing = context.spacing;
    final ink = context.textTheme.apply(
      bodyColor: inks.night,
      displayColor: inks.night,
    );
    final tallies = PlaceStats.of(log)
        .where(
          (tally) => switch (tally.kind) {
            PlaceKind.country ||
            PlaceKind.usState ||
            PlaceKind.usCounty => true,
            PlaceKind.region || PlaceKind.city => false,
          },
        )
        .toList();
    return AspectRatio(
      aspectRatio: printAspectRatio,
      child: ColoredBox(
        color: inks.paper,
        child: Padding(
          padding: EdgeInsets.all(spacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.printHeadline,
                style: ink.headlineMedium,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: spacing.md),
              Expanded(
                child: _PrintMap(map: map, log: log, inks: inks),
              ),
              SizedBox(height: spacing.md),
              Row(
                children: [
                  for (final tally in tallies)
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          FittedBox(
                            fit: BoxFit.scaleDown,
                            alignment: AlignmentDirectional.centerStart,
                            child: Text(
                              l10n.statsCount(tally.visited),
                              style: ink.headlineSmall,
                            ),
                          ),
                          Text(
                            tally.kind.pluralLabel(l10n),
                            style: ink.labelMedium,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                ],
              ),
              SizedBox(height: spacing.sm),
              Text(
                l10n.appTitle,
                style: ink.labelSmall,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PrintMap extends StatelessWidget {
  const new({required this.map, required this.log, required this.inks});

  final PlaceMap map;
  final PlaceLog log;
  final MapInks inks;

  @override
  Widget build(BuildContext context) {
    final shapes = printShapesOf(map, inksOf(map, log, inks));
    final bounds = shapes
        .map((shape) => shape.$1.getBounds())
        .fold<Rect?>(null, (all, rect) => all?.expandToInclude(rect) ?? rect);
    return LayoutBuilder(
      builder: (context, constraints) {
        final area = bounds ?? Rect.zero;
        final scale = area.isEmpty
            ? 1.0
            : (constraints.maxWidth / area.width).clamp(
                0.0,
                constraints.maxHeight / area.height,
              );
        return Center(
          child: CustomPaint(
            size: area.size * scale,
            isComplex: true,
            painter: FlatMapPainter(
              paths: [for (final shape in shapes) shape.$1],
              fills: [for (final shape in shapes) shape.$2],
              origin: area.topLeft,
              scale: scale,
              border: inks.border,
              borderWidth: inks.borderWidth,
            ),
          ),
        );
      },
    );
  }
}

/// The paths of [map] for a flat print, each with its ink from [fills].
///
/// The world is in degrees with north up, so it is flipped to screen
/// coordinates, and Antarctica (every shape south of 60°S) is left out.
List<(Path, Color)> printShapesOf(PlaceMap map, List<Color> fills) => [
  for (final (index, shape) in map.shapes.indexed)
    if (_printPathOf(map.view, shape) case Some(:final value))
      (value, fills[index]),
];

Option<Path> _printPathOf(MapView view, MapShape shape) => switch (view) {
  WorldView() => Option.of(
    pathOfPolygons(shape.polygons).transform(_flip),
  ).filter((path) => path.getBounds().top < 60),
  UsStatesView() ||
  UsCountiesView() ||
  RegionsView() ||
  CitiesView() => Option.of(pathOfPolygons(shape.polygons)),
};

/// Turns north up into screen coordinates.
final Float64List _flip = Float64List.fromList([
  1, 0, 0, 0, //
  0, -1, 0, 0, //
  0, 0, 1, 0, //
  0, 0, 0, 1, //
]);
