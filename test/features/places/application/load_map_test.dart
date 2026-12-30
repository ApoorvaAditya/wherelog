import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:wherelog/features/places/application/load_map.dart';
import 'package:wherelog/features/places/application/load_region_countries.dart';
import 'package:wherelog/features/places/domain/entities/place_map.dart';
import 'package:wherelog/features/places/domain/failures/map_failure.dart';
import 'package:wherelog/features/places/domain/repositories/i_map_repository.dart';
import 'package:wherelog/features/places/domain/value_objects/country_code.dart';
import 'package:wherelog/features/places/domain/value_objects/map_view.dart';
import 'package:wherelog/features/places/domain/value_objects/place_kind.dart';

import '../../../helpers/places_fixtures.dart';

class _MockRepository extends Mock implements IMapRepository;

void main() {
  test('loads the map of a view', () async {
    final repository = _MockRepository();
    const map = PlaceMap(view: MapView.world, shapes: [], backdrop: []);
    when(() => repository.load(MapView.world))
        .thenAnswer((_) async => right(map));
    expect(
      await LoadMap(repository)(MapView.world),
      right<MapFailure, PlaceMap>(map),
    );
  });

  test('each view shows one kind of place, and has a name for logs', () {
    final canada = MapView.regions(
      countryOf('CA'),
      const PlaceName(en: 'Canada', es: 'Canadá'),
    );
    expect([...MapView.values, canada].map((v) => v.kind), [
      PlaceKind.country,
      PlaceKind.usState,
      PlaceKind.usCounty,
      PlaceKind.city,
      PlaceKind.region,
    ]);
    expect([...MapView.values, canada].map((v) => v.name), [
      'world',
      'usStates',
      'usCounties',
      'cities',
      'regions-CA',
    ]);
  });

  test('loads which countries have regions', () async {
    final repository = _MockRepository();
    final countries = {countryOf('CA')};
    when(
      repository.regionCountries,
    ).thenAnswer((_) async => right<MapFailure, Set<CountryCode>>(countries));
    expect(
      await LoadRegionCountries(repository)(const NoParams()),
      right<MapFailure, Set<CountryCode>>(countries),
    );
  });
}
