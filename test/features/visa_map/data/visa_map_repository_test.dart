import 'dart:convert';
import 'dart:io';

import 'package:app_core/app_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:visa_world_map/features/visa_map/application/load_visa_map.dart';
import 'package:visa_world_map/features/visa_map/data/datasources/visa_map_asset_source.dart';
import 'package:visa_world_map/features/visa_map/data/repositories/visa_map_repository_impl.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_catalog.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_map_data.dart';
import 'package:visa_world_map/features/visa_map/domain/failures/visa_map_failure.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/visa_type.dart';

import '../../../helpers/fixtures.dart';
import '../../../helpers/visa_data.dart';

const _countries = 'assets/data/countries.json';
const _index = 'assets/data/passports/index.json';
const _india = 'assets/data/passports/IND.json';
const _world = 'assets/map/world.json';

class _EmptyBundle extends CachingAssetBundle {
  @override
  Future<ByteData> load(String key) => throw FlutterError('no asset $key');
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<Either<VisaMapFailure, VisaMapData>> load([
    Map<String, String> overrides = const {},
  ]) => LoadVisaMap(
    VisaMapRepositoryImpl(DiskAssets(overrides), SilentLogger()),
  )(const NoParams());

  /// The file at [path] with [change] applied to its JSON.
  String edited(String path, void Function(Map<String, dynamic> json) change) {
    final json =
        jsonDecode(File(path).readAsStringSync()) as Map<String, dynamic>;
    change(json);
    return jsonEncode(json);
  }

  test('loads the bundled files', () async {
    final data = (await load()).getOrElse((f) => fail('$f'));
    expect(data.catalog.passports.keys, [
      for (final code in ['DZA', 'AUS', 'CAN', 'IND', 'CHE', 'USA'])
        placeOf(code),
    ]);
    // Few places are missing on any of the pages.
    for (final MapEntry(:key, :value) in data.catalog.passports.entries) {
      expect(value.requirements.length, greaterThan(240), reason: '$key');
    }
    expect(data.outline.shapes, isNotEmpty);
  });

  test('a second passport needs only a file and an index entry', () async {
    final data = (await load({
      _index: '{"passports": ["IND", "MEX"]}',
      'assets/data/passports/MEX.json': jsonEncode({
        'source': {'url': 'https://example.com', 'date': '2026-01-01'},
        'requirements': [
          {
            'code': 'FRA',
            'options': [
              {'type': 'visaFree', 'stay': 'P90D'},
            ],
          },
        ],
        'perks': <Object>[],
      }),
    })).getOrElse((f) => fail('$f'));
    expect(data.catalog.passports, hasLength(2));
    expect(
      data
          .catalog
          .passports[placeOf('MEX')]!
          .requirements[placeOf('FRA')]!
          .first
          .options
          .first
          .type,
      VisaType.visaFree,
    );
  });

  test('every spelling in the files is understood', () async {
    const types = [
      'visaFree', 'freeMovement', 'visaOnArrival', 'permitOnArrival', //
      'eVisa', 'eta', 'eVisaOnArrival', 'onlineVisa',
      'electronicBorderSystem', 'visaRequired', 'specialPermit',
      'admissionRestricted', 'undefined',
    ];
    final data = (await load({
      _india: edited(
        _india,
        (json) => json['requirements'] = [
          {
            'code': 'FRA',
            'options': [
              for (final type in types) {'type': type},
            ],
          },
        ],
      ),
    })).getOrElse((f) => fail('$f'));
    expect([
      for (final option
          in data
              .catalog
              .passports[placeOf('IND')]!
              .requirements[placeOf('FRA')]!
              .first
              .options
              .items)
        option.type,
    ], VisaType.values);
  });

