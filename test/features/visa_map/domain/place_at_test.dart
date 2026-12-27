import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';
import 'package:visa_world_map/features/visa_map/domain/services/place_at.dart';

import '../../../helpers/fixtures.dart';
import '../../../helpers/visa_data.dart';

void main() {
  late Option<PlaceCode> Function(double lat, double lng, {double reach}) at;
  setUpAll(() async {
    final outline = (await shippedData()).outline;
    at = (lat, lng, {reach = 0}) =>
        placeAt(outline, (lat: lat, lng: lng), reach: reach);
  });

  for (final (name, lat, lng, code) in [
    ('India', 22.0, 78.0, 'IND'),
    ('Brazil', -10.0, -52.0, 'BRA'),
    ('Lesotho, a hole in South Africa', -29.6, 28.3, 'LSO'),
    ('South Africa around it', -31.0, 25.0, 'ZAF'),
    ('Russia beyond the date line', 66.0, -175.0, 'RUS'),
  ]) {
    test('finds $name', () => expect(at(lat, lng), Some(placeOf(code))));
  }

  test('the sea is no place', () {
    expect(at(14, 88), const None());
    expect(at(0, -30), const None());
  });

  test('a finger next to a small place means that place', () {
    expect(at(3.9, 73.9), const None());
    expect(at(3.9, 73.9, reach: 1), Some(placeOf('MDV')));
  });

  test('the closest of several small places wins', () {
    // Between Saint Kitts and Antigua, closer to Antigua.
    expect(at(17.1, -62, reach: 3), Some(placeOf('ATG')));
    expect(at(17.3, -62.6, reach: 3), Some(placeOf('KNA')));
  });

  test('on land the tap must be on the dot itself', () {
    // Florence, a finger away from San Marino.
    expect(at(43.77, 11.25, reach: 2), Some(placeOf('ITA')));
    expect(at(43.94, 12.46, reach: 2), Some(placeOf('SMR')));
  });

  test('distance goes the short way around the date line', () {
    // Tuvalu is at 179 degrees east.
    expect(at(-8.5, -179.9, reach: 2.5), Some(placeOf('TUV')));
  });
}
