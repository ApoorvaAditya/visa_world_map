import 'package:flutter_test/flutter_test.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/timeline_entry.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_catalog.dart';
import 'package:visa_world_map/features/visa_map/domain/services/build_timeline.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/access_status.dart';

import '../../../helpers/fixtures.dart';
import '../../../helpers/visa_data.dart';

void main() {
  late VisaCatalog catalog;
  setUpAll(() async => catalog = (await shippedData()).catalog);

  final india = passportOf('IND');

  List<TimelineEntry> timeline(
    List<TravelDocument> documents, {
    String today = '2027-01-02',
  }) => buildTimeline(dateOf(today), documents, catalog);

  Set<String> places(TimelineEntry entry) => {
    for (final change in entry.placeChanges) change.place.value,
  };

  test('is empty when nothing ends', () {
    expect(timeline([]), isEmpty);
    expect(timeline([india, visaOf('USA')]), isEmpty);
  });

  test('announced rule changes are on it until they happen', () {
    final entry = timeline([india], today: '2026-12-27').single;
    expect(entry.date, dateOf('2027-01-01'));
    expect(entry.reasons, [TimelineCause.newRules(india)]);
    expect(places(entry), {'MYS'});
    expect(entry.placeChanges.single.before.status, AccessStatus.noVisa);
    expect(entry.placeChanges.single.after.status, AccessStatus.embassy);
    expect(timeline([india], today: '2027-01-01'), isEmpty);
  });

  test('a visa takes some countries with it before it expires', () {
    final visa = visaOf('USA', expiry: '2028-06-30');
    final entries = timeline([india, visa]);

    final dates = [for (final entry in entries) entry.date.iso];
    expect(dates, [...dates]..sort());
    expect(dates.toSet(), hasLength(dates.length));

    // Panama asks for a year, Peru, Chile and the Emirates for six months.
    final panama = entries.firstWhere((e) => places(e).contains('PAN'));
    expect(panama.date, dateOf('2027-07-01'));
    expect(panama.reasons, [TimelineCause.tooShort(visa)]);
    final peru = entries.firstWhere((e) => places(e).contains('PER'));
    // Six months after 31 December is the last day of June, so that day
    // still counts.
    expect(peru.date, dateOf('2028-01-01'));
    expect(places(peru), containsAll(['PER', 'CHL', 'ARE']));

    final last = entries.last;
    expect(last.date, dateOf('2028-07-01'));
    expect(last.reasons, [TimelineCause.expired(visa)]);
    expect(places(last), containsAll(['USA', 'PRI', 'MEX']));
    expect(places(last), isNot(contains('PER')));
  });

  test('countries another document covers are not listed', () {
    final entries = timeline([
      india,
      visaOf('USA', expiry: '2027-03-14'),
      visaOf('GBR'),
    ]);
    final lost = places(entries.last);
    expect(lost, contains('USA'));
    expect(lost, isNot(contains('MEX')));
  });

  test('a shorter stay is a change too', () {
    // Dominica: six months with a US visa, otherwise 21 days.
    final entry = timeline([india, visaOf('USA', expiry: '2027-03-14')]).last;
    final dominica = entry.placeChanges.firstWhere(
      (c) => c.place.value == 'DMA',
    );
    expect(dominica.before.status, dominica.after.status);
  });

  test('an expiring passport ends its perks the same day', () {
    final passport = passportOf('IND', expiry: '2027-03-14');
    final entry = timeline([passport, visaOf('USA')]).single;
    expect(entry.date, dateOf('2027-03-15'));
    expect(entry.placeChanges.map((c) => c.after.status).toSet(), {
      AccessStatus.notSet,
    });
  });

  test('two documents ending together share an entry', () {
    final uk = visaOf('GBR', expiry: '2027-03-14');
    final us = visaOf('USA', expiry: '2027-03-14');
    final entry = timeline([india, uk, us]).last;
    expect(entry.reasons, [
      TimelineCause.expired(uk),
      TimelineCause.expired(us),
    ]);
  });

  test('an expiry that changes nothing is still listed', () {
    final entry = timeline([
      india,
      visaOf('USA'),
      permitOf('USA', expiry: '2027-03-14'),
    ]).last;
    expect(entry, isA<NothingChanged>());
    expect(entry.date, dateOf('2027-03-15'));
    expect(entry.placeChanges, isEmpty);
  });

  test('documents that already expired are not listed', () {
    expect(timeline([india, visaOf('USA', expiry: '2027-01-01')]), isEmpty);
  });
}
