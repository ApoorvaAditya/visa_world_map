import 'package:flutter_test/flutter_test.dart';
import 'package:visa_world_map/features/favorites/domain/entities/favorites.dart';

import '../../../helpers/fixtures.dart';
import '../../../helpers/map_app.dart';

void main() {
  test('starts with none', () {
    expect(Favorites.none.places, isEmpty);
    expect(Favorites.none, favoritesOf([]));
  });

  test('toggles a country in and out, once each', () {
    final mexico = placeOf('MEX');
    final one = Favorites.none.toggled(mexico);
    expect(one.contains(mexico), isTrue);
    expect(one, favoritesOf(['MEX']));
    expect(one.toggled(placeOf('NPL')), favoritesOf(['MEX', 'NPL']));
    expect(one.toggled(mexico), Favorites.none);
  });
}
