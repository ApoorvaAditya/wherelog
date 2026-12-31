import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:wherelog/features/places/domain/failures/visit_failure.dart';
import 'package:wherelog/features/places/domain/repositories/i_visit_repository.dart';
import 'package:wherelog/features/places/domain/services/place_log.dart';

/// Loads every saved record as a [PlaceLog].
@injectable
class GetPlaceLog implements UseCase<VisitFailure, PlaceLog, NoParams> {
  /// Creates the use case on top of [_repository].
  const new(this._repository);

  final IVisitRepository _repository;

  @override
  Future<Either<VisitFailure, PlaceLog>> call(NoParams params) async =>
      (await _repository.getRecords()).map(PlaceLog.of);
}
