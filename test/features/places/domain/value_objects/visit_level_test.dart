import 'package:flutter_test/flutter_test.dart';
import 'package:wherelog/features/places/domain/value_objects/visit_level.dart';

void main() {
  test('levels go from least to most time spent', () {
    expect(VisitLevel.values, [
      VisitLevel.airportOnly,
      VisitLevel.passedThrough,
      VisitLevel.visited,
      VisitLevel.stayedOvernight,
      VisitLevel.lived,
    ]);
  });

  test('airport only and passed through do not count as visited', () {
    expect(
      {for (final level in VisitLevel.values) level: level.countsAsVisited},
      {
        VisitLevel.airportOnly: false,
        VisitLevel.passedThrough: false,
        VisitLevel.visited: true,
        VisitLevel.stayedOvernight: true,
        VisitLevel.lived: true,
      },
    );
  });

  test('compares levels', () {
    expect(VisitLevel.lived.isHigherThan(VisitLevel.visited), isTrue);
    expect(VisitLevel.visited.isHigherThan(VisitLevel.lived), isFalse);
    expect(VisitLevel.visited.isHigherThan(VisitLevel.visited), isFalse);
    expect(VisitLevel.visited.max(VisitLevel.lived), VisitLevel.lived);
    expect(VisitLevel.lived.max(VisitLevel.visited), VisitLevel.lived);
  });
}
