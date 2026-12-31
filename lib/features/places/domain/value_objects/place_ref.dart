import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wherelog/features/places/domain/value_objects/city_id.dart';
import 'package:wherelog/features/places/domain/value_objects/country_code.dart';
import 'package:wherelog/features/places/domain/value_objects/place_kind.dart';
import 'package:wherelog/features/places/domain/value_objects/region_code.dart';
import 'package:wherelog/features/places/domain/value_objects/us_county_fips.dart';
import 'package:wherelog/features/places/domain/value_objects/us_state_fips.dart';

part 'place_ref.freezed.dart';

/// One place that can be marked, at any [PlaceKind].
///
/// Every variant holds validated value objects, and a place's parents follow
/// from it ([parent], [ancestors]), so a county cannot sit in the wrong state
/// and a region cannot be in the US.
@freezed
sealed class PlaceRef with _$PlaceRef {
  const new _();

  /// A country.
  const factory country(CountryCode code) = CountryPlace;

  /// A US state, DC or territory.
  const factory usState(UsStateFips fips) = UsStatePlace;

  /// A US county or county equivalent.
  const factory usCounty(UsCountyFips fips) = UsCountyPlace;

  /// A first-level region of a country other than the US.
  const factory region(RegionCode code) = RegionPlace;

  /// A city, inside the smallest area the map data knows for it.
  const factory city(CityId id, CityParent area) = CityPlace;

  /// What kind of place this is.
  PlaceKind get kind => switch (this) {
    CountryPlace() => PlaceKind.country,
    UsStatePlace() => PlaceKind.usState,
    UsCountyPlace() => PlaceKind.usCounty,
    RegionPlace() => PlaceKind.region,
    CityPlace() => PlaceKind.city,
  };

  /// The place this one lies in, or `None` for a country.
  Option<PlaceRef> get parent => switch (this) {
    CountryPlace() => const None(),
    UsStatePlace() => const Some(PlaceRef.country(CountryCode.us)),
    UsCountyPlace(:final fips) => Some(PlaceRef.usState(fips.state)),
    RegionPlace(:final code) => Some(PlaceRef.country(code.country)),
    CityPlace(:final area) => Some(area.place),
  };

  /// Every place this one lies in, nearest first, ending with its country.
  List<PlaceRef> get ancestors => switch (parent) {
    None() => const [],
    Some(value: final parent) => [parent, ...parent.ancestors],
  };
}

/// The smallest area a city is filed under.
@freezed
sealed class CityParent with _$CityParent {
  const new _();

  /// A US city, in its (main) county.
  const factory usCounty(UsCountyFips fips) = CityInUsCounty;

  /// A city outside the US, in its region.
  const factory region(RegionCode code) = CityInRegion;

  /// A city filed directly under its country (no region in the map data).
  const factory country(CountryCode code) = CityInCountry;

  /// This parent as a place.
  PlaceRef get place => switch (this) {
    CityInUsCounty(:final fips) => PlaceRef.usCounty(fips),
    CityInRegion(:final code) => PlaceRef.region(code),
    CityInCountry(:final code) => PlaceRef.country(code),
  };
}
