import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:wherelog/features/places/data/datasources/map_asset_source.dart';
import 'package:wherelog/features/places/data/repositories/map_repository_impl.dart';
import 'package:wherelog/features/places/domain/entities/place_map.dart';
import 'package:wherelog/features/places/domain/failures/map_failure.dart';
import 'package:wherelog/features/places/domain/value_objects/country_code.dart';
import 'package:wherelog/features/places/domain/value_objects/map_view.dart';

class _MockSource extends Mock implements MapAssetSource;

class _MockLogger extends Mock implements AppLogger;

void main() {
  const raw =
      '{"shapes":[{"fips":"17","en":"Illinois","polygons":[[[0,0,1,0,0,1]]]}]}';

  late _MockSource source;
  late _MockLogger logger;
  late MapRepositoryImpl repository;

  setUpAll(() => registerFallbackValue(MapView.world));

  setUp(() {
    source = _MockSource();
    logger = _MockLogger();
    repository = MapRepositoryImpl(source, logger);
  });

  test('decodes the map once and keeps it', () async {
    when(() => source.read(MapView.usStates))
        .thenAnswer((_) async => const Some(raw));
    final first = await repository.load(MapView.usStates);
    final second = await repository.load(MapView.usStates);
    expect(first.getRight().toNullable()?.shapes, hasLength(1));
    expect(second, first);
    verify(() => source.read(MapView.usStates)).called(1);
  });

  test('reads the city list as a map of its own', () async {
    when(() => source.read(MapView.cities)).thenAnswer(
      (_) async => const Some(
        '{"cities":[{"id":4887398,"en":"Chicago","in":"17031",'
        '"where_en":"Cook, Illinois","lat":41.85,"lon":-87.64}]}',
      ),
    );
    final cities = await repository.load(MapView.cities);
    expect(cities.getRight().toNullable()?.shapes, hasLength(1));
  });

  for (final read in <Option<String>>[
    const None(),
    const Some('[]'),
    const Some('{"shapes":[{"en":"x","polygons":[]}]}'),
  ]) {
    test('reports $read as unreadable', () async {
      when(() => source.read(any())).thenAnswer((_) async => read);
      expect(
        await repository.load(MapView.usStates),
        left<MapFailure, PlaceMap>(const MapFailure.unreadable()),
      );
      verify(
        () => logger.error(
          'Map data is unreadable',
          fields: {'view': 'usStates'},
        ),
      ).called(1);
    });
  }

  group('regionCountries', () {
    test('decodes the index once and keeps it', () async {
      when(source.readRegionIndex)
          .thenAnswer((_) async => const Some('{"countries":["CA","FR"]}'));
      final first = await repository.regionCountries();
      final second = await repository.regionCountries();
      expect(first.getRight().toNullable()?.map((code) => code.value), {
        'CA',
        'FR',
      });
      expect(second, first);
      verify(source.readRegionIndex).called(1);
    });

    for (final read in <Option<String>>[
      const None(),
      const Some('{"countries":["US"]}'),
      const Some('{"countries":["Canada"]}'),
    ]) {
      test('reports $read as unreadable', () async {
        when(source.readRegionIndex).thenAnswer((_) async => read);
        expect(
          await repository.regionCountries(),
          left<MapFailure, Set<CountryCode>>(const MapFailure.unreadable()),
        );
        verify(() => logger.error('Region index is unreadable')).called(1);
      });
    }
  });
}
