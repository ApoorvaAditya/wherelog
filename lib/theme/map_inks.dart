import 'dart:ui' show lerpDouble;

import 'package:material_ui/material_ui.dart';

/// The inks maps are printed in, from the Wherelog design: ultramarine
/// paper, pink for the visit levels that count, yolk yellow for the ones
/// that are kept but don't count.
///
/// Read it with `context.mapInks` (see `theme_context.dart`). The map keeps
/// these inks in light and dark themes alike: it is a print, not chrome.
@immutable
final class MapInks extends ThemeExtension<MapInks> {
  /// Creates a set of inks.
  const new({
    required this.paper,
    required this.unmarked,
    required this.border,
    required this.lived,
    required this.stayedOvernight,
    required this.visited,
    required this.passedThrough,
    required this.airportOnly,
    required this.night,
    required this.borderWidth,
  });

  /// The two-ink print of the Wherelog design.
  static const MapInks riso = MapInks(
    paper: Color(0xFF1D2BD0),
    unmarked: Color(0xFF3443E6),
    border: Color(0xFF14209E),
    lived: Color(0xFFFF4FB3),
    stayedOvernight: Color(0xFFFF7DC6),
    visited: Color(0xFFFFA8D8),
    passedThrough: Color(0xFFFFE24A),
    airportOnly: Color(0xFFFFF1A6),
    night: Color(0xFF0B1270),
    borderWidth: 0.6,
  );

  /// Behind the land: the sea on the globe, the page on flat maps.
  final Color paper;

  /// A place nobody has marked yet.
  final Color unmarked;

  /// The lines between places.
  final Color border;

  /// Lived there.
  final Color lived;

  /// Stayed overnight.
  final Color stayedOvernight;

  /// Visited.
  final Color visited;

  /// Passed through.
  final Color passedThrough;

  /// Airport only.
  final Color airportOnly;

  /// Text printed on the pink and yolk inks, such as a milestone sticker's.
  final Color night;

  /// How wide the lines between places are, in logical pixels on screen.
  final double borderWidth;

  @override
  MapInks copyWith({
    Color? paper,
    Color? unmarked,
    Color? border,
    Color? lived,
    Color? stayedOvernight,
    Color? visited,
    Color? passedThrough,
    Color? airportOnly,
    Color? night,
    double? borderWidth,
  }) => MapInks(
    paper: paper ?? this.paper,
    unmarked: unmarked ?? this.unmarked,
    border: border ?? this.border,
    lived: lived ?? this.lived,
    stayedOvernight: stayedOvernight ?? this.stayedOvernight,
    visited: visited ?? this.visited,
    passedThrough: passedThrough ?? this.passedThrough,
    airportOnly: airportOnly ?? this.airportOnly,
    night: night ?? this.night,
    borderWidth: borderWidth ?? this.borderWidth,
  );

  @override
  MapInks lerp(covariant MapInks? other, double t) => switch (other) {
    null => this,
    final MapInks other => MapInks(
      paper: _mix(paper, other.paper, t),
      unmarked: _mix(unmarked, other.unmarked, t),
      border: _mix(border, other.border, t),
      lived: _mix(lived, other.lived, t),
      stayedOvernight: _mix(stayedOvernight, other.stayedOvernight, t),
      visited: _mix(visited, other.visited, t),
      passedThrough: _mix(passedThrough, other.passedThrough, t),
      airportOnly: _mix(airportOnly, other.airportOnly, t),
      night: _mix(night, other.night, t),
      borderWidth: lerpDouble(borderWidth, other.borderWidth, t) ?? borderWidth,
    ),
  };
}

/// [a] mixed toward [b] by [t].
Color _mix(Color a, Color b, double t) => Color.lerp(a, b, t) ?? a;
