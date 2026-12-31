import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:wherelog/features/places/application/locate_place.dart';
import 'package:wherelog/features/places/domain/entities/detected_place.dart';
import 'package:wherelog/features/places/domain/entities/place_map.dart';
import 'package:wherelog/features/places/domain/failures/map_failure.dart';
import 'package:wherelog/features/places/domain/repositories/i_map_repository.dart';
import 'package:wherelog/features/places/domain/value_objects/country_code.dart';
import 'package:wherelog/features/places/domain/value_objects/map_view.dart';
import 'package:wherelog/features/places/domain/value_objects/place_ref.dart';

import '../../../helpers/places_maps.dart';
import '../domain/value_objects/geo_point_test.dart' show pointAt;

final class _BundledMaps implements IMapRepository {
  bool fails = false;

  @override
  Future<Either<MapFailure, PlaceMap>> load(MapView view) async =>
      fails ? left(const MapFailure.unreadable()) : right(bundledMap(view));

  @override
  Future<Either<MapFailure, Set<CountryCode>>> regionCountries() async =>
      right(const {});
}

void main() {
  late _BundledMaps maps;
  late LocatePlace locate;

  setUp(() {
    maps = _BundledMaps();
    locate = LocatePlace(maps);
  });

  Future<Option<LocatedPlace>> at(double latitude, double longitude) async =>
      (await locate(pointAt(latitude, longitude)))
          .getOrElse((failure) => fail('$failure'));

  test('a spot near a city is the city', () async {
    // The Loop, a few kilometres from the city's point.
    final chicago = await at(41.88, -87.63);
    expect(chicago.map((place) => place.name.en), const Some('Chicago'));
    expect(
      chicago.map((place) => place.where.map((where) => where.en)),
      const Some(Some('Cook, Illinois')),
    );
    final paris = await at(48.85, 2.34);
    expect(paris.map((place) => place.name.en), const Some('Paris'));
  });

  test('a spot far from every city is its country', () async {
    // The Nevada desert.
    final nevada = await at(39.5, -116.5);
    expect(
      nevada.map((place) => place.place),
      const Some(PlaceRef.country(CountryCode.us)),
    );
    expect(nevada.flatMap((place) => place.where), const None());
  });

  test('a city across a border is not chosen', () async {
    // Windsor, Ontario, across the river from Detroit.
    final windsor = await at(42.30, -83.02);
    expect(
      windsor.map(
        (place) => [
          place.place,
          ...place.place.ancestors,
        ].contains(const PlaceRef.country(CountryCode.us)),
      ),
      const Some(false),
    );
  });

  test('the sea is no place', () async {
    expect(await at(30, -40), const None());
  });

  test('a map that cannot be read is a failure', () async {
    maps.fails = true;
    expect(
      await locate(pointAt(41.88, -87.63)),
      left<MapFailure, Option<LocatedPlace>>(const MapFailure.unreadable()),
    );
  });
}
