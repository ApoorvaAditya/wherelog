import 'package:app_core/app_core.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:wherelog/features/places/application/get_place_milestones.dart';
import 'package:wherelog/features/places/domain/failures/visit_failure.dart';
import 'package:wherelog/features/places/domain/services/place_milestones.dart';

part 'milestones_bloc.freezed.dart';
part 'milestones_event.dart';
part 'milestones_state.dart';

/// Loads the milestones of the saved places.
@injectable
class MilestonesBloc extends Bloc<MilestonesEvent, MilestonesState> {
  /// Creates the bloc.
  new(this._getPlaceMilestones) : super(const MilestonesState.loading()) {
    on<MilestonesEvent>(_onEvent, transformer: droppable());
  }

  final GetPlaceMilestones _getPlaceMilestones;

  Future<void> _onEvent(
    MilestonesEvent event,
    Emitter<MilestonesState> emit,
  ) async {
    emit(const MilestonesState.loading());
    final result = await _getPlaceMilestones(const NoParams());
    emit(result.fold(MilestonesState.error, MilestonesState.loaded));
  }
}
