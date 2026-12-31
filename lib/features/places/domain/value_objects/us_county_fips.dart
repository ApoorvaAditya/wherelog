import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wherelog/features/places/domain/value_objects/us_state_fips.dart';

part 'us_county_fips.freezed.dart';

/// Always-valid five-digit FIPS code of a US county: the state's two digits,
/// then the county's three (`17031` is Cook County, Illinois).
///
/// The state is part of the code, so a county cannot be given to the wrong
/// state.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class UsCountyFips with _$UsCountyFips {
  const new _();

  const factory _internal({required UsStateFips state, required String value}) =
      _UsCountyFips;

  static final RegExp _pattern = RegExp(r'^\d{5}$');

  /// Validates [input]: five digits, whose first two are a valid state and
  /// whose last three are not `000`.
  static Either<ValueFailure<String>, UsCountyFips> create(String input) {
    final invalid = left<ValueFailure<String>, UsCountyFips>(
      ValueFailure.invalidFormat(failedValue: input),
    );
    if (!_pattern.hasMatch(input) || input.endsWith('000')) return invalid;
    return UsStateFips.create(input.substring(0, 2)).match(
      (_) => invalid,
      (state) => right(UsCountyFips._internal(state: state, value: input)),
    );
  }
}
