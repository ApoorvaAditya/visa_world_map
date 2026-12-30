import 'package:flutter_test/flutter_test.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';

import '../../../helpers/fixtures.dart';

void main() {
  test('accepts three capital letters', () {
    expect(placeOf('IND').value, 'IND');
    expect(placeOf('XNC').value, 'XNC');
  });

  test('rejects anything else', () {
    for (final input in ['', 'IN', 'INDI', 'ind', 'IN1', ' IND', 'IND\n']) {
      expect(PlaceCode.create(input).isLeft(), isTrue, reason: '"$input"');
    }
  });
}
