import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/world_outline.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/globe_aim.dart';

import '../../../../helpers/fixtures.dart';
import '../../../../helpers/visa_data.dart';

void main() {
  late WorldOutline outline;
  setUpAll(() async => outline = (await shippedData()).outline);

  test('the whole globe has the place in front, but never a pole', () {
    final india = GlobeAim.whole(outline, {placeOf('IND')});
    expect(india.span, const None());
    expect(india.center.lat, closeTo(22, 5));
    expect(GlobeAim.whole(outline, {placeOf('NOR')}).center.lat, 35);
    expect(GlobeAim.whole(outline, {placeOf('ATA')}).center.lat, -35);
  });

  test('several places have their middle in front', () {
    final both = GlobeAim.whole(outline, {placeOf('PRT'), placeOf('ITA')});
    expect(both.center.lng, closeTo(2, 3));
  });

  test('without a place it shows Africa and Europe', () {
    expect(GlobeAim.whole(outline, const {}).center, (lat: 20, lng: 20));
  });

  test('a place fits, and a tiny one keeps its neighbours', () {
    final brazil = GlobeAim.place(outline.positions[placeOf('BRA')]!);
    expect(brazil.span.toNullable(), inInclusiveRange(35, 45));
    final malta = GlobeAim.place(outline.positions[placeOf('MLT')]!);
    expect(malta.span, const Some<double>(8));
  });

  test('a place has the middle of its land in front, not its label', () {
    final russia = GlobeAim.place(outline.positions[placeOf('RUS')]!);
    expect(russia.center.lng, closeTo(104, 2));
  });
}
