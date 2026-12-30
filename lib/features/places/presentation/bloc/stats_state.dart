part of 'stats_bloc.dart';

/// What the stats screen shows.
@freezed
sealed class StatsState with _$StatsState {
  /// Loading the saved places.
  const factory loading() = StatsLoading;

  /// The tallies to show.
  const factory loaded(List<PlaceTally> tallies) = StatsLoaded;

  /// The saved places could not be read.
  const factory error(VisitFailure failure) = StatsError;
}
