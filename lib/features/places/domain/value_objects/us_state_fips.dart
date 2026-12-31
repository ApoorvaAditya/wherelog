import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'us_state_fips.freezed.dart';

/// Always-valid two-digit FIPS code of a US state, DC or territory (`17` is
/// Illinois).
///
/// Only the shape is checked here; whether a code names a real state is up
/// to the bundled map data.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class UsStateFips with _$UsStateFips {
  const new _();

  const factory _internal(String value) = _UsStateFips;

  static final RegExp _pattern = RegExp(r'^(?!00)\d{2}$');

  /// Validates [input]: two digits, not `00`.
  static Either<ValueFailure<String>, UsStateFips> create(String input) =>
      _pattern.hasMatch(input)
      ? right(UsStateFips._internal(input))
      : left(ValueFailure.invalidFormat(failedValue: input));
}
