import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:wherelog/features/places/application/detect_place.dart';
import 'package:wherelog/features/places/application/mark_place.dart';
import 'package:wherelog/features/places/domain/entities/detected_place.dart';
import 'package:wherelog/features/places/domain/entities/visit_record.dart';
import 'package:wherelog/features/places/domain/failures/visit_failure.dart';
import 'package:wherelog/features/places/domain/repositories/i_detection_repository.dart';
import 'package:wherelog/features/places/domain/repositories/i_location_source.dart';
import 'package:wherelog/features/places/domain/services/place_log.dart';
import 'package:wherelog/features/places/domain/value_objects/visit_level.dart';

part 'detection_use_cases.freezed.dart';

/// Whether finding places is on, and the places waiting for review.
@injectable
class GetDetection implements UseCase<VisitFailure, Detection, NoParams> {
  /// Creates the use case.
  const new(this._detections);

  final IDetectionRepository _detections;

  @override
  Future<Either<VisitFailure, Detection>> call(NoParams params) async {
    final on = await _detections.isOn();
    final pending = await _detections.pending();
    return on.flatMap(
      (on) => pending.map((pending) => Detection(on: on, pending: pending)),
    );
  }
}

/// Turns finding places from the phone's location on or off.
@injectable
class SetDetecting implements UseCase<VisitFailure, Unit, bool> {
  /// Creates the use case.
  const new(this._detections);

  final IDetectionRepository _detections;

  @override
  Future<Either<VisitFailure, Unit>> call(bool on) => _detections.setOn(on: on);
}

/// A detected place and the level to mark it at.
@freezed
abstract class ConfirmDetectedPlaceParams with _$ConfirmDetectedPlaceParams {
  /// Marks [place] at [level].
  const factory(DetectedPlace place, VisitLevel level) =
      _ConfirmDetectedPlaceParams;
}

/// Marks a detected place, dated the day it was seen, and takes it off the
/// review list.
@injectable
class ConfirmDetectedPlace
    implements UseCase<VisitFailure, PlaceLog, ConfirmDetectedPlaceParams> {
  /// Creates the use case.
  const new(this._markPlace, this._detections);

  final MarkPlace _markPlace;
  final IDetectionRepository _detections;

  @override
  Future<Either<VisitFailure, PlaceLog>> call(
    ConfirmDetectedPlaceParams params,
  ) async {
    final log = await _markPlace(
      MarkPlaceParams(
        place: params.place.located.place,
        level: params.level,
        date: Some(CalendarDate.of(params.place.seenAt)),
        source: VisitSource.detected,
      ),
    );
    return switch (log) {
      Left() => log,
      Right(value: final log) => (await _detections.remove(
        params.place,
      )).map((_) => log),
    };
  }
}

/// Takes a detected place off the review list without marking it.
@injectable
class DismissDetectedPlace
    implements UseCase<VisitFailure, Unit, DetectedPlace> {
  /// Creates the use case.
  const new(this._detections);

  final IDetectionRepository _detections;

  @override
  Future<Either<VisitFailure, Unit>> call(DetectedPlace place) =>
      _detections.remove(place);
}

/// Asks for location access, and says what the phone allowed. Never
/// fails: a refusal is an answer.
@injectable
class RequestLocationAccess
    implements UseCase<Never, LocationAccess, NoParams> {
  /// Creates the use case.
  const new(this._location);

  final ILocationSource _location;

  @override
  Future<Either<Never, LocationAccess>> call(NoParams params) async =>
      right(await _location.requestAccess());
}

/// Each new place found from the phone's location, as it is added to the
/// review list.
///
/// The stream shows the notice where the platform needs one. A place that
/// could not be saved is skipped. Never fails: a location that cannot be
/// read ends the stream.
@injectable
class WatchDetectedPlaces
    implements UseCase<Never, Stream<DetectedPlace>, LocationNotice> {
  /// Creates the use case.
  const new(this._location, this._detectPlace);

  final ILocationSource _location;
  final DetectPlace _detectPlace;

  @override
  Future<Either<Never, Stream<DetectedPlace>>> call(
    LocationNotice notice,
  ) async => right(
    _location
        .watch(notice)
        .asyncExpand(
          (point) => Stream.fromFuture(_detectPlace(point)).expand(
            (added) => added
                .getOrElse((_) => const None())
                .match(() => const <DetectedPlace>[], (place) => [place]),
          ),
        ),
  );
}

extension on IDetectionRepository {
  Future<Either<VisitFailure, Unit>> remove(DetectedPlace place) async =>
      switch (await pending()) {
        Left(value: final failure) => left(failure),
        Right(value: final pending) => await savePending([
          for (final waiting in pending)
            if (waiting.located.place != place.located.place) waiting,
        ]),
      };
}
