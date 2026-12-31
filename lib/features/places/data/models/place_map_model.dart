import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wherelog/features/places/domain/entities/place_map.dart';
import 'package:wherelog/features/places/domain/value_objects/country_code.dart';
import 'package:wherelog/features/places/domain/value_objects/map_view.dart';
import 'package:wherelog/features/places/domain/value_objects/place_ref.dart';
import 'package:wherelog/features/places/domain/value_objects/region_code.dart';
import 'package:wherelog/features/places/domain/value_objects/us_county_fips.dart';
import 'package:wherelog/features/places/domain/value_objects/us_state_fips.dart';

part 'place_map_model.freezed.dart';
part 'place_map_model.g.dart';

/// A map file written by `tool/data/build_maps.py`. Raw and unvalidated.
@freezed
abstract class PlaceMapModel with _$PlaceMapModel {
  /// Creates a model from raw fields.
  const factory({required List<MapShapeModel> shapes}) = _PlaceMapModel;

  const new _();

  /// Decodes a model from JSON.
  factory fromJson(Map<String, dynamic> json) => _$PlaceMapModelFromJson(json);

  /// Validates the raw data as [view]. `None` when any shape is invalid.
  Option<PlaceMap> toDomain(MapView view) {
    final shapes = <MapShape>[];
    final backdrop = <MapPolygon>[];
    for (final model in this.shapes) {
      final polygons = model.decodedPolygons(view);
      switch (model.placeOf(view)) {
        case Some(value: Some(value: final place)):
          shapes.add(
            MapShape(
              place: place,
              name: PlaceName(en: model.en, es: model.es ?? model.en),
              polygons: polygons,
            ),
          );
        case Some(value: None()):
          backdrop.addAll(polygons);
        case None():
          return const None();
      }
    }
    return Some(PlaceMap(view: view, shapes: shapes, backdrop: backdrop));
  }
}

/// One entry of `shapes`. Raw and unvalidated.
///
/// A ring is a flat list of whole numbers: the first pair absolute, each next
/// one relative to the pair before it. World maps count in hundredths of a
/// degree, US and region maps in tenths of a point.
@freezed
abstract class MapShapeModel with _$MapShapeModel {
  /// Creates a model from raw fields.
  const factory({
    required String en,
    required List<List<List<int>>> polygons,
    String? es,
    String? code,
    String? fips,
  }) = _MapShapeModel;

  const new _();

  /// Decodes a model from JSON.
  factory fromJson(Map<String, dynamic> json) => _$MapShapeModelFromJson(json);

  /// The place this shape is on [view]: `Some(None())` for world land that no
  /// country code covers, `None` when the code is invalid or missing.
  Option<Option<PlaceRef>> placeOf(MapView view) => switch (view) {
    WorldView() => switch (code) {
      final String code => CountryCode.create(
        code,
      ).toOption().map((code) => Some(PlaceRef.country(code))),
      null => const Some(None()),
    },
    UsStatesView() =>
      Option.fromNullable(fips)
          .flatMap((fips) => UsStateFips.create(fips).toOption())
          .map((fips) => Some(PlaceRef.usState(fips))),
    UsCountiesView() =>
      Option.fromNullable(fips)
          .flatMap((fips) => UsCountyFips.create(fips).toOption())
          .map((fips) => Some(PlaceRef.usCounty(fips))),
    // Cities are a list of their own: see CityListModel.
    CitiesView() => const None(),
    RegionsView(:final country) => switch (code) {
      final String code =>
        RegionCode.create(code)
            .toOption()
            .filter((region) => region.country == country)
            .map((region) => Some(PlaceRef.region(region))),
      null => const Some(None()),
    },
  };

  /// The polygons as absolute coordinates.
  List<MapPolygon> decodedPolygons(MapView view) {
    final scale = switch (view) {
      WorldView() => 100.0,
      UsStatesView() ||
      UsCountiesView() ||
      RegionsView() ||
      CitiesView() => 10.0,
    };
    MapRing decode(List<int> ring) {
      final out = List<double>.filled(ring.length - ring.length % 2, 0);
      var x = 0;
      var y = 0;
      for (var i = 0; i + 1 < ring.length; i += 2) {
        x += ring[i];
        y += ring[i + 1];
        out[i] = x / scale;
        out[i + 1] = y / scale;
      }
      return out;
    }

    return [
      for (final polygon in polygons)
        [for (final ring in polygon) decode(ring)],
    ];
  }
}
