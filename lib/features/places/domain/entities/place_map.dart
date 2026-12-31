import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wherelog/features/places/domain/value_objects/geo_point.dart';
import 'package:wherelog/features/places/domain/value_objects/map_view.dart';
import 'package:wherelog/features/places/domain/value_objects/place_ref.dart';

part 'place_map.freezed.dart';

/// A ring of a shape: `x0, y0, x1, y1, ...`, closed by the reader.
///
/// On the world map x and y are longitude and latitude in degrees; on the US
/// maps they are points on a flat Albers USA map, and on a country's regions
/// map points on a flat map of that country.
typedef MapRing = List<double>;

/// A polygon: its outline, then its holes.
typedef MapPolygon = List<MapRing>;

/// A place's name in each language the app ships.
@freezed
abstract class PlaceName with _$PlaceName {
  /// Creates the names.
  const factory({required String en, required String es}) = _PlaceName;
}

/// One markable place on a map, with its outline. A city has no outline:
/// [where] names what it is filed under, such as "Cook, Illinois", and
/// [point] is where it is.
@freezed
abstract class MapShape with _$MapShape {
  /// Creates a shape.
  const factory({
    required PlaceRef place,
    required PlaceName name,
    required List<MapPolygon> polygons,
    @Default(None()) Option<PlaceName> where,
    @Default(None()) Option<GeoPoint> point,
  }) = _MapShape;
}

/// Everything one map draws: the markable [shapes] and the [backdrop] of
/// land that no markable place covers.
@freezed
abstract class PlaceMap with _$PlaceMap {
  /// Creates a map.
  const factory({
    required MapView view,
    required List<MapShape> shapes,
    required List<MapPolygon> backdrop,
  }) = _PlaceMap;
}
