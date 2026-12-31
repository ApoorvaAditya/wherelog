import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:wherelog/features/places/application/get_place_log.dart';
import 'package:wherelog/features/places/application/locate_place.dart';
import 'package:wherelog/features/places/domain/entities/detected_place.dart';
import 'package:wherelog/features/places/domain/failures/visit_failure.dart';
import 'package:wherelog/features/places/domain/repositories/i_detection_repository.dart';
import 'package:wherelog/features/places/domain/value_objects/geo_point.dart';

/// Adds the place a spot is in to the review list, unless it is marked
/// already or waiting. Returns the place added, if one was.
@injectable
class DetectPlace
    implements UseCase<VisitFailure, Option<DetectedPlace>, GeoPoint> {
  /// Creates the use case.
  const new(this._locate, this._getPlaceLog, this._detections, this._clock);

  final LocatePlace _locate;
  final GetPlaceLog _getPlaceLog;
  final IDetectionRepository _detections;
  final Clock _clock;

  @override
  Future<Either<VisitFailure, Option<DetectedPlace>>> call(
    GeoPoint point,
  ) async {
    // A map that cannot be read finds nothing; it is logged where it is read.
    final located = (await _locate(point)).getOrElse((_) => const None());
    return switch (located) {
      None() => right(const None()),
      Some(value: final located) => await _add(located),
    };
  }

  Future<Either<VisitFailure, Option<DetectedPlace>>> _add(
    LocatedPlace located,
  ) async {
    final log = await _getPlaceLog(const NoParams());
    final pending = await _detections.pending();
    switch ((log, pending)) {
      case (Left(value: final failure), _) || (_, Left(value: final failure)):
        return left(failure);
      case (Right(value: final log), Right(value: final pending)):
        final known =
            log.levelOf(located.place).isSome() ||
            pending.any((waiting) => waiting.located.place == located.place);
        if (known) return right(const None());
        final place = DetectedPlace(located, _clock.now());
        return (await _detections.savePending([...pending, place]))
            .map((_) => Some(place));
    }
  }
}
