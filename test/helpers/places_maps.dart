import 'dart:io';

import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:wherelog/features/places/data/datasources/map_asset_source.dart';
import 'package:wherelog/features/places/data/models/city_list_model.dart';
import 'package:wherelog/features/places/data/models/place_map_model.dart';
import 'package:wherelog/features/places/domain/entities/place_map.dart';
import 'package:wherelog/features/places/domain/value_objects/map_view.dart';

/// The map the app ships for [view], read from disk as the scripts in
/// `tool/data/` wrote it.
PlaceMap bundledMap(MapView view) {
  final raw = File(BundleMapAssetSource.pathOf(view)).readAsStringSync();
  final map = switch (view) {
    CitiesView() => decodeJsonModel(
      raw,
      CityListModel.fromJson,
    ).flatMap((model) => model.toDomain()),
    _ => decodeJsonModel(
      raw,
      PlaceMapModel.fromJson,
    ).flatMap((model) => model.toDomain(view)),
  };
  return map.getOrElse(() => fail('$view does not decode'));
}
