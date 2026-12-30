import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:wherelog/features/places/data/models/detected_place_model.dart';
import 'package:wherelog/features/places/domain/entities/detected_place.dart';
import 'package:wherelog/features/places/domain/entities/place_map.dart';

import '../../../../helpers/places_fixtures.dart';

/// Chicago, in Cook, Illinois, seen at the fixture time.
final DetectedPlace detectedChicago = DetectedPlace(
  LocatedPlace(
    place: chicago,
    name: const PlaceName(en: 'Chicago', es: 'Chicago'),
    where: const Some(PlaceName(en: 'Cook, Illinois', es: 'Cook, Illinois')),
  ),
  fixtureTime,
);

/// France, with no place around it, seen an hour after the fixture time.
final DetectedPlace detectedFrance = DetectedPlace(
  LocatedPlace(
    place: france,
    name: const PlaceName(en: 'France', es: 'Francia'),
    where: const None(),
  ),
  fixtureTime.add(const Duration(hours: 1)),
);

void main() {
  test('stores a place and reads it back', () {
    for (final place in [detectedChicago, detectedFrance]) {
      final json = DetectedPlaceModel.fromDomain(place).toJson();
      expect(DetectedPlaceModel.fromJson(json).toDomain(), Some(place));
    }
  });

  test('a place or a time that does not parse is dropped', () {
    final json = DetectedPlaceModel.fromDomain(detectedChicago).toJson();
    for (final bad in [
      {...json, 'place': 'moon:1'},
      {...json, 'seenAt': 'yesterday'},
      {...json, 'seenAt': '2026-12-30T12:00:00'},
    ]) {
      expect(DetectedPlaceModel.fromJson(bad).toDomain(), const None());
    }
  });

  test('half a where is no where', () {
    final json = DetectedPlaceModel.fromDomain(detectedChicago).toJson()
      ..remove('whereEs');
    expect(
      DetectedPlaceModel.fromJson(json).toDomain().map((p) => p.located.where),
      const Some<Option<PlaceName>>(None()),
    );
  });
}
