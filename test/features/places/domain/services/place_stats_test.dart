import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:wherelog/features/places/domain/services/place_log.dart';
import 'package:wherelog/features/places/domain/services/place_stats.dart';
import 'package:wherelog/features/places/domain/value_objects/map_view.dart';
import 'package:wherelog/features/places/domain/value_objects/place_kind.dart';
import 'package:wherelog/features/places/domain/value_objects/place_ref.dart';
import 'package:wherelog/features/places/domain/value_objects/visit_level.dart';

import '../../../../helpers/places_fixtures.dart';
import '../../../../helpers/places_maps.dart';

PlaceTally _of(List<PlaceTally> tallies, PlaceKind kind) =>
    tallies.firstWhere((tally) => tally.kind == kind);

void main() {
  test('counts the UN members and observers out of 195', () {
    expect(PlaceStats.countryCodes, hasLength(195));
    final world = bundledMap(MapView.world);
    final onMap = {
      for (final shape in world.shapes)
        if (shape.place case CountryPlace(:final code)) code.value,
    };
    // Every one of them can be marked on the bundled world map.
    expect(onMap.containsAll(PlaceStats.countryCodes), isTrue);
  });

  test('the county total matches the bundled county map', () {
    final counties = bundledMap(MapView.usCounties);
    expect(counties.shapes, hasLength(PlaceStats.usCountyCount));
  });

  test('an empty log has countries, states and counties, at zero', () {
    final tallies = PlaceStats.of(PlaceLog.empty);
    expect(tallies.map((tally) => tally.kind), [
      PlaceKind.country,
      PlaceKind.usState,
      PlaceKind.usCounty,
    ]);
    final countries = _of(tallies, PlaceKind.country);
    expect(countries.visited, 0);
    expect(countries.total, const Some(195));
    expect(countries.share, const Some<double>(0));
    expect(_of(tallies, PlaceKind.usState).total, const Some(50));
  });

  test('levels that do not count are kept apart from visited', () {
    final tallies = PlaceStats.of(
      PlaceLog.of([
        recordOf(france, VisitLevel.visited),
        recordOf(
          PlaceRef.country(countryOf('JP')),
          VisitLevel.airportOnly,
          n: 2,
        ),
        recordOf(
          PlaceRef.country(countryOf('IS')),
          VisitLevel.passedThrough,
          n: 3,
        ),
      ]),
    );
    final countries = _of(tallies, PlaceKind.country);
    expect(countries.visited, 1);
    expect(countries.notCounted, 2);
    expect(countries.share, const Some(1 / 195));
  });

  test('territories and DC stay out of the counts', () {
    final tallies = PlaceStats.of(
      PlaceLog.of([
        recordOf(PlaceRef.country(countryOf('GL')), VisitLevel.visited),
        recordOf(PlaceRef.usState(stateOf('11')), VisitLevel.lived, n: 2),
        recordOf(illinois, VisitLevel.lived, n: 3),
      ]),
    );
    // Illinois rolls up to the US, which is a country that counts.
    expect(_of(tallies, PlaceKind.country).visited, 1);
    expect(_of(tallies, PlaceKind.usState).visited, 1);
  });

  test('a city counts for itself and everything it lies in', () {
    final tallies = PlaceStats.of(
      PlaceLog.of([
        recordOf(chicago, VisitLevel.stayedOvernight),
        recordOf(toronto, VisitLevel.visited, n: 2),
      ]),
    );
    expect(_of(tallies, PlaceKind.usCounty).visited, 1);
    expect(_of(tallies, PlaceKind.usState).visited, 1);
    expect(_of(tallies, PlaceKind.country).visited, 2);
    final regions = _of(tallies, PlaceKind.region);
    expect(regions.visited, 1);
    expect(regions.total, const None());
    expect(regions.share, const None());
    expect(_of(tallies, PlaceKind.city).visited, 2);
  });
}
