import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wherelog/features/places/domain/entities/visit_record.dart';
import 'package:wherelog/features/places/domain/value_objects/place_kind.dart';
import 'package:wherelog/features/places/domain/value_objects/place_ref.dart';
import 'package:wherelog/features/places/domain/value_objects/visit_level.dart';

part 'place_log.freezed.dart';

/// Every place someone has been, and at what level, worked out from their
/// visit records.
///
/// A record counts for its own place and rolls up to every place that place
/// lies in (a city to its county, state and country), at the same level.
/// A place's own records are a hand edit: when a place has any, they decide
/// its level, higher or lower than what rolls up from inside it.
///
/// `copyWith` is disabled: the levels follow from the records.
@Freezed(copyWith: false)
abstract class PlaceLog with _$PlaceLog {
  const new _();

  const factory _internal({
    required Map<PlaceRef, VisitLevel> own,
    required Map<PlaceRef, VisitLevel> rolledUp,
  }) = _PlaceLog;

  /// The log of [records].
  // ignore: prefer_constructors_over_static_methods (a public constructor with arguments would look like it takes the levels as given; this one works them out)
  static PlaceLog of(Iterable<VisitRecord> records) {
    final own = <PlaceRef, VisitLevel>{};
    final rolledUp = <PlaceRef, VisitLevel>{};
    void raise(
      Map<PlaceRef, VisitLevel> levels,
      PlaceRef place,
      VisitLevel to,
    ) => levels[place] = switch (levels[place]) {
      final VisitLevel current => current.max(to),
      null => to,
    };
    for (final record in records.where((record) => !record.removed)) {
      raise(own, record.place, record.level);
      for (final ancestor in record.place.ancestors) {
        raise(rolledUp, ancestor, record.level);
      }
    }
    return PlaceLog._internal(
      own: Map.unmodifiable(own),
      rolledUp: Map.unmodifiable(rolledUp),
    );
  }

  /// The log with no records.
  static final PlaceLog empty = PlaceLog.of(const []);

  /// The level [place] shows: its own when it has records, else the highest
  /// that rolls up from inside it, else `None`.
  Option<VisitLevel> levelOf(PlaceRef place) =>
      Option.fromNullable(own[place] ?? rolledUp[place]);

  /// Whether [place]'s level comes from its own records (a hand edit) rather
  /// than from places inside it.
  bool isMarkedByHand(PlaceRef place) => own.containsKey(place);

  /// Every place of [kind] that has a level, with that level.
  Map<PlaceRef, VisitLevel> placesOf(PlaceKind kind) => {
    for (final place in {...rolledUp.keys, ...own.keys})
      if (place.kind == kind)
        if (levelOf(place) case Some(:final value)) place: value,
  };

  /// How many places of [kind] count as visited (see
  /// [VisitLevel.countsAsVisited]).
  int visitedCount(PlaceKind kind) =>
      placesOf(kind).values.where((level) => level.countsAsVisited).length;
}
