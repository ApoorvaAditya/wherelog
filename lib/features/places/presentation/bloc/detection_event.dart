part of 'detection_bloc.dart';

/// What the review list and its switch ask for.
@freezed
sealed class DetectionEvent with _$DetectionEvent {
  /// Read the switch and the waiting places, and start finding places if
  /// the switch is on, showing [notice] where the platform needs one.
  const factory started(LocationNotice notice) = DetectionStarted;

  /// Ask for location access and, if given, start finding places.
  const factory turnedOn(LocationNotice notice) = DetectionTurnedOn;

  /// Stop finding places.
  const factory turnedOff() = DetectionTurnedOff;

  /// Mark [place] at [level] and take it off the list.
  const factory confirmed(DetectedPlace place, VisitLevel level) =
      DetectionConfirmed;

  /// Take [place] off the list without marking it.
  const factory dismissed(DetectedPlace place) = DetectionDismissed;

  /// Start (with a notice) or stop reading the location.
  const factory watched(Option<LocationNotice> notice) = DetectionWatched;
}
