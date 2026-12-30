import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:wherelog/features/places/domain/entities/detected_place.dart';
import 'package:wherelog/features/places/domain/entities/place_map.dart';
import 'package:wherelog/features/places/domain/failures/map_failure.dart';
import 'package:wherelog/features/places/domain/repositories/i_map_repository.dart';
import 'package:wherelog/features/places/domain/services/geometry.dart';
import 'package:wherelog/features/places/domain/value_objects/geo_point.dart';
import 'package:wherelog/features/places/domain/value_objects/map_view.dart';
import 'package:wherelog/features/places/domain/value_objects/place_ref.dart';

/// The place a spot is in: the nearest bundled city within
/// [LocatePlace.cityRadiusKm] in the same country, else the country.
/// `None` at sea, or anywhere the world map has no country.
@injectable
class LocatePlace
    implements UseCase<MapFailure, Option<LocatedPlace>, GeoPoint> {
  /// Reads the maps from [_maps].
  const new(this._maps);

  /// How far a city reaches.
  static const double cityRadiusKm = 25;

  final IMapRepository _maps;

  @override
  Future<Either<MapFailure, Option<LocatedPlace>>> call(GeoPoint point) async {
    final world = await _maps.load(MapView.world);
    final cities = await _maps.load(MapView.cities);
    return world.flatMap(
      (world) => cities.map(
        (cities) => _countryAt(world, point).map(
          (country) => _cityNear(cities, country.place, point).getOrElse(
            () => LocatedPlace(
              place: country.place,
              name: country.name,
              where: const None(),
            ),
          ),
        ),
      ),
    );
  }

  static Option<MapShape> _countryAt(PlaceMap world, GeoPoint point) =>
      Option.fromNullable(
        world.shapes
            .where(
              (shape) => polygonsContain(
                shape.polygons,
                point.longitude,
                point.latitude,
              ),
            )
            .firstOrNull,
      );

  static Option<LocatedPlace> _cityNear(
    PlaceMap cities,
    PlaceRef country,
    GeoPoint point,
  ) {
    final near =
        [
            for (final city in cities.shapes)
              if (city.point case Some(value: final at)
                  when city.place.ancestors.contains(country))
                (city, at.distanceKmTo(point)),
          ].where((near) => near.$2 <= cityRadiusKm).toList()
          ..sort((a, b) => a.$2.compareTo(b.$2));
    return Option.fromNullable(near.firstOrNull).map(
      (near) => LocatedPlace(
        place: near.$1.place,
        name: near.$1.name,
        where: near.$1.where,
      ),
    );
  }
}
