import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wherelog/features/places/data/models/visit_record_model.dart';

part 'visit_local_data_source.freezed.dart';

/// What was read from the store: the [models] that could be decoded and how
/// many entries could not ([unreadable]).
@freezed
abstract class StoredVisitRecords with _$StoredVisitRecords {
  /// Creates the result of a read.
  const factory({
    required List<VisitRecordModel> models,
    required int unreadable,
  }) = _StoredVisitRecords;
}

/// Local storage contract for visit records. Never throws: every problem is
/// a [StorageFailure].
abstract interface class VisitLocalDataSource {
  /// The stored records: empty when nothing is stored, or
  /// `StorageFailure.corrupted` when the store holds something that is not a
  /// list of records at all.
  @useResult
  Future<Either<StorageFailure, StoredVisitRecords>> getRecords();

  /// Replaces every stored record with [models].
  @useResult
  Future<Either<StorageFailure, Unit>> saveRecords(
    List<VisitRecordModel> models,
  );
}
