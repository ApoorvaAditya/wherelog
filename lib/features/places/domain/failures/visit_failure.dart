import 'package:freezed_annotation/freezed_annotation.dart';

part 'visit_failure.freezed.dart';

/// Every way reading or changing visit records can fail.
@freezed
sealed class VisitFailure with _$VisitFailure {
  /// Local storage could not be read or written.
  const factory storage() = VisitStorageFailure;

  /// Stored data exists but cannot be read at all.
  const factory corruptedData() = VisitCorruptedDataFailure;
}
