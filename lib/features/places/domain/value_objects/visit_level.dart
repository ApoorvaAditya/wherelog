/// How much time was spent in a place, from least to most.
///
/// The order of the values is the order of the levels: a later value is a
/// higher level. Use [isHigherThan] and [max] rather than comparing
/// `index` by hand.
enum VisitLevel {
  /// Only changed planes at one of its airports.
  airportOnly,

  /// Drove or rode through without stopping to see it.
  passedThrough,

  /// Spent time there.
  visited,

  /// Spent at least one night there.
  stayedOvernight,

  /// Lived there.
  lived;

  /// Whether this level counts toward the places someone has been.
  ///
  /// [airportOnly] and [passedThrough] are saved and shown, but do not count.
  bool get countsAsVisited => switch (this) {
    airportOnly || passedThrough => false,
    visited || stayedOvernight || lived => true,
  };

  /// Whether this level is higher than [other].
  bool isHigherThan(VisitLevel other) => index > other.index;

  /// The higher of this level and [other].
  VisitLevel max(VisitLevel other) => other.isHigherThan(this) ? other : this;
}
