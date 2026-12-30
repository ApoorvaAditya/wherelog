import 'package:flutter_test/flutter_test.dart';
import 'package:wherelog/features/places/data/datasources/map_asset_source.dart';
import 'package:wherelog/features/places/domain/value_objects/map_view.dart';
import 'package:wherelog/features/places/domain/value_objects/place_ref.dart';

import '../../../../helpers/places_maps.dart';

void main() {
  test('the asset paths are pinned', () {
    expect(MapView.values.map(BundleMapAssetSource.pathOf), [
      'assets/maps/world.json',
      'assets/maps/us_states.json',
      'assets/maps/us_counties.json',
    ]);
  });

  test('the world map has every country once', () {
    final map = bundledMap(MapView.world);
    final places = map.shapes.map((s) => s.place).toList();
    expect(places.toSet(), hasLength(places.length));
    expect(places.length, greaterThan(230));
    expect(map.backdrop, isNotEmpty);
  });

  test('the states map has the 50 states and DC', () {
    final places = bundledMap(MapView.usStates).shapes.map((s) => s.place);
    expect(places.toSet(), hasLength(51));
  });

  test('the counties map has every county of those states once', () {
    final places = [
      for (final shape in bundledMap(MapView.usCounties).shapes)
        if (shape.place case UsCountyPlace(:final fips)) fips,
    ];
    expect(places.toSet(), hasLength(places.length));
    expect(places.length, greaterThan(3100));
  });
}
