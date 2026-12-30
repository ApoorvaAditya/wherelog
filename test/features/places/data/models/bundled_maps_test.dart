import 'dart:io';

import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:wherelog/features/places/data/datasources/map_asset_source.dart';
import 'package:wherelog/features/places/data/models/place_map_model.dart';
import 'package:wherelog/features/places/domain/entities/place_map.dart';
import 'package:wherelog/features/places/domain/value_objects/map_view.dart';
import 'package:wherelog/features/places/domain/value_objects/place_ref.dart';

/// The files the app ships, read from disk as `tool/data/build_maps.py`
/// wrote them.
PlaceMap bundled(MapView view) {
  final raw = File(BundleMapAssetSource.pathOf(view)).readAsStringSync();
  return decodeJsonModel(raw, PlaceMapModel.fromJson)
      .flatMap((model) => model.toDomain(view))
      .getOrElse(() => fail('$view does not decode'));
}

void main() {
  test('the asset paths are pinned', () {
    expect(MapView.values.map(BundleMapAssetSource.pathOf), [
      'assets/maps/world.json',
      'assets/maps/us_states.json',
      'assets/maps/us_counties.json',
    ]);
  });

  test('the world map has every country once', () {
    final map = bundled(MapView.world);
    final places = map.shapes.map((s) => s.place).toList();
    expect(places.toSet(), hasLength(places.length));
    expect(places.length, greaterThan(230));
    expect(map.backdrop, isNotEmpty);
  });

  test('the states map has the 50 states and DC', () {
    final places = bundled(MapView.usStates).shapes.map((s) => s.place);
    expect(places.toSet(), hasLength(51));
  });

  test('the counties map has every county of those states once', () {
    final places = [
      for (final shape in bundled(MapView.usCounties).shapes)
        if (shape.place case UsCountyPlace(:final fips)) fips,
    ];
    expect(places.toSet(), hasLength(places.length));
    expect(places.length, greaterThan(3100));
  });
}
