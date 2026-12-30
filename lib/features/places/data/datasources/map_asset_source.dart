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
    MapView.world => 'assets/maps/world.json',
    MapView.usStates => 'assets/maps/us_states.json',
    MapView.usCounties => 'assets/maps/us_counties.json',
  };

  @override
  Future<Option<String>> read(MapView view) =>
      TaskOption.tryCatch(() => _bundle.loadString(pathOf(view))).run();
}
