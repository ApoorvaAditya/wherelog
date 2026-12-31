import 'package:app_core/app_core.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:wherelog/features/places/application/get_place_stats.dart';
import 'package:wherelog/features/places/domain/failures/visit_failure.dart';
import 'package:wherelog/features/places/domain/services/place_stats.dart';

part 'stats_bloc.freezed.dart';
part 'stats_event.dart';
part 'stats_state.dart';

/// Loads the tallies of the stats screen.
@injectable
class StatsBloc extends Bloc<StatsEvent, StatsState> {
  /// Creates the bloc.
  new(this._getPlaceStats) : super(const StatsState.loading()) {
    on<StatsEvent>(_onEvent, transformer: droppable());
  }

  final GetPlaceStats _getPlaceStats;

  Future<void> _onEvent(StatsEvent event, Emitter<StatsState> emit) async {
    emit(const StatsState.loading());
    final result = await _getPlaceStats(const NoParams());
    emit(result.fold(StatsState.error, StatsState.loaded));
  }
}
