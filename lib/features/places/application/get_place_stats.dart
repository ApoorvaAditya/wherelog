import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:wherelog/features/places/application/get_place_log.dart';
import 'package:wherelog/features/places/domain/failures/visit_failure.dart';
import 'package:wherelog/features/places/domain/services/place_stats.dart';

/// Loads the saved records as the tallies of the stats screen.
@injectable
class GetPlaceStats
    implements UseCase<VisitFailure, List<PlaceTally>, NoParams> {
  /// Creates the use case on top of [_getPlaceLog].
  const new(this._getPlaceLog);

  final GetPlaceLog _getPlaceLog;

  @override
  Future<Either<VisitFailure, List<PlaceTally>>> call(NoParams params) async =>
      (await _getPlaceLog(params)).map(PlaceStats.of);
}
