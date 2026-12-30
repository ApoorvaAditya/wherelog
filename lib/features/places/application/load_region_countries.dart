import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:wherelog/features/places/domain/failures/map_failure.dart';
import 'package:wherelog/features/places/domain/repositories/i_map_repository.dart';
import 'package:wherelog/features/places/domain/value_objects/country_code.dart';

/// Loads which countries have a map of their regions.
@injectable
class LoadRegionCountries
    implements UseCase<MapFailure, Set<CountryCode>, NoParams> {
  /// Creates the use case on top of [_repository].
  const new(this._repository);

  final IMapRepository _repository;

  @override
  Future<Either<MapFailure, Set<CountryCode>>> call(NoParams params) =>
      _repository.regionCountries();
}
