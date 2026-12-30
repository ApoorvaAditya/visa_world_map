import 'package:flutter_test/flutter_test.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_map_data.dart';
import 'package:visa_world_map/features/visa_map/domain/services/past_access.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/access_status.dart';

import '../../../helpers/fixtures.dart';
import '../../../helpers/map_app.dart';
import '../../../helpers/visa_data.dart';

/// Uses the shipped rules, seen from January 2, 2027.
void main() {
  late VisaMapData data;
  setUpAll(() async => data = await shippedData());

  final passport = passportOf('IND', issued: '2020-03-01');
  List<(AccessStatus, String, String)> past(
    String place,
    List<TravelDocument> documents,
  ) => [
    for (final (:way, :from, :until) in pastAccess(
      readyMap(data, documents),
      placeOf(place),
    ))
      (way.status, from.iso, until.iso),
  ];

  test('lists what was before a visa, and before it expired', () {
    final visa = visaOf('USA', issued: '2022-05-01', expiry: '2025-04-30');
    expect(past('MEX', [passport, visa]), [
      (AccessStatus.noVisa, '2022-05-01', '2025-04-30'),
      (AccessStatus.embassy, '2020-03-01', '2022-04-30'),
    ]);
  });

  test('is empty when it has always been as it is today', () {
    final visa = visaOf('USA', issued: '2022-05-01', expiry: '2025-04-30');
    expect(past('NPL', [passport, visa]), isEmpty);
    expect(past('MEX', []), isEmpty);
  });

  test('says nothing about a time without a passport', () {
    final old = passportOf('IND', issued: '2010-01-01', expiry: '2019-12-31');
    expect(past('MEX', [old, passport]), [
      (AccessStatus.embassy, '2010-01-01', '2019-12-31'),
    ]);
    expect(past('MEX', [old]), [
      (AccessStatus.embassy, '2010-01-01', '2019-12-31'),
    ]);
  });
}
