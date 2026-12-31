import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wherelog/features/places/data/models/place_ref_codec.dart';
import 'package:wherelog/features/places/domain/entities/detected_place.dart';
import 'package:wherelog/features/places/domain/entities/place_map.dart';

part 'detected_place_model.freezed.dart';
part 'detected_place_model.g.dart';

/// A place waiting for review, as stored. Raw and unvalidated.
@freezed
abstract class DetectedPlaceModel with _$DetectedPlaceModel {
  /// Creates a model from raw fields.
  const factory({
    required String place,
    required String en,
    required String es,
    required String seenAt,
    String? whereEn,
    String? whereEs,
  }) = _DetectedPlaceModel;

  const new _();

  /// Stores [detected].
  factory fromDomain(DetectedPlace detected) => DetectedPlaceModel(
    place: PlaceRefCodec.encode(detected.located.place),
    en: detected.located.name.en,
    es: detected.located.name.es,
    seenAt: detected.seenAt.toUtc().toIso8601String(),
    whereEn: detected.located.where.map((where) => where.en).toNullable(),
    whereEs: detected.located.where.map((where) => where.es).toNullable(),
  );

  /// Decodes a model from JSON.
  factory fromJson(Map<String, dynamic> json) =>
      _$DetectedPlaceModelFromJson(json);

  /// The place, or `None` when a field does not parse.
  Option<DetectedPlace> toDomain() => PlaceRefCodec.decode(place).flatMap(
    (place) =>
        Option.fromNullable(DateTime.tryParse(seenAt))
            .filter((time) => time.isUtc)
            .map(
              (seenAt) => DetectedPlace(
                LocatedPlace(
                  place: place,
                  name: PlaceName(en: en, es: es),
                  where: switch ((whereEn, whereEs)) {
                    (final String en, final String es) => Some(
                      PlaceName(en: en, es: es),
                    ),
                    _ => const None(),
                  },
                ),
                seenAt,
              ),
            ),
  );
}
