part of 'detection_bloc.dart';

/// The review list and its switch.
@freezed
sealed class DetectionState with _$DetectionState {
  /// Reading the switch and the list.
  const factory loading() = DetectionLoading;

  /// Finding places is [on]; [pending] wait for review. [access] is what the
  /// phone last allowed when it was asked, [failure] the last save that
  /// failed, and [log] the marks after the last confirmed place.
  const factory ready({
    required bool on,
    required List<DetectedPlace> pending,
    required Option<LocationAccess> access,
    required Option<VisitFailure> failure,
    required Option<PlaceLog> log,
  }) = DetectionReady;

  /// The list could not be read.
  const factory error(VisitFailure failure) = DetectionError;
}
