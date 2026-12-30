import 'package:flutter/services.dart' show AssetBundle;
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';
import 'package:wherelog/features/places/domain/value_objects/map_view.dart';

/// Reads the bundled map files. Never throws.
abstract interface class MapAssetSource {
  /// The text of [view]'s file, or `None` when it cannot be read.
  @useResult
  Future<Option<String>> read(MapView view);

  /// The text of the file that lists the countries with a regions map, or
  /// `None` when it cannot be read.
  @useResult
  Future<Option<String>> readRegionIndex();
}

/// [MapAssetSource] on top of the app's [AssetBundle].
@LazySingleton(as: MapAssetSource)
final class BundleMapAssetSource implements MapAssetSource {
  /// Creates the source on top of [_bundle].
  new(this._bundle);

  final AssetBundle _bundle;

  /// The asset path of each map. Pinned by tests: `tool/data/build_maps.py`
  /// writes these files.
  static String pathOf(MapView view) => switch (view) {
    WorldView() => 'assets/maps/world.json',
    UsStatesView() => 'assets/maps/us_states.json',
    UsCountiesView() => 'assets/maps/us_counties.json',
    RegionsView(:final country) => 'assets/maps/regions/${country.value}.json',
    CitiesView() => 'assets/maps/cities.json',
  };

  /// The asset path of the list of countries with a regions map, written by
  /// `tool/data/build_regions.py`.
  static const String regionIndexPath = 'assets/maps/regions/index.json';

  @override
  Future<Option<String>> read(MapView view) => _readAsset(pathOf(view));

  @override
  Future<Option<String>> readRegionIndex() => _readAsset(regionIndexPath);

  Future<Option<String>> _readAsset(String path) =>
      TaskOption.tryCatch(() => _bundle.loadString(path)).run();
}
