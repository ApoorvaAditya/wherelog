import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wherelog/features/places/data/models/place_ref_codec.dart';
import 'package:wherelog/features/places/domain/entities/visit_record.dart';
import 'package:wherelog/features/places/domain/value_objects/visit_level.dart';

part 'visit_record_model.freezed.dart';
part 'visit_record_model.g.dart';

/// Storage representation of a [VisitRecord].
///
/// Holds raw, unvalidated data; [toDomain] validates it. The wire forms of
/// the levels and sources are spelled out and pinned by tests, so renaming an
/// enum value never changes what is on disk.
@freezed
abstract class VisitRecordModel with _$VisitRecordModel {
  /// Creates a model from raw fields.
  const factory({
    required String id,
    required String place,
    required String level,
    required String source,
    required String updatedAt,
    String? date,
    bool? removed,
  }) = _VisitRecordModel;

  const new _();

  /// Builds a model from a domain [record]. Cannot fail.
  factory fromDomain(VisitRecord record) => VisitRecordModel(
    id: record.id.value,
    place: PlaceRefCodec.encode(record.place),
    level: levelCode(record.level),
    source: sourceCode(record.source),
    updatedAt: record.updatedAt.toUtc().toIso8601String(),
    date: record.date.map((date) => date.iso).toNullable(),
    removed: record.removed ? true : null,
  );

  /// Decodes a model from JSON.
  factory fromJson(Map<String, dynamic> json) =>
      _$VisitRecordModelFromJson(json);

  /// The stored form of [level].
  static String levelCode(VisitLevel level) => switch (level) {
    VisitLevel.airportOnly => 'airport_only',
    VisitLevel.passedThrough => 'passed_through',
    VisitLevel.visited => 'visited',
    VisitLevel.stayedOvernight => 'stayed_overnight',
    VisitLevel.lived => 'lived',
  };

  /// The stored form of [source].
  static String sourceCode(VisitSource source) => switch (source) {
    VisitSource.manual => 'manual',
    VisitSource.detected => 'detected',
  };

  static Option<T> _fromCode<T>(
    List<T> values,
    String Function(T) code,
    String raw,
  ) => Option.fromNullable(
    values.where((value) => code(value) == raw).firstOrNull,
  );

  /// Validates the raw data. `None` when any field is invalid.
  Option<VisitRecord> toDomain() {
    final parsedDate = switch (date) {
      final String iso => CalendarDate.parse(
        iso,
      ).toOption().map<Option<CalendarDate>>(Some.new),
      null => const Some<Option<CalendarDate>>(None()),
    };
    return UniqueId.create(id).toOption().flatMap(
      (id) => PlaceRefCodec.decode(place).flatMap(
        (place) => _fromCode(VisitLevel.values, levelCode, level).flatMap(
          (level) => _fromCode(VisitSource.values, sourceCode, source).flatMap(
            (source) =>
                Option.fromNullable(DateTime.tryParse(updatedAt))
                    .filter((time) => time.isUtc)
                    .flatMap(
                      (updatedAt) => parsedDate.map(
                        (date) => VisitRecord(
                          id: id,
                          place: place,
                          level: level,
                          date: date,
                          source: source,
                          updatedAt: updatedAt,
                          removed: removed ?? false,
                        ),
                      ),
                    ),
          ),
        ),
      ),
    );
  }
}
