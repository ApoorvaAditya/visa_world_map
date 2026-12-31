import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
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

  Iterable<PlaceChange> changesBy(
    TravelDocument document, {
    required List<TravelDocument> among,
  }) => switch (impactOf(document, among: among)) {
    Some(value: ImpactOnPlaces(:final changes)) => changes,
    final other => fail('$other'),
  };

  test('is worked out once, also when the filter changes', () {
    final visa = visaOf('USA');
    final view = MapView.of(
      data: data,
      documents: [india, visa],
      today: dateOf('2027-01-02'),
    );
    final first = documentImpact(view, visa.id);
    expect(first.isSome(), isTrue);
    expect(documentImpact(view, visa.id), same(first));
    final filtered = view.toggling(AccessStatus.noVisa);
    expect(documentImpact(filtered, visa.id), same(first));
  });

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

  test('a visa that you have twice changes nothing', () {
    final visa = visaOf('USA');
    final renewed = Visa(
      id: idOf('renewed'),
      issuer: placeOf('USA'),
      validity: validityOf(),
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
  });

  test('an expired visa shows what it did on its last day', () {
    final old = visaOf('USA', expiry: '2015-01-01');
    final impact = impactOf(old, among: [india, old]);
    final (day, changes) = switch (impact) {
      Some(value: ImpactInPast(:final day, :final changes)) => (day, changes),
      final other => fail('$other'),
    };
    expect(day, dateOf('2015-01-01'));
    expect([
      for (final change in changes)
        if (change.isOpening) change.place,
    ], contains(placeOf('USA')));
    expect(impact.map((impact) => impact.subject), Some(old));
  });

  test('an expired document that did nothing has no changes', () {
    final old = visaOf('USA', expiry: '2015-01-01');
    final renewed = Visa(
      id: idOf('renewed'),
      issuer: placeOf('USA'),
      validity: validityOf(),
      entries: VisaEntries.multiple,
    );
    expect(
      impactOf(
        old,
        among: [india, old, renewed],
      ).map((impact) => impact.changes).toNullable(),
      isEmpty,
    );
    // An expired passport is not the only one, even if it was then.
    final passport = passportOf('NPL', expiry: '2020-01-01');
    expect(
      impactOf(passport, among: [india, passport]),
      isA<Some<DocumentImpact>>().having(
        (impact) => impact.value,
        'value',
        isA<ImpactInPast>(),
      ),
    );
  });

  test('a document that is not there has none', () {
    expect(impactOf(visaOf('USA'), among: [india]), const None());
  });
}
