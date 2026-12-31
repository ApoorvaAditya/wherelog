import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:wherelog/features/places/domain/value_objects/country_code.dart';
import 'package:wherelog/features/places/domain/value_objects/place_kind.dart';
import 'package:wherelog/features/places/domain/value_objects/place_ref.dart';

import '../../../../helpers/places_fixtures.dart';

void main() {
  const us = PlaceRef.country(CountryCode.us);
  final canada = PlaceRef.country(countryOf('CA'));
  final monacoCountry = PlaceRef.country(countryOf('MC'));

  test('knows its kind', () {
    expect(
      [france, illinois, cookCounty, ontario, chicago].map((p) => p.kind),
      [
        PlaceKind.country,
        PlaceKind.usState,
        PlaceKind.usCounty,
        PlaceKind.region,
        PlaceKind.city,
      ],
    );
  });

  test('a country has no parent', () {
    expect(france.parent, const None());
    expect(france.ancestors, isEmpty);
  });

  test('a US city lies in its county, state and the US', () {
    expect(chicago.parent, Some(cookCounty));
    expect(chicago.ancestors, [cookCounty, illinois, us]);
  });

  test('a city outside the US lies in its region and country', () {
    expect(toronto.ancestors, [ontario, canada]);
  });

  test('a city filed under its country lies only in it', () {
    expect(monaco.ancestors, [monacoCountry]);
  });
}
