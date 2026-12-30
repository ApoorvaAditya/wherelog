import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:wherelog/features/places/domain/entities/place_map.dart';
import 'package:wherelog/features/places/domain/failures/map_failure.dart';
import 'package:wherelog/features/places/domain/repositories/i_map_repository.dart';
import 'package:wherelog/features/places/domain/value_objects/map_view.dart';

/// Loads the shapes of one map.
@injectable
class LoadMap implements UseCase<MapFailure, PlaceMap, MapView> {
  /// Creates the use case on top of [_repository].
  const new(this._repository);

  final IMapRepository _repository;

  @override
  Future<Either<MapFailure, PlaceMap>> call(MapView view) =>
      _repository.load(view);
}
