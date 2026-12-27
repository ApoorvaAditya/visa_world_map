import 'dart:io';

import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:visa_world_map/features/visa_map/data/datasources/visa_map_asset_source.dart';
import 'package:visa_world_map/features/visa_map/data/repositories/visa_map_repository_impl.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_map_data.dart';
import 'package:visa_world_map/features/visa_map/domain/failures/visa_map_failure.dart';

/// Reads the real files in `assets/`, with [overrides] replacing some.
final class DiskAssets implements VisaMapAssetSource {
  /// Creates the source.
  const new([this.overrides = const {}]);

  /// Path to text, instead of what is on disk.
  final Map<String, String> overrides;

  @override
  Future<Either<VisaMapFailure, String>> read(String path) async =>
      right(overrides[path] ?? File(path).readAsStringSync());
}

/// An [AppLogger] that ignores everything.
class SilentLogger extends Mock implements AppLogger;

Future<VisaMapData>? _shipped;

/// The rules and shapes the app ships, parsed once per test file.
Future<VisaMapData> shippedData() => _shipped ??= VisaMapRepositoryImpl(
  const DiskAssets(),
  SilentLogger(),
).load().then((result) => result.getOrElse((f) => fail('$f')));
