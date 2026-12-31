import 'dart:convert';
import 'dart:io';

import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:wherelog/features/places/data/datasources/map_asset_source.dart';
import 'package:wherelog/features/places/data/models/region_index_model.dart';
import 'package:wherelog/features/places/domain/entities/place_map.dart';
import 'package:wherelog/features/places/domain/value_objects/map_view.dart';
import 'package:wherelog/features/places/domain/value_objects/place_ref.dart';

import '../../../../helpers/places_fixtures.dart';
import '../../../../helpers/places_maps.dart';

void main() {
  test('the asset paths are pinned', () {
    expect(MapView.values.map(BundleMapAssetSource.pathOf), [
      'assets/maps/world.json',
      'assets/maps/us_states.json',
      'assets/maps/us_counties.json',
      'assets/maps/cities.json',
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

  group('regions', () {
    final index = decodeJsonModel(
      File(BundleMapAssetSource.regionIndexPath).readAsStringSync(),
      RegionIndexModel.fromJson,
    ).flatMap((model) => model.toDomain()).getOrElse(() => fail('index'));

    test('the index lists every regions file and nothing else', () {
      final files = {
        for (final file in Directory('assets/maps/regions').listSync())
          if (file.path.endsWith('.json') && !file.path.endsWith('index.json'))
            file.uri.pathSegments.last.replaceAll('.json', ''),
      };
      expect(index.map((code) => code.value).toSet(), files);
      expect(index.length, greaterThan(150));
    });

    test('every regions map decodes, with its own regions only', () {
      for (final country in index) {
        final view = MapView.regions(
          country,
          PlaceName(en: country.value, es: country.value),
        );
        final map = bundledMap(view);
        final codes = [
          for (final shape in map.shapes)
            if (shape.place case RegionPlace(:final code)) code,
        ];
        expect(codes, hasLength(map.shapes.length), reason: country.value);
        expect(codes.toSet(), hasLength(codes.length), reason: country.value);
        expect(
          codes.every((code) => code.country == country),
          isTrue,
          reason: country.value,
        );
        expect(codes.length, greaterThanOrEqualTo(2), reason: country.value);
      }
    });

    test('Canada has its 13 provinces and territories', () {
      final map = bundledMap(
        MapView.regions(
          countryOf('CA'),
          const PlaceName(en: 'Canada', es: 'Canadá'),
        ),
      );
      expect(map.shapes.map((shape) => shape.place), contains(ontario));
      expect(map.shapes, hasLength(13));
    });

    test('the index is plain JSON a person can read', () {
      final raw = File(BundleMapAssetSource.regionIndexPath).readAsStringSync();
      expect(jsonDecode(raw), isA<Map<String, dynamic>>());
    });
  });

  test('the city list has every city once, filed where it lies', () {
    final cities = bundledMap(MapView.cities).shapes;
    final places = cities.map((shape) => shape.place).toList();
    expect(places.toSet(), hasLength(places.length));
    expect(cities.length, greaterThan(6000));
    expect(places, containsAll([chicago, toronto, monaco]));
    final chicagoShape = cities.firstWhere((shape) => shape.place == chicago);
    expect(
      chicagoShape.where,
      const Some(PlaceName(en: 'Cook, Illinois', es: 'Cook, Illinois')),
    );
    expect(cities.every((shape) => shape.polygons.isEmpty), isTrue);
  });
}
