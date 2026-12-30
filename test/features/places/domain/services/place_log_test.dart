import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:wherelog/features/places/domain/services/place_log.dart';
import 'package:wherelog/features/places/domain/value_objects/country_code.dart';
import 'package:wherelog/features/places/domain/value_objects/place_kind.dart';
import 'package:wherelog/features/places/domain/value_objects/place_ref.dart';
import 'package:wherelog/features/places/domain/value_objects/visit_level.dart';

import '../../../../helpers/places_fixtures.dart';

void main() {
  const us = PlaceRef.country(CountryCode.us);

  test('the empty log has no places', () {
    expect(PlaceLog.empty.levelOf(france), const None());
    expect(PlaceLog.empty.placesOf(PlaceKind.country), isEmpty);
    expect(PlaceLog.empty.visitedCount(PlaceKind.country), 0);
  });

  test('a city rolls up to its county, state and country', () {
    final log = PlaceLog.of([recordOf(chicago, VisitLevel.lived)]);
    for (final place in [chicago, cookCounty, illinois, us]) {
      expect(
        log.levelOf(place),
        const Some(VisitLevel.lived),
        reason: '$place',
      );
    }
    expect(log.isMarkedByHand(chicago), isTrue);
    expect(log.isMarkedByHand(illinois), isFalse);
  });

  test('a place shows the highest level of its records', () {
    final log = PlaceLog.of([
      recordOf(france, VisitLevel.visited),
      recordOf(france, VisitLevel.lived, n: 2),
      recordOf(france, VisitLevel.airportOnly, n: 3),
    ]);
    expect(log.levelOf(france), const Some(VisitLevel.lived));
  });

  test('the highest level inside a place rolls up', () {
    final log = PlaceLog.of([
      recordOf(chicago, VisitLevel.passedThrough),
      recordOf(cookCounty, VisitLevel.stayedOvernight, n: 2),
    ]);
    expect(log.levelOf(illinois), const Some(VisitLevel.stayedOvernight));
  });

  test("a place's own records win over what rolls up, even when lower", () {
    final log = PlaceLog.of([
      recordOf(chicago, VisitLevel.lived),
      recordOf(illinois, VisitLevel.visited, n: 2),
    ]);
    expect(log.levelOf(illinois), const Some(VisitLevel.visited));
    expect(log.isMarkedByHand(illinois), isTrue);
    expect(log.levelOf(us), const Some(VisitLevel.lived));
  });

  test('counts only levels that count as visited', () {
    final log = PlaceLog.of([
      recordOf(chicago, VisitLevel.visited),
      recordOf(toronto, VisitLevel.airportOnly, n: 2),
      recordOf(france, VisitLevel.passedThrough, n: 3),
    ]);
    expect(log.placesOf(PlaceKind.country), {
      us: VisitLevel.visited,
      PlaceRef.country(countryOf('CA')): VisitLevel.airportOnly,
      france: VisitLevel.passedThrough,
    });
    expect(log.visitedCount(PlaceKind.country), 1);
    expect(log.visitedCount(PlaceKind.city), 1);
    expect(log.placesOf(PlaceKind.region), {ontario: VisitLevel.airportOnly});
    expect(log.visitedCount(PlaceKind.region), 0);
  });
}
