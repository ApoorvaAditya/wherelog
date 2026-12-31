import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wherelog/features/places/domain/value_objects/country_code.dart';

part 'region_index_model.freezed.dart';
part 'region_index_model.g.dart';

/// The list of countries with a regions map, written by
/// `tool/data/build_regions.py`. Raw and unvalidated.
@freezed
abstract class RegionIndexModel with _$RegionIndexModel {
  /// Creates a model from raw fields.
  const factory({required List<String> countries}) = _RegionIndexModel;

  const new _();

  /// Decodes a model from JSON.
  factory fromJson(Map<String, dynamic> json) =>
      _$RegionIndexModelFromJson(json);

  /// The countries, or `None` when any code is invalid or is the US.
  Option<Set<CountryCode>> toDomain() => countries
      .traverseOption((code) => CountryCode.create(code).toOption())
      .filter((codes) => codes.every((code) => !code.isUs))
      .map((codes) => codes.toSet());
}
