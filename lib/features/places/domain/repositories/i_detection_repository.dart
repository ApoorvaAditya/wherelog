import 'package:fpdart/fpdart.dart';
import 'package:meta/meta.dart';
import 'package:wherelog/features/places/domain/entities/detected_place.dart';
import 'package:wherelog/features/places/domain/failures/visit_failure.dart';

/// Keeps the places found from the phone's location until they are
/// reviewed, and whether finding them is on.
abstract interface class IDetectionRepository {
  /// The places waiting for review, oldest first.
  @useResult
  Future<Either<VisitFailure, List<DetectedPlace>>> pending();

  /// Replaces the places waiting for review.
  @useResult
  Future<Either<VisitFailure, Unit>> savePending(List<DetectedPlace> places);

  /// Whether places are found from the phone's location. Off until turned
  /// on.
  @useResult
  Future<Either<VisitFailure, bool>> isOn();

  /// Turns finding places on or off.
  @useResult
  Future<Either<VisitFailure, Unit>> setOn({required bool on});
}
