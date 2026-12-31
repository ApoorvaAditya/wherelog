import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wherelog/features/places/domain/value_objects/country_code.dart';

part 'region_code.freezed.dart';

/// Always-valid ISO 3166-2 code of a first-level region of a country other
/// than the US (`CA-ON` is Ontario).
///
/// US states are `UsStateFips` instead, so a US region cannot be written.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class RegionCode with _$RegionCode {
  const new _();

  const factory _internal({
    required CountryCode country,
    required String value,
  }) = _RegionCode;

  static final RegExp _pattern = RegExp(r'^([A-Z]{2})-[A-Z0-9]{1,3}$');

  /// Validates [input]: a country code, a hyphen and one to three upper-case
  /// letters or digits, for any country but the US.
  static Either<ValueFailure<String>, RegionCode> create(String input) =>
      Option.fromNullable(_pattern.firstMatch(input)?.group(1))
          .flatMap((prefix) => CountryCode.create(prefix).toOption())
          .filter((country) => !country.isUs)
          .map(
            (country) => RegionCode._internal(country: country, value: input),
          )
          .toEither(() => ValueFailure.invalidFormat(failedValue: input));
}
