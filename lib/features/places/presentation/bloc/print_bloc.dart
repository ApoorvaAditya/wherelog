import 'package:app_core/app_core.dart';
import 'package:app_share/app_share.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:wherelog/features/places/application/get_place_log.dart';
import 'package:wherelog/features/places/application/load_map.dart';
import 'package:wherelog/features/places/application/share_print.dart';
import 'package:wherelog/features/places/domain/entities/place_map.dart';
import 'package:wherelog/features/places/domain/services/place_log.dart';
import 'package:wherelog/features/places/domain/value_objects/map_view.dart';
import 'package:wherelog/features/places/presentation/bloc/places_bloc.dart';

part 'print_bloc.freezed.dart';
part 'print_event.dart';
part 'print_state.dart';

/// Loads a map with the log for the print, and shares it.
@injectable
class PrintBloc extends Bloc<PrintEvent, PrintState> {
  /// Creates the bloc, starting on the world.
  new(this._loadMap, this._getPlaceLog, this._sharePrint)
    : super(const PrintState.loading(MapView.world)) {
    on<PrintShown>(_onShown, transformer: restartable());
    on<PrintShared>(_onShared, transformer: droppable());
  }

  final LoadMap _loadMap;
  final GetPlaceLog _getPlaceLog;
  final SharePrint _sharePrint;

  Future<void> _onShown(PrintShown event, Emitter<PrintState> emit) async {
    emit(PrintState.loading(event.view));
    final map = await _loadMap(event.view);
    final log = await _getPlaceLog(const NoParams());
    emit(
      map.match(
        (failure) =>
            PrintState.error(event.view, PlacesLoadFailure.map(failure)),
        (map) => log.match(
          (failure) =>
              PrintState.error(event.view, PlacesLoadFailure.visits(failure)),
          (log) => PrintState.loaded(
            view: event.view,
            map: map,
            log: log,
            shareFailure: const None(),
          ),
        ),
      ),
    );
  }

  Future<void> _onShared(PrintShared event, Emitter<PrintState> emit) async {
    const unavailable = Some<ShareFailure>(ShareFailure.unavailable());
    final failure = await event.image.match(
      () => Future.syncValue(unavailable),
      (image) async =>
          (await _sharePrint(SharePrintParams(image, event.anchor)))
              .swap()
              .toOption(),
    );
    final now = state;
    if (now is PrintLoaded) emit(now.copyWith(shareFailure: failure));
  }
}
