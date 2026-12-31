import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'country_code.freezed.dart';

/// Always-valid ISO 3166-1 alpha-2 country code, in upper case (`FR`).
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class CountryCode with _$CountryCode {
  const new _();

  const factory _internal(String value) = _CountryCode;

  /// The United States, the parent of every US state.
  static const CountryCode us = CountryCode._internal('US');

  static final RegExp _pattern = RegExp(r'^[A-Z]{2}$');

  /// Validates [input]: two upper-case letters.
  static Either<ValueFailure<String>, CountryCode> create(String input) =>
      _pattern.hasMatch(input)
      ? right(CountryCode._internal(input))
      : left(ValueFailure.invalidFormat(failedValue: input));

  /// Whether this is the United States.
  bool get isUs => this == us;
}
