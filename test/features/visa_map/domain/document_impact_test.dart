import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/validity.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/map_view.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/timeline_entry.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_map_data.dart';
import 'package:visa_world_map/features/visa_map/domain/services/document_impact.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/access_status.dart';

import '../../../helpers/fixtures.dart';
import '../../../helpers/visa_data.dart';

void main() {
  late VisaMapData data;
  final india = passportOf('IND');

  setUpAll(() async => data = await shippedData());

  Option<DocumentImpact> impactOf(
    TravelDocument document, {
    required List<TravelDocument> among,
  }) => documentImpact(
    MapView.of(data: data, documents: among, today: dateOf('2027-01-02')),
    document.id,
  );

  List<PlaceChange> changesBy(
    TravelDocument document, {
    required List<TravelDocument> among,
  }) => switch (impactOf(document, among: among)) {
    Some(value: ImpactOnPlaces(:final changes)) => changes,
    final other => fail('$other'),
  };

  test('a visa changes what only it opens', () {
    final visa = visaOf('USA');
    final alone = changesBy(visa, among: [india, visa]);
    final opened = [
      for (final change in alone)
        if (change.isOpening) change.place,
    ];
    expect(opened, containsAll([placeOf('USA'), placeOf('MEX')]));

    final uk = visaOf('GBR');
    final besides = changesBy(visa, among: [india, visa, uk]);
    expect(besides.length, lessThan(alone.length));
    // The British visa opens Mexico, too.
    expect(besides.map((c) => c.place), isNot(contains(placeOf('MEX'))));
  });

  test('a visa that has expired, or that you have twice, changes nothing', () {
    final old = visaOf('USA', expiry: '2015-01-01');
    expect(changesBy(old, among: [india, old]), isEmpty);
    final visa = visaOf('USA');
    final renewed = Visa(
      id: idOf('renewed'),
      issuer: placeOf('USA'),
      validity: Validity.unknown,
      entries: VisaEntries.multiple,
    );
    expect(changesBy(visa, among: [india, visa, renewed]), isEmpty);
  });

  test('everything depends on the only passport', () {
    final impact = impactOf(india, among: [india, visaOf('USA')]);
    final changes = switch (impact) {
      Some(value: ImpactOnEverything(:final changes)) => {
        for (final change in changes) change.place: change.after.status,
      },
      final other => fail('$other'),
    };
    // What it does by itself, so not what the visa opens.
    expect(changes[placeOf('IND')], AccessStatus.home);
    expect(changes[placeOf('NPL')], AccessStatus.noVisa);
    expect(changes.keys, isNot(contains(placeOf('MEX'))));
    expect(changes.values.where((status) => !status.isReachable), isEmpty);
    final brazil = passportOf('BRA');
    expect(
      changesBy(brazil, among: [india, brazil]).map((c) => c.place),
      contains(placeOf('BRA')),
    );
    // An expired one is not the only one: there is another.
    final old = passportOf('NPL', expiry: '2020-01-01');
    expect(changesBy(old, among: [india, old]), isEmpty);
  });

  test('a document that is not there has none', () {
    expect(impactOf(visaOf('USA'), among: [india]), const None());
  });
}
