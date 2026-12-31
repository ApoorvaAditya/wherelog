import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:wherelog/features/places/data/datasources/visit_local_data_source.dart';
import 'package:wherelog/features/places/data/models/visit_record_model.dart';
import 'package:wherelog/features/places/domain/entities/visit_record.dart';
import 'package:wherelog/features/places/domain/failures/visit_failure.dart';
import 'package:wherelog/features/places/domain/repositories/i_visit_repository.dart';

/// [IVisitRepository] backed by a [VisitLocalDataSource].
///
/// A record that cannot be read is skipped and reported, not allowed to hide
/// every other record; it is dropped on the next save.
@LazySingleton(as: IVisitRepository)
final class VisitRepositoryImpl implements IVisitRepository {
  /// Creates the repository.
  new(this._localDataSource, this._logger);

  final VisitLocalDataSource _localDataSource;
  final AppLogger _logger;

  @override
  Future<Either<VisitFailure, List<VisitRecord>>> getRecords() async =>
      (await _localDataSource.getRecords())
          .mapLeft((failure) {
            _logger.error('Failed to read visit records: $failure');
            return _failureOf(failure);
          })
          .map((stored) {
            final records = [
              for (final model in stored.models)
                if (model.toDomain() case Some(:final value)) value,
            ];
            final skipped =
                stored.unreadable + stored.models.length - records.length;
            if (skipped > 0) {
              _logger.warning(
                'Skipped unreadable visit records',
                fields: {'count': skipped},
              );
            }
            return records;
          });

  @override
  Future<Either<VisitFailure, Unit>> saveRecords(
    List<VisitRecord> records,
  ) async =>
      (await _localDataSource.saveRecords([
        for (final record in records) VisitRecordModel.fromDomain(record),
      ])).mapLeft((failure) {
        _logger.error('Failed to save visit records: $failure');
        return _failureOf(failure);
      });

  static VisitFailure _failureOf(StorageFailure failure) => switch (failure) {
    StorageUnavailable() => const VisitFailure.storage(),
    StorageCorrupted() => const VisitFailure.corruptedData(),
  };
}
