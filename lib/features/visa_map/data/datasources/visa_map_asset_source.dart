import 'package:flutter/services.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';
import 'package:visa_world_map/features/visa_map/domain/failures/visa_map_failure.dart';

/// Reads files bundled with the app. Never throws.
abstract interface class VisaMapAssetSource {
  /// The text of the asset at [path].
  @useResult
  Future<Either<VisaMapFailure, String>> read(String path);
}

/// [VisaMapAssetSource] on top of an [AssetBundle].
@LazySingleton(as: VisaMapAssetSource)
final class VisaMapAssetSourceImpl implements VisaMapAssetSource {
  /// Reads from [_bundle] (inject a fake one in tests).
  const new(this._bundle);

  /// Production instance used by DI: the app's own bundle.
  @factoryMethod
  new root() : this(rootBundle);

  final AssetBundle _bundle;

  @override
  Future<Either<VisaMapFailure, String>> read(String path) =>
      TaskEither<VisaMapFailure, String>.tryCatch(
        // The repository keeps the parsed result; the text is not needed
        // again.
        () => _bundle.loadString(path, cache: false),
        (_, _) => VisaMapFailure.unreadableAsset(path),
      ).run();
}
