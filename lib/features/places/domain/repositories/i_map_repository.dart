import 'package:fpdart/fpdart.dart';
import 'package:meta/meta.dart';
import 'package:wherelog/features/places/domain/entities/place_map.dart';
import 'package:wherelog/features/places/domain/failures/map_failure.dart';
import 'package:wherelog/features/places/domain/value_objects/map_view.dart';

/// The maps bundled with the app. Never throws.
abstract interface class IMapRepository {
  /// The shapes of [view].
  @useResult
  Future<Either<MapFailure, PlaceMap>> load(MapView view);
}
