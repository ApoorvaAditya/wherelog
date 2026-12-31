import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:wherelog/features/places/data/models/place_ref_codec.dart';
import 'package:wherelog/features/places/domain/value_objects/place_ref.dart';

import '../../../../helpers/places_fixtures.dart';

void main() {
  final pinned = {
    'country:FR': france,
    'us-state:17': illinois,
    'us-county:17031': cookCounty,
    'region:CA-ON': ontario,
    'city:4887398@us-county:17031': chicago,
    'city:6167865@region:CA-ON': toronto,
    'city:2993458@country:MC': monaco,
  };

  test('stored forms are pinned: they are on disk', () {
    for (final MapEntry(key: raw, value: place) in pinned.entries) {
      expect(PlaceRefCodec.encode(place), raw);
    }
  });

  test('decodes every stored form back', () {
    for (final MapEntry(key: raw, value: place) in pinned.entries) {
      expect(PlaceRefCodec.decode(raw), Some<PlaceRef>(place));
    }
  });

  for (final raw in [
    '',
    'FR',
    'planet:earth',
    'country:fr',
    'us-state:IL',
    'us-county:17',
    'region:US-IL',
    'city:4887398',
    'city:abc@country:FR',
    'city:0@country:FR',
    'city:1@us-state:17',
    'city:1@city:2@country:FR',
    'city:1@nowhere',
  ]) {
    test(
      'rejects "$raw"',
      () => expect(PlaceRefCodec.decode(raw), const None()),
    );
  }
}
