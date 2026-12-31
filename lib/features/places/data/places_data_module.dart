import 'package:app_core/app_core.dart';
import 'package:flutter/services.dart' show AssetBundle, rootBundle;
import 'package:injectable/injectable.dart';
import 'package:wherelog/infrastructure/storage/app_storage_namespace.dart';

/// DI name of the places feature's [KeyValueStorage] (the store itself is
/// [AppStorageNamespace.places]).
const String placesStorage = 'places';

/// Registers the places feature's own storage.
@module
abstract class PlacesDataModule {
  /// The places feature's isolated store (its own Hive box).
  @preResolve
  @singleton
  @Named(placesStorage)
  Future<KeyValueStorage> placesKeyValueStorage(
    KeyValueStorageFactory factory,
  ) => factory.open(AppStorageNamespace.places);

  /// The bundle the app's map files ship in.
  AssetBundle get assetBundle => rootBundle;
}
