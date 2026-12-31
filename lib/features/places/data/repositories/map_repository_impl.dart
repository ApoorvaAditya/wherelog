import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:wherelog/features/places/data/datasources/map_asset_source.dart';
import 'package:wherelog/features/places/data/models/city_list_model.dart';
import 'package:wherelog/features/places/data/models/place_map_model.dart';
import 'package:wherelog/features/places/data/models/region_index_model.dart';
import 'package:wherelog/features/places/domain/entities/place_map.dart';
import 'package:wherelog/features/places/domain/failures/map_failure.dart';
import 'package:wherelog/features/places/domain/repositories/i_map_repository.dart';
import 'package:wherelog/features/places/domain/value_objects/country_code.dart';
import 'package:wherelog/features/places/domain/value_objects/map_view.dart';

/// [IMapRepository] reading the bundled files once and keeping each map.
@LazySingleton(as: IMapRepository)
final class MapRepositoryImpl implements IMapRepository {
  /// Creates the repository.
  new(this._source, this._logger);

  final MapAssetSource _source;
  final AppLogger _logger;
  final Map<MapView, PlaceMap> _loaded = {};
  Option<Set<CountryCode>> _regionCountries = const None();

  @override
  Future<Either<MapFailure, Set<CountryCode>>> regionCountries() async {
    if (_regionCountries case Some(:final value)) return right(value);
    final countries = (await _source.readRegionIndex()).flatMap(
      (raw) => decodeJsonModel(
        raw,
        RegionIndexModel.fromJson,
      ).flatMap((model) => model.toDomain()),
    );
    return countries.match<Either<MapFailure, Set<CountryCode>>>(
      () {
        _logger.error('Region index is unreadable');
        return left(const MapFailure.unreadable());
      },
      (countries) {
        _regionCountries = Some(countries);
        return right(countries);
      },
    );
  }

  @override
  Future<Either<MapFailure, PlaceMap>> load(MapView view) async {
    if (_loaded[view] case final PlaceMap map) return right(map);
    final map = (await _source.read(view)).flatMap(
      (raw) => view == MapView.cities
          ? decodeJsonModel(
              raw,
              CityListModel.fromJson,
            ).flatMap((model) => model.toDomain())
          : decodeJsonModel(
              raw,
              PlaceMapModel.fromJson,
            ).flatMap((model) => model.toDomain(view)),
    );
    return map.match<Either<MapFailure, PlaceMap>>(
      () {
        _logger.error('Map data is unreadable', fields: {'view': view.name});
        return left(const MapFailure.unreadable());
      },
      (map) {
        _loaded[view] = map;
        return right(map);
      },
    );
  }
}
