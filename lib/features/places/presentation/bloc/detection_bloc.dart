import 'package:app_core/app_core.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:wherelog/features/places/application/detection_use_cases.dart';
import 'package:wherelog/features/places/domain/entities/detected_place.dart';
import 'package:wherelog/features/places/domain/failures/visit_failure.dart';
import 'package:wherelog/features/places/domain/repositories/i_location_source.dart';
import 'package:wherelog/features/places/domain/services/place_log.dart';
import 'package:wherelog/features/places/domain/value_objects/visit_level.dart';

part 'detection_bloc.freezed.dart';
part 'detection_event.dart';
part 'detection_state.dart';

/// Finds places from the phone's location while it is on, and keeps the
/// list of places waiting to be confirmed or dismissed.
@injectable
class DetectionBloc extends Bloc<DetectionEvent, DetectionState> {
  /// Creates the bloc.
  new(
    this._getDetection,
    this._setDetecting,
    this._requestAccess,
    this._watchPlaces,
    this._confirm,
    this._dismiss,
  ) : super(const DetectionState.loading()) {
    on<DetectionWatched>(_onWatched, transformer: restartable());
    on<DetectionEvent>(_onEvent, transformer: sequential());
  }

  final GetDetection _getDetection;
  final SetDetecting _setDetecting;
  final RequestLocationAccess _requestAccess;
  final WatchDetectedPlaces _watchPlaces;
  final ConfirmDetectedPlace _confirm;
  final DismissDetectedPlace _dismiss;

  Future<void> _onEvent(DetectionEvent event, Emitter<DetectionState> emit) =>
      switch (event) {
        DetectionStarted(:final notice) => _start(notice, emit),
        DetectionTurnedOn(:final notice) => _turnOn(notice, emit),
        DetectionTurnedOff() => _turnOff(emit),
        DetectionConfirmed(:final place, :final level) => _remove(
          place,
          emit,
          () async =>
              (await _confirm(ConfirmDetectedPlaceParams(place, level)))
                  .map(Some.new),
        ),
        DetectionDismissed(:final place) => _remove(
          place,
          emit,
          () async =>
              (await _dismiss(place))
                  .map<Option<PlaceLog>>((_) => const None()),
        ),
        // Handled on its own, so that a new one stops the last.
        DetectionWatched() => Future.syncValue(null),
      };

  Future<void> _start(
    LocationNotice notice,
    Emitter<DetectionState> emit,
  ) async {
    final detection = await _getDetection(const NoParams());
    emit(
      detection.match(
        DetectionState.error,
        (detection) => DetectionState.ready(
          on: detection.on,
          pending: detection.pending,
          access: const None(),
          failure: const None(),
          log: const None(),
        ),
      ),
    );
    if (detection case Right(value: Detection(on: true))) {
      add(DetectionEvent.watched(Some(notice)));
    }
  }

  Future<void> _turnOn(
    LocationNotice notice,
    Emitter<DetectionState> emit,
  ) async {
    final access = (await _requestAccess(const NoParams())).getOrElse(identity);
    final allowed = switch (access) {
      LocationAccess.always || LocationAccess.whileOpen => true,
      LocationAccess.denied ||
      LocationAccess.deniedForever ||
      LocationAccess.unavailable => false,
    };
    final saved = allowed
        ? await _setDetecting(true)
        : right<VisitFailure, Unit>(unit);
    if (state case final DetectionReady ready) {
      emit(
        saved.match(
          (failure) =>
              ready.copyWith(access: Some(access), failure: Some(failure)),
          (_) => ready.copyWith(
            on: allowed,
            access: Some(access),
            failure: const None(),
          ),
        ),
      );
    }
    if (allowed && saved.isRight()) add(DetectionEvent.watched(Some(notice)));
  }

  Future<void> _turnOff(Emitter<DetectionState> emit) async {
    add(const DetectionEvent.watched(None()));
    final saved = await _setDetecting(false);
    if (state case final DetectionReady ready) {
      emit(
        saved.match(
          (failure) => ready.copyWith(on: false, failure: Some(failure)),
          (_) => ready.copyWith(on: false, failure: const None()),
        ),
      );
    }
  }

  Future<void> _remove(
    DetectedPlace place,
    Emitter<DetectionState> emit,
    Future<Either<VisitFailure, Option<PlaceLog>>> Function() save,
  ) async {
    if (state case DetectionReady()) {
      final result = await save();
      if (state case final DetectionReady ready) {
        emit(
          result.match(
            (failure) => ready.copyWith(failure: Some(failure)),
            (log) => ready.copyWith(
              pending: [
                for (final waiting in ready.pending)
                  if (waiting.located.place != place.located.place) waiting,
              ],
              failure: const None(),
              log: log.alt(() => ready.log),
            ),
          ),
        );
      }
    }
  }

  Future<void> _onWatched(
    DetectionWatched event,
    Emitter<DetectionState> emit,
  ) async {
    if (event.notice case Some(value: final notice)) {
      final places = (await _watchPlaces(notice)).getOrElse(identity);
      await emit.forEach<DetectedPlace>(
        places,
        onData: (place) => switch (state) {
          final DetectionReady ready when ready.on => ready.copyWith(
            pending: [...ready.pending, place],
          ),
          final other => other,
        },
      );
    }
  }
}
