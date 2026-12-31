import 'package:fpdart/fpdart.dart';
import 'package:meta/meta.dart';
import 'package:wherelog/features/places/domain/entities/visit_record.dart';
import 'package:wherelog/features/places/domain/failures/visit_failure.dart';

/// Persistence contract for visit records. Never throws: every error is a
/// [VisitFailure].
abstract interface class IVisitRepository {
  /// Every saved record; empty when nothing is saved yet.
  @useResult
  Future<Either<VisitFailure, List<VisitRecord>>> getRecords();

  /// Replaces every saved record with [records].
  @useResult
  Future<Either<VisitFailure, Unit>> saveRecords(List<VisitRecord> records);
}
