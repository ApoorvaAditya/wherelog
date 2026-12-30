import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wherelog/features/places/domain/entities/place_map.dart';
import 'package:wherelog/features/places/domain/value_objects/city_id.dart';
import 'package:wherelog/features/places/domain/value_objects/country_code.dart';
import 'package:wherelog/features/places/domain/value_objects/geo_point.dart';
import 'package:wherelog/features/places/domain/value_objects/map_view.dart';
import 'package:wherelog/features/places/domain/value_objects/place_ref.dart';
import 'package:wherelog/features/places/domain/value_objects/region_code.dart';
import 'package:wherelog/features/places/domain/value_objects/us_county_fips.dart';

part 'city_list_model.freezed.dart';
part 'city_list_model.g.dart';

/// The city list written by `tool/data/build_cities.py`. Raw and
/// unvalidated.
@freezed
abstract class CityListModel with _$CityListModel {
  /// Creates a model from raw fields.
  const factory({required List<CityModel> cities}) = _CityListModel;

  const new _();

  /// Decodes a model from JSON.
  factory fromJson(Map<String, dynamic> json) => _$CityListModelFromJson(json);

  /// The cities as the shapes of [MapView.cities], with no outlines. `None`
  /// when any city is invalid.
  Option<PlaceMap> toDomain() => cities
      .traverseOption((city) => city.toShape())
      .map(
        (shapes) =>
            PlaceMap(view: MapView.cities, shapes: shapes, backdrop: const []),
      );
}

/// One entry of `cities`. Raw and unvalidated.
@freezed
abstract class CityModel with _$CityModel {
  /// Creates a model from raw fields.
  const factory({
    required int id,
    required String en,
    @JsonKey(name: 'in') required String filedUnder,
    @JsonKey(name: 'where_en') required String whereEn,
    required double lat,
    required double lon,
    String? es,
    @JsonKey(name: 'where_es') String? whereEs,
  }) = _CityModel;

  const new _();

  /// Decodes a model from JSON.
  factory fromJson(Map<String, dynamic> json) => _$CityModelFromJson(json);

  static final RegExp _countyFips = RegExp(r'^\d{5}$');

  /// What [filedUnder] names: a US county's FIPS code, a region's ISO
  /// 3166-2 code or a country's ISO code.
  Option<CityParent> get parent => switch (filedUnder) {
    final code when _countyFips.hasMatch(code) => UsCountyFips.create(
      code,
    ).toOption().map(CityParent.usCounty),
    final code when code.contains('-') => RegionCode.create(
      code,
    ).toOption().map(CityParent.region),
    final code => CountryCode.create(
      code,
    ).toOption().filter((country) => !country.isUs).map(CityParent.country),
  };

  /// The city as a shape with no outline.
  Option<MapShape> toShape() => CityId.create(id).toOption().flatMap(
    (id) => parent.map(
      (parent) => MapShape(
        place: PlaceRef.city(id, parent),
        name: PlaceName(en: en, es: es ?? en),
        polygons: const [],
        where: Some(PlaceName(en: whereEn, es: whereEs ?? whereEn)),
        point: GeoPoint.create(lat, lon).toOption(),
      ),
    ),
  );
}
