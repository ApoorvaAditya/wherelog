import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:wherelog/features/places/data/datasources/map_asset_source.dart';
import 'package:wherelog/features/places/data/models/place_map_model.dart';
import 'package:wherelog/features/places/domain/entities/place_map.dart';
import 'package:wherelog/features/places/domain/failures/map_failure.dart';
import 'package:wherelog/features/places/domain/repositories/i_map_repository.dart';
import 'package:wherelog/features/places/domain/value_objects/map_view.dart';

/// [IMapRepository] reading the bundled files once and keeping each map.
@LazySingleton(as: IMapRepository)
final class MapRepositoryImpl implements IMapRepository {
  /// Creates the repository.
  new(this._source, this._logger);

  final MapAssetSource _source;
  final AppLogger _logger;
  final Map<MapView, PlaceMap> _loaded = {};

  @override
  Future<Either<MapFailure, PlaceMap>> load(MapView view) async {
    if (_loaded[view] case final PlaceMap map) return right(map);
    final map = (await _source.read(view)).flatMap(
      (raw) => decodeJsonModel(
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
