import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:wherelog/features/places/application/load_map.dart';
import 'package:wherelog/features/places/domain/entities/place_map.dart';
import 'package:wherelog/features/places/domain/failures/map_failure.dart';
import 'package:wherelog/features/places/domain/repositories/i_map_repository.dart';
import 'package:wherelog/features/places/domain/value_objects/map_view.dart';
import 'package:wherelog/features/places/domain/value_objects/place_kind.dart';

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

  test('each view shows one kind of place', () {
    expect(MapView.values.map((v) => v.kind), [
      PlaceKind.country,
      PlaceKind.usState,
      PlaceKind.usCounty,
    ]);
  });
}
