import 'package:flutter/services.dart' show AssetBundle;
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:wherelog/features/places/data/datasources/map_asset_source.dart';
import 'package:wherelog/features/places/domain/entities/place_map.dart';
import 'package:wherelog/features/places/domain/value_objects/map_view.dart';

import '../../../../helpers/places_fixtures.dart';

class _MockBundle extends Mock implements AssetBundle;

void main() {
  late _MockBundle bundle;
  late BundleMapAssetSource source;

  setUp(() {
    bundle = _MockBundle();
    source = BundleMapAssetSource(bundle);
  });

  test('reads the file of the view', () async {
    when(() => bundle.loadString('assets/maps/us_states.json'))
        .thenAnswer((_) async => '{}');
    expect(await source.read(MapView.usStates), const Some('{}'));
  });

  test('reads the list of countries with regions, and their maps', () async {
    when(() => bundle.loadString('assets/maps/regions/index.json'))
        .thenAnswer((_) async => '{"countries":[]}');
    expect(await source.readRegionIndex(), const Some('{"countries":[]}'));
    expect(
      BundleMapAssetSource.pathOf(
        MapView.regions(
          countryOf('CA'),
          const PlaceName(en: 'Canada', es: 'Canadá'),
        ),
      ),
      'assets/maps/regions/CA.json',
    );
  });

  test('a missing file is None, not a throw', () async {
    when(() => bundle.loadString(any())).thenThrow(StateError('missing'));
    expect(await source.read(MapView.world), const None());
  });
}
