part of 'stats_bloc.dart';

/// What can happen on the stats screen.
@freezed
sealed class StatsEvent with _$StatsEvent {
  /// The screen opened, or loading failed and the user asked to try again.
  const factory requested() = StatsRequested;
}
