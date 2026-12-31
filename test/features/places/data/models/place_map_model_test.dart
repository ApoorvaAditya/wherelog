import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:wherelog/features/places/data/models/place_map_model.dart';
import 'package:wherelog/features/places/domain/entities/place_map.dart';
import 'package:wherelog/features/places/domain/value_objects/map_view.dart';

import '../../../../helpers/places_fixtures.dart';

void main() {
  PlaceMap mapOf(PlaceMapModel model, MapView view) =>
      model.toDomain(view).getOrElse(() => fail('invalid'));

  test('decodes delta-encoded rings in degrees on the world map', () {
    final map = mapOf(
      PlaceMapModel.fromJson({
        'shapes': [
          {
            'code': 'FR',
            'en': 'France',
            'es': 'Francia',
            'polygons': [
              [
                [100, 200, 50, 0, 0, 50, 7],
              ],
            ],
          },
          {
            'code': null,
            'en': 'Somaliland',
            'polygons': [
              [
                [0, 0, 100, 0, 0, 100],
              ],
            ],
          },
        ],
      }),
      MapView.world,
    );
    expect(map.view, MapView.world);
    expect(map.shapes, [
      MapShape(
        place: france,
        name: const PlaceName(en: 'France', es: 'Francia'),
        polygons: const [
          [
            [1, 2, 1.5, 2, 1.5, 2.5],
          ],
        ],
      ),
    ]);
    expect(map.backdrop, const [
      [
        [0, 0, 1, 0, 1, 1],
      ],
    ]);
  });

  test('reads US maps in tenths of a point, Spanish falling back', () {
    final states = mapOf(
      PlaceMapModel.fromJson({
        'shapes': [
          {
            'fips': '17',
            'en': 'Illinois',
            'polygons': [
              [
                [10, 20, 10, 0, 0, 10],
              ],
            ],
          },
        ],
      }),
      MapView.usStates,
    );
    expect(states.shapes.single.place, illinois);
    expect(
      states.shapes.single.name,
      const PlaceName(en: 'Illinois', es: 'Illinois'),
    );
    expect(states.shapes.single.polygons, const [
      [
        [1, 2, 2, 2, 2, 3],
      ],
    ]);
    final counties = mapOf(
      PlaceMapModel.fromJson({
        'shapes': [
          {'fips': '17031', 'en': 'Cook', 'polygons': <dynamic>[]},
        ],
      }),
      MapView.usCounties,
    );
    expect(counties.shapes.single.place, cookCounty);
  });

  final canada = MapView.regions(
    countryOf('CA'),
    const PlaceName(en: 'Canada', es: 'Canadá'),
  );

  test('reads region maps in tenths of a point, unnamed land as backdrop', () {
    final regions = mapOf(
      PlaceMapModel.fromJson({
        'shapes': [
          {
            'code': 'CA-ON',
            'en': 'Ontario',
            'polygons': [
              [
                [10, 20, 10, 0, 0, 10],
              ],
            ],
          },
          {
            'code': null,
            'en': '',
            'polygons': [
              [
                [0, 0, 10, 0, 0, 10],
              ],
            ],
          },
        ],
      }),
      canada,
    );
    expect(regions.shapes.single.place, ontario);
    expect(regions.backdrop, hasLength(1));
  });

  for (final (view, shape) in [
    (MapView.cities, {'code': 'FR', 'en': 'x', 'polygons': <dynamic>[]}),
    (canada, {'code': 'FR-IDF', 'en': 'x', 'polygons': <dynamic>[]}),
    (canada, {'code': 'ontario', 'en': 'x', 'polygons': <dynamic>[]}),
    (MapView.world, {'code': 'fr', 'en': 'x', 'polygons': <dynamic>[]}),
    (MapView.usStates, {'fips': '1', 'en': 'x', 'polygons': <dynamic>[]}),
    (MapView.usStates, {'en': 'x', 'polygons': <dynamic>[]}),
    (MapView.usCounties, {'fips': '17', 'en': 'x', 'polygons': <dynamic>[]}),
    (MapView.usCounties, {'en': 'x', 'polygons': <dynamic>[]}),
  ]) {
    test('rejects $shape on $view', () {
      final model = PlaceMapModel.fromJson({
        'shapes': [shape],
      });
      expect(model.toDomain(view), const None());
    });
  }
}
