import 'package:fpdart/fpdart.dart';
import 'package:wherelog/features/places/domain/value_objects/city_id.dart';
import 'package:wherelog/features/places/domain/value_objects/country_code.dart';
import 'package:wherelog/features/places/domain/value_objects/place_ref.dart';
import 'package:wherelog/features/places/domain/value_objects/region_code.dart';
import 'package:wherelog/features/places/domain/value_objects/us_county_fips.dart';
import 'package:wherelog/features/places/domain/value_objects/us_state_fips.dart';

/// The stored form of a [PlaceRef]: `country:FR`, `us-state:17`,
/// `us-county:17031`, `region:CA-ON`, or a city with its parent,
/// `city:4887398@us-county:17031`.
///
/// The prefixes are spelled out and pinned by tests: they are on disk and,
/// later, on the server.
abstract final class PlaceRefCodec {
  static const String _country = 'country';
  static const String _usState = 'us-state';
  static const String _usCounty = 'us-county';
  static const String _region = 'region';
  static const String _city = 'city';

  /// The stored form of [place].
  static String encode(PlaceRef place) => switch (place) {
    CountryPlace(:final code) => '$_country:${code.value}',
    UsStatePlace(:final fips) => '$_usState:${fips.value}',
    UsCountyPlace(:final fips) => '$_usCounty:${fips.value}',
    RegionPlace(:final code) => '$_region:${code.value}',
    CityPlace(:final id, :final area) =>
      '$_city:${id.value}@${encode(area.place)}',
  };

  /// The place [raw] stands for, or `None` when it is not a valid stored
  /// place.
  static Option<PlaceRef> decode(String raw) {
    final colon = raw.indexOf(':');
    if (colon < 0) return const None();
    final rest = raw.substring(colon + 1);
    return switch (raw.substring(0, colon)) {
      _country => CountryCode.create(rest).toOption().map(PlaceRef.country),
      _usState => UsStateFips.create(rest).toOption().map(PlaceRef.usState),
      _usCounty => UsCountyFips.create(rest).toOption().map(PlaceRef.usCounty),
      _region => RegionCode.create(rest).toOption().map(PlaceRef.region),
      _city => _decodeCity(rest),
      _ => const None(),
    };
  }

  static Option<PlaceRef> _decodeCity(String raw) {
    final at = raw.indexOf('@');
    if (at < 0) return const None();
    return Option.fromNullable(int.tryParse(raw.substring(0, at)))
        .flatMap((id) => CityId.create(id).toOption())
        .flatMap(
          (id) =>
              decode(raw.substring(at + 1))
                  .flatMap(_cityParentOf)
                  .map((parent) => PlaceRef.city(id, parent)),
        );
  }

  static Option<CityParent> _cityParentOf(PlaceRef place) => switch (place) {
    UsCountyPlace(:final fips) => Some(CityParent.usCounty(fips)),
    RegionPlace(:final code) => Some(CityParent.region(code)),
    CountryPlace(:final code) => Some(CityParent.country(code)),
    UsStatePlace() || CityPlace() => const None(),
  };
}
