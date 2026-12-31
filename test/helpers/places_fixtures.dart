import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:wherelog/features/places/domain/entities/visit_record.dart';
import 'package:wherelog/features/places/domain/value_objects/city_id.dart';
import 'package:wherelog/features/places/domain/value_objects/country_code.dart';
import 'package:wherelog/features/places/domain/value_objects/place_ref.dart';
import 'package:wherelog/features/places/domain/value_objects/region_code.dart';
import 'package:wherelog/features/places/domain/value_objects/us_county_fips.dart';
import 'package:wherelog/features/places/domain/value_objects/us_state_fips.dart';
import 'package:wherelog/features/places/domain/value_objects/visit_level.dart';

/// A valid [CountryCode]; fails the test if [code] is invalid.
CountryCode countryOf(String code) =>
    CountryCode.create(code).getOrElse((f) => fail('$f'));

/// A valid [UsStateFips]; fails the test if [fips] is invalid.
UsStateFips stateOf(String fips) =>
    UsStateFips.create(fips).getOrElse((f) => fail('$f'));

/// A valid [UsCountyFips]; fails the test if [fips] is invalid.
UsCountyFips countyOf(String fips) =>
    UsCountyFips.create(fips).getOrElse((f) => fail('$f'));

/// A valid [RegionCode]; fails the test if [code] is invalid.
RegionCode regionOf(String code) =>
    RegionCode.create(code).getOrElse((f) => fail('$f'));

/// A valid [CityId]; fails the test if [id] is invalid.
CityId cityIdOf(int id) => CityId.create(id).getOrElse((f) => fail('$f'));

/// France.
final PlaceRef france = PlaceRef.country(countryOf('FR'));

/// Illinois.
final PlaceRef illinois = PlaceRef.usState(stateOf('17'));

/// Cook County, Illinois.
final PlaceRef cookCounty = PlaceRef.usCounty(countyOf('17031'));

/// Ontario, Canada.
final PlaceRef ontario = PlaceRef.region(regionOf('CA-ON'));

/// Chicago, filed under Cook County.
final PlaceRef chicago = PlaceRef.city(
  cityIdOf(4887398),
  CityParent.usCounty(countyOf('17031')),
);

/// Toronto, filed under Ontario.
final PlaceRef toronto = PlaceRef.city(
  cityIdOf(6167865),
  CityParent.region(regionOf('CA-ON')),
);

/// Monaco, filed directly under its country.
final PlaceRef monaco = PlaceRef.city(
  cityIdOf(2993458),
  CityParent.country(countryOf('MC')),
);

/// The moment every fixture record was last changed.
final DateTime fixtureTime = DateTime.utc(2026, 12, 29, 12);

/// A manual record of [place] at [level], with the [n]th sequential id.
VisitRecord recordOf(
  PlaceRef place,
  VisitLevel level, {
  int n = 1,
  Option<CalendarDate> date = const None(),
  VisitSource source = VisitSource.manual,
}) => VisitRecord(
  id: UniqueId.fromBytes([...List<int>.filled(15, 0), n]),
  place: place,
  level: level,
  date: date,
  source: source,
  updatedAt: fixtureTime,
);
