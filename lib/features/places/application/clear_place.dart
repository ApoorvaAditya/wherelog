import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:wherelog/features/places/application/update_records.dart';
import 'package:wherelog/features/places/domain/failures/visit_failure.dart';
import 'package:wherelog/features/places/domain/repositories/i_visit_repository.dart';
import 'package:wherelog/features/places/domain/services/place_log.dart';
import 'package:wherelog/features/places/domain/value_objects/place_ref.dart';

/// Clears every record of a place, keeping each as removed so the clear
/// syncs. Places inside it keep theirs, so it may still show a level rolled
/// up from them.
@injectable
class ClearPlace implements UseCase<VisitFailure, PlaceLog, PlaceRef> {
  /// Creates the use case on top of [_repository].
  const new(this._repository, this._clock);

  final IVisitRepository _repository;
  final Clock _clock;

  @override
  Future<Either<VisitFailure, PlaceLog>> call(PlaceRef place) => updateRecords(
    _repository,
    (records) => [
      for (final record in records)
        if (record.place == place && !record.removed)
          record.copyWith(removed: true, updatedAt: _clock.now())
        else
          record,
    ],
  );
}
