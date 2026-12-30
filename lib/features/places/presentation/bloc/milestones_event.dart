part of 'milestones_bloc.dart';

/// What can happen on the milestones screen.
@freezed
sealed class MilestonesEvent with _$MilestonesEvent {
  /// The screen opened, or loading failed and the user asked to try again.
  const factory requested() = MilestonesRequested;
}
