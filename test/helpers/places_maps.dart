import 'dart:io';

import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:wherelog/features/places/data/datasources/map_asset_source.dart';
import 'package:wherelog/features/places/data/models/place_map_model.dart';
import 'package:wherelog/features/places/domain/entities/place_map.dart';
import 'package:wherelog/features/places/domain/value_objects/map_view.dart';

/// The map the app ships for [view], read from disk as
/// `tool/data/build_maps.py` wrote it.
PlaceMap bundledMap(MapView view) {
  final raw = File(BundleMapAssetSource.pathOf(view)).readAsStringSync();
  return decodeJsonModel(raw, PlaceMapModel.fromJson)
      .flatMap((model) => model.toDomain(view))
      .getOrElse(() => fail('$view does not decode'));
}
