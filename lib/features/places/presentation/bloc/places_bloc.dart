import 'package:app_core/app_core.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:wherelog/features/places/application/clear_place.dart';
import 'package:wherelog/features/places/application/get_place_log.dart';
import 'package:wherelog/features/places/application/load_map.dart';
import 'package:wherelog/features/places/application/load_region_countries.dart';
import 'package:wherelog/features/places/application/mark_place.dart';
import 'package:wherelog/features/places/domain/entities/place_map.dart';
import 'package:wherelog/features/places/domain/entities/visit_record.dart';
import 'package:wherelog/features/places/domain/failures/map_failure.dart';
import 'package:wherelog/features/places/domain/failures/visit_failure.dart';
import 'package:wherelog/features/places/domain/services/place_log.dart';
import 'package:wherelog/features/places/domain/value_objects/country_code.dart';
import 'package:wherelog/features/places/domain/value_objects/map_view.dart';
import 'package:wherelog/features/places/domain/value_objects/place_ref.dart';
import 'package:wherelog/features/places/domain/value_objects/visit_level.dart';

part 'places_bloc.freezed.dart';
part 'places_event.dart';
part 'places_state.dart';

/// Shows one map of places with their levels, and marks and clears places.
///
/// A failed save keeps the map and the last good levels on screen and
/// reports the failure in [PlacesLoaded.saveFailure].
@injectable
class PlacesBloc extends Bloc<PlacesEvent, PlacesState> {
  /// Creates the bloc.
  new(
    this._loadMap,
    this._getPlaceLog,
    this._markPlace,
    this._clearPlace,
    this._loadRegionCountries,
  ) : super(const PlacesState.initial()) {
    on<PlacesEvent>(_onEvent, transformer: sequential());
  }

  /// The map shown first.
  static const MapView firstView = MapView.world;

  final LoadMap _loadMap;
  final GetPlaceLog _getPlaceLog;
  final MarkPlace _markPlace;
  final ClearPlace _clearPlace;
  final LoadRegionCountries _loadRegionCountries;

  Future<void> _onEvent(PlacesEvent event, Emitter<PlacesState> emit) =>
      switch (event) {
        PlacesStarted() => _load(firstView, emit),
        PlacesViewChanged(:final view) => _load(view, emit),
        PlacesRetried() => _load(_viewOf(state), emit),
        PlacesMarked(:final place, :final level) => _save(
          emit,
          () => _markPlace(
            MarkPlaceParams(
              place: place,
              level: level,
              date: const None(),
              source: VisitSource.manual,
            ),
          ),
        ),
        PlacesCleared(:final place) => _save(emit, () => _clearPlace(place)),
        PlacesLogChanged(:final log) => _save(
          emit,
          () => Future.syncValue(right(log)),
        ),
      };

  static MapView _viewOf(PlacesState state) => switch (state) {
    PlacesInitial() => firstView,
    PlacesLoading(:final view) ||
    PlacesLoaded(:final view) ||
    PlacesError(:final view) => view,
  };

  Future<void> _load(MapView view, Emitter<PlacesState> emit) async {
    emit(PlacesState.loading(view));
    final map = await _loadMap(view);
    final log = await _getPlaceLog(const NoParams());
    // Without the list, countries just offer no regions.
    final regionCountries = (await _loadRegionCountries(const NoParams()))
        .getOrElse((_) => const {});
    emit(switch ((map, log)) {
      (Left(value: final failure), _) => PlacesState.error(
        view,
        PlacesLoadFailure.map(failure),
      ),
      (_, Left(value: final failure)) => PlacesState.error(
        view,
        PlacesLoadFailure.visits(failure),
      ),
      (Right(value: final map), Right(value: final log)) => PlacesState.loaded(
        view: view,
        map: map,
        log: log,
        regionCountries: regionCountries,
        saveFailure: const None(),
      ),
    });
  }

  Future<void> _save(
    Emitter<PlacesState> emit,
    Future<Either<VisitFailure, PlaceLog>> Function() save,
  ) async {
    if (state case final PlacesLoaded loaded) {
      final result = await save();
      emit(
        result.match(
          (failure) => loaded.copyWith(saveFailure: Some(failure)),
          (log) => loaded.copyWith(log: log, saveFailure: const None()),
        ),
      );
    }
  }
}
