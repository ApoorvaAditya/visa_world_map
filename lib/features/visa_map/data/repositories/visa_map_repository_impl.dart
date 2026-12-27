import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';
import 'package:visa_world_map/features/visa_map/data/datasources/visa_map_asset_source.dart';
import 'package:visa_world_map/features/visa_map/data/models/countries_model.dart';
import 'package:visa_world_map/features/visa_map/data/models/passport_model.dart';
import 'package:visa_world_map/features/visa_map/data/models/world_model.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_catalog.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_map_data.dart';
import 'package:visa_world_map/features/visa_map/domain/failures/visa_map_failure.dart';
import 'package:visa_world_map/features/visa_map/domain/repositories/i_visa_map_repository.dart';

/// [IVisaMapRepository] backed by the JSON files in `assets/`.
///
/// Adding a passport takes a new file and an entry in the index; nothing here
/// names a country.
@LazySingleton(as: IVisaMapRepository)
final class VisaMapRepositoryImpl implements IVisaMapRepository {
  /// Creates the repository.
  const new(this._assets, this._logger);

  static const _countries = 'assets/data/countries.json';
  static const _index = 'assets/data/passports/index.json';
  static const _world = 'assets/map/world.json';

  final VisaMapAssetSource _assets;
  final AppLogger _logger;

  @override
  Future<Either<VisaMapFailure, VisaMapData>> load() async {
    final result = await TaskEither<VisaMapFailure, VisaMapData>.Do(($) async {
      final index = await $(
        _read(
          _index,
          (raw) => decodeJsonModel(raw, PassportIndexModel.fromJson),
        ),
      );
      final passports = <PlaceCode, PassportRules>{};
      for (final code in index.passports) {
        final place = await $(
          TaskEither.fromOption(
            PlaceCode.create(code).toOption(),
            () => const VisaMapFailure.unreadableAsset(_index),
          ),
        );
        passports[place] = await $(
          _read(
            'assets/data/passports/$code.json',
            (raw) => decodeJsonModel(
              raw,
              PassportModel.fromJson,
            ).flatMap((model) => model.toDomain()),
          ),
        );
      }
      return VisaMapData(
        catalog: await $(
          _read(
            _countries,
            (raw) => decodeJsonModel(
              raw,
              CountriesModel.fromJson,
            ).flatMap((model) => model.toDomain(passports)),
          ),
        ),
        outline: await $(
          _read(
            _world,
            (raw) => decodeJsonModel(
              raw,
              WorldModel.fromJson,
            ).flatMap((model) => model.toDomain()),
          ),
        ),
      );
    }).run();
    return result.mapLeft((failure) {
      _logger.error('Failed to load the map: $failure');
      return failure;
    });
  }

  TaskEither<VisaMapFailure, T> _read<T>(
    String path,
    Option<T> Function(String raw) decode,
  ) => TaskEither(() => _assets.read(path)).flatMap(
    (raw) => TaskEither.fromOption(
      decode(raw),
      () => VisaMapFailure.unreadableAsset(path),
    ),
  );
}
