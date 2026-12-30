import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wherelog/features/places/domain/value_objects/place_ref.dart';
import 'package:wherelog/features/places/domain/value_objects/visit_level.dart';

part 'visit_record.freezed.dart';

/// Where a [VisitRecord] came from.
enum VisitSource {
  /// Marked by hand (map tap or search).
  manual,

  /// Detected from the phone's location and then confirmed by hand.
  detected,
}

/// One time someone was in a [place], at a [level].
///
/// A place can have many records (a visit log); what it shows is the highest
/// level among them (see `PlaceLog`). For now the app keeps one per place.
@freezed
abstract class VisitRecord with _$VisitRecord {
  /// Creates a record from already-validated parts.
  const factory({
    required UniqueId id,
    required PlaceRef place,
    required VisitLevel level,
    required Option<CalendarDate> date,
    required VisitSource source,

    /// When the record last changed, for "latest edit wins" sync.
    required DateTime updatedAt,

    /// The mark was cleared. Kept, rather than deleted, so that a clear
    /// syncs to other devices like any other edit.
    @Default(false) bool removed,
  }) = _VisitRecord;
}
