import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:wherelog/features/places/data/models/city_list_model.dart';
import 'package:wherelog/features/places/domain/entities/place_map.dart';
import 'package:wherelog/features/places/domain/value_objects/map_view.dart';

import '../../../../helpers/places_fixtures.dart';

Map<String, dynamic> _city(String filedUnder, {int id = 1}) => {
  'id': id,
  'en': 'Somewhere',
  'in': filedUnder,
  'where_en': 'There',
};

void main() {
  test('files cities under a county, a region or a country', () {
    final map = CityListModel.fromJson({
      'cities': [
        {
          'id': 4887398,
          'en': 'Chicago',
          'in': '17031',
          'where_en': 'Cook, Illinois',
        },
        {
          'id': 6167865,
          'en': 'Toronto',
          'in': 'CA-ON',
          'where_en': 'Ontario, Canada',
          'where_es': 'Ontario, Canadá',
        },
        {
          'id': 2993458,
          'en': 'Monaco',
          'es': 'Mónaco',
          'in': 'MC',
          'where_en': 'Monaco',
          'where_es': 'Mónaco',
        },
      ],
    }).toDomain().getOrElse(() => fail('valid cities'));
    expect(map.view, MapView.cities);
    expect(map.shapes.map((shape) => shape.place), [chicago, toronto, monaco]);
    expect(map.shapes.last.name, const PlaceName(en: 'Monaco', es: 'Mónaco'));
    expect(
      map.shapes[1].where,
      const Some(PlaceName(en: 'Ontario, Canada', es: 'Ontario, Canadá')),
    );
    expect(map.backdrop, isEmpty);
  });

  for (final city in [
    _city('US'),
    _city('1703'),
    _city('US-IL'),
    _city('Canada'),
    _city('FR', id: 0),
  ]) {
    test('rejects $city', () {
      expect(
        CityListModel.fromJson({
          'cities': [city],
        }).toDomain(),
        const None(),
      );
    });
  }
}
