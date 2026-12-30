part of 'milestones_bloc.dart';

/// What the milestones screen shows.
@freezed
sealed class MilestonesState with _$MilestonesState {
  /// Loading the saved places.
  const factory loading() = MilestonesLoading;

  /// The milestones to show.
  const factory loaded(List<Milestone> milestones) = MilestonesLoaded;

  /// The saved places could not be read.
  const factory error(VisitFailure failure) = MilestonesError;
}
