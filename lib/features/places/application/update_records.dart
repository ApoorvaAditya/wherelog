import 'package:fpdart/fpdart.dart';
import 'package:wherelog/features/places/domain/entities/visit_record.dart';
import 'package:wherelog/features/places/domain/failures/visit_failure.dart';
import 'package:wherelog/features/places/domain/repositories/i_visit_repository.dart';
import 'package:wherelog/features/places/domain/services/place_log.dart';

/// Loads the records, applies [transform], saves the result and returns its
/// [PlaceLog].
///
/// Short-circuits on the first failure; never throws.
Future<Either<VisitFailure, PlaceLog>> updateRecords(
  IVisitRepository repository,
  List<VisitRecord> Function(List<VisitRecord> records) transform,
) => TaskEither<VisitFailure, List<VisitRecord>>(repository.getRecords)
    .map(transform)
    .flatMap(
      (updated) =>
          TaskEither<VisitFailure, Unit>(() => repository.saveRecords(updated))
              .map((_) => PlaceLog.of(updated)),
    )
    .run();