  test('a file that makes no sense is named in the failure', () async {
    Map<String, dynamic> firstOf(Map<String, dynamic> json, String key) =>
        (json[key] as List).first as Map<String, dynamic>;

    final broken = <(String, String)>[
      (_index, 'not json'),
      (_index, '{"passports": ["india"]}'),
      (_countries, '{}'),
      (
        _countries,
        edited(_countries, (j) => j['zones'] = {'asean': <String>[]}),
      ),
      (
        _countries,
        edited(_countries, (j) => firstOf(j, 'places')['code'] = 'x'),
      ),
      (
        _countries,
        edited(_countries, (j) => firstOf(j, 'coverage')['covers'] = ['x']),
      ),
      (_india, edited(_india, (j) => j['source'] = {'url': 'x', 'date': 'y'})),
      (_india, edited(_india, (j) => firstOf(j, 'requirements')['code'] = 'x')),
      (
        _india,
        edited(_india, (j) => firstOf(j, 'requirements')['from'] = 'soon'),
      ),
      (
        _india,
        edited(
          _india,
          (j) => firstOf(j, 'requirements')['options'] = <Object>[],
        ),
      ),
      (
        _india,
        edited(
          _india,
          (j) => firstOf(j, 'requirements')['options'] = [
            {'type': 'magic'},
          ],
        ),
      ),
      (_india, edited(_india, (j) => firstOf(j, 'perks')['accepts'] = ['x'])),
      (_india, edited(_india, (j) => firstOf(j, 'perks')['stay'] = 'long')),
      (
        _india,
        edited(_india, (j) => firstOf(j, 'perks')['condition'] = {'es': 'x'}),
      ),
      // Two rules, and nothing says which one counts.
      (
        _india,
        edited(_india, (j) {
          (j['requirements'] as List).add(firstOf(j, 'requirements'));
        }),
      ),
      (_india, edited(_india, (j) => firstOf(j, 'perks')['issuers'] = <int>[])),
      (
        _india,
        edited(
          _india,
          (j) => firstOf(j, 'perks')['condition'] = {'en': 'x', 'es': ' '},
        ),
      ),
      (
        _countries,
        edited(_countries, (j) => firstOf(j, 'places')['flag'] = 'ind'),
      ),
      // Still valid for a while and expired: impossible.
      (
        _india,
        edited(
          _india,
          (j) => firstOf(j, 'perks')
            ..['minValidity'] = 'P6M'
            ..['maxExpired'] = 'P1Y',
        ),
      ),
      // The same place twice.
      (
        _countries,
        edited(_countries, (j) {
          (j['places'] as List).add(firstOf(j, 'places'));
        }),
      ),
      (
        _countries,
        edited(_countries, (j) {
          (j['zones'] as Map).remove('gcc');
        }),
      ),
      (
        _countries,
        edited(_countries, (j) => firstOf(j, 'coverage')['covers'] = <int>[]),
      ),
      // A place that is not in the list.
      (
        _countries,
        edited(_countries, (j) => firstOf(j, 'coverage')['issuers'] = ['QQQ']),
      ),
      (
        _countries,
        edited(_countries, (j) {
          (j['places'] as List).removeLast();
        }),
      ),
      (
        _world,
        edited(_world, (j) => firstOf(j, 'shapes')['polygons'] = [<int>[]]),
      ),
      for (final ring in [
        <int>[],
        [0, 0, 100, 100],
        [0, 0, 100, 0, 0, 100, 5],
        [0, 0, 100, 0, 0, 9100],
      ])
        (
          _world,
          edited(
            _world,
            (j) => firstOf(j, 'shapes')['polygons'] = [
              [ring],
            ],
          ),
        ),
      for (final bounds in [
        [10.0, 0.0, 5.0, 1.0],
        [0.0, 10.0, 1.0, 5.0],
        [0.0, 0.0, 181.0, 1.0],
      ])
        (
          _world,
          edited(
            _world,
            (j) => j['places'] = {
              'IND': {
                'center': [1.0, 1.0],
                'bounds': bounds,
                'dot': true,
              },
            },
          ),
        ),
      (
        _world,
        edited(
          _world,
          (j) => j['places'] = {
            'IND': {
              'center': [1.0],
              'bounds': [1.0],
              'dot': true,
            },
          },
        ),
      ),
    ];
    for (final (path, text) in broken) {
      expect(
        await load({path: text}),
        left<VisaMapFailure, VisaMapData>(VisaMapFailure.unreadableAsset(path)),
        reason: text.length > 200 ? path : text,
      );
    }
  });

  group('VisaMapAssetSourceImpl', () {
    test('reads the app’s bundle', () async {
      final text = await VisaMapAssetSourceImpl.root().read(_index);
      expect(text.getOrElse((f) => fail('$f')), contains('IND'));
    });

    test('a missing asset is a failure', () async {
      expect(
        await VisaMapAssetSourceImpl(_EmptyBundle()).read(_index),
        left<VisaMapFailure, String>(
          const VisaMapFailure.unreadableAsset(_index),
        ),
      );
    });
  });

  test('zones tell countries apart', () async {
    final catalog = (await load()).getOrElse((f) => fail('$f')).catalog;
    const zone = Issuer.zone(Zone.schengen);
    final schengen = NonEmptyList.of(zone);
    expect(catalog.includes(schengen, placeOf('FRA')), isTrue);
    expect(catalog.includes(schengen, placeOf('IRL')), isFalse);
    expect(
      catalog.coveredBy(placeOf('USA')),
      containsAll([placeOf('USA'), placeOf('PRI')]),
    );
    expect(catalog.coveredBy(placeOf('MEX')), {placeOf('MEX')});
  });
}
