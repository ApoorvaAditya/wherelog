import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wherelog/features/places/domain/failures/visit_failure.dart';

part 'sync_failure.freezed.dart';

/// Why the marks could not be synced.
@freezed
sealed class SyncFailure with _$SyncFailure {
  /// Nobody is signed in, so there is nothing to sync with.
  const factory notSignedIn() = SyncNotSignedIn;

  /// The sync server could not be reached; try again later.
  const factory unavailable() = SyncUnavailable;

  /// The server refused the request (an expired sign-in, or bad data).
  const factory rejected() = SyncRejected;

  /// The marks on this device could not be read or saved.
  const factory storage(VisitFailure failure) = SyncStorageFailure;
}
