import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:wherelog/features/places/application/get_place_log.dart';
import 'package:wherelog/features/places/domain/failures/visit_failure.dart';
import 'package:wherelog/features/places/domain/services/place_milestones.dart';

/// Loads the saved records as the milestones they earn.
@injectable
class GetPlaceMilestones
    implements UseCase<VisitFailure, List<Milestone>, NoParams> {
  /// Creates the use case on top of [_getPlaceLog].
  const new(this._getPlaceLog);

  final GetPlaceLog _getPlaceLog;

  @override
  Future<Either<VisitFailure, List<Milestone>>> call(NoParams params) async =>
      (await _getPlaceLog(params)).map(PlaceMilestones.of);
}
