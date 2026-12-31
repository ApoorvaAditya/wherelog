import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:wherelog/features/places/application/update_records.dart';
import 'package:wherelog/features/places/domain/entities/visit_record.dart';
import 'package:wherelog/features/places/domain/failures/visit_failure.dart';
import 'package:wherelog/features/places/domain/repositories/i_visit_repository.dart';
import 'package:wherelog/features/places/domain/services/place_log.dart';
import 'package:wherelog/features/places/domain/value_objects/place_ref.dart';
import 'package:wherelog/features/places/domain/value_objects/visit_level.dart';

part 'mark_place.freezed.dart';

/// What to mark: a [place] at a [level], on an optional [date].
@freezed
abstract class MarkPlaceParams with _$MarkPlaceParams {
  /// Creates the parameters.
  const factory({
    required PlaceRef place,
    required VisitLevel level,
    required Option<CalendarDate> date,
    required VisitSource source,
  }) = _MarkPlaceParams;
}

/// Sets the one mark of a place: replaces any record it has with one at the
/// new level. The record keeps its id, so sync sees an edit, not a new visit.
@injectable
class MarkPlace implements UseCase<VisitFailure, PlaceLog, MarkPlaceParams> {
  /// Creates the use case.
  const new(this._repository, this._clock, this._ids);

  final IVisitRepository _repository;
  final Clock _clock;
  final IdGenerator _ids;

  @override
  Future<Either<VisitFailure, PlaceLog>> call(MarkPlaceParams params) =>
      updateRecords(_repository, (records) {
        final existing = records.where((r) => r.place == params.place);
        final record = VisitRecord(
          id: existing.isEmpty ? _ids.next() : existing.first.id,
          place: params.place,
          level: params.level,
          date: params.date,
          source: params.source,
          updatedAt: _clock.now(),
        );
        return [...records.where((r) => r.place != params.place), record];
      });
}
