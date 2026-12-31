import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'city_id.freezed.dart';

/// Always-valid id of a city: its positive GeoNames id (`4887398` is
/// Chicago).
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class CityId with _$CityId {
  const new _();

  const factory _internal(int value) = _CityId;

  /// Validates [input]: at least 1.
  static Either<ValueFailure<int>, CityId> create(int input) => input < 1
      ? left(ValueFailure.belowMinimum(failedValue: input, min: 1))
      : right(CityId._internal(input));
}
