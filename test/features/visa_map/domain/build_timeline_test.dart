import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/place_access.dart';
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

  /// Leaves out the days that a test did not ask for: those on which documents
  /// without dates of their own begin and end, and the year before the end,
  /// when they become too short for some countries.
  List<TimelineEntry> askedFor(Iterable<TimelineEntry> entries) => [
    for (final entry in entries)
      if (entry.date.isAfter(dateOf('2000-01-01')) &&
          entry.date.isBefore(dateOf('2098-01-01')))
        entry,
  ];

  List<TimelineEntry> timeline(
    List<TravelDocument> documents, {
    String today = '2027-01-02',
  }) => askedFor(buildTimeline(dateOf(today), documents, catalog).upcoming);

  List<TimelineEntry> history(
    List<TravelDocument> documents, {
    String today = '2027-01-02',
  }) => askedFor(buildTimeline(dateOf(today), documents, catalog).past);

  /// The day documents end. After it comes only Taiwan, ten years later: it
  /// takes visas that expired.
  TimelineEntry ending(List<TimelineEntry> entries) =>
      entries.lastWhere((e) => e.reasons.any((r) => r is DocumentExpired));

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

    final last = ending(entries);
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
    final lost = places(ending(entries));
    expect(lost, contains('USA'));
    expect(lost, isNot(contains('MEX')));
  });

  test('a shorter stay is a change too', () {
    // Dominica: six months with a US visa, otherwise 21 days.
    final entry = ending(
      timeline([india, visaOf('USA', expiry: '2027-03-14')]),
    );
    final dominica = entry.placeChanges.firstWhere(
      (c) => c.place.value == 'DMA',
    );
    expect(dominica.before.status, dominica.after.status);
  });

  test('the end of every passport is an event, whatever the others open', () {
    final old = passportOf('IND', expiry: '2028-03-14');
    final renewed = Passport(
      id: idOf('renewed passport'),
      issuer: placeOf('IND'),
      validity: validityOf(expiry: '2036-03-14'),
    );
    final brazil = passportOf('BRA', expiry: '2032-03-14');
    final entries = timeline([old, renewed, brazil]);

    expect(
      [for (final entry in entries) (entry.date, entry.reasons.single)],
      [
        (dateOf('2028-03-15'), TimelineCause.expired(old)),
        (dateOf('2032-03-15'), TimelineCause.expired(brazil)),
        (dateOf('2036-03-15'), TimelineCause.expired(renewed)),
      ],
    );
    // The renewed one opens the same places.
    expect(entries.first, isA<NothingChanged>());
    expect(entries.last, isA<PassportsEnded>());
  });

  test('an expired passport has nothing to do with new rules', () {
    final old = passportOf('IND', issued: '2014-01-01', expiry: '2024-01-01');
    final renewed = Passport(
      id: idOf('renewed passport'),
      issuer: placeOf('IND'),
      validity: validityOf(issued: '2023-10-01', expiry: '2033-09-30'),
    );
    final entry = timeline([old, renewed], today: '2026-12-27').first;

    expect(entry.date, dateOf('2027-01-01'));
    expect(entry.reasons, [TimelineCause.newRules(renewed)]);
  });

  group('without a passport', () {
    final passport = passportOf('IND', expiry: '2027-03-14');

    test('nothing can be said about any place', () {
      final entry = timeline([passport, visaOf('USA')]).single;
      expect(
        entry,
        TimelineEntry.noPassport(
          date: dateOf('2027-03-15'),
          expired: NonEmptyList.of(passport),
        ),
      );
      expect(entry.reasons, [TimelineCause.expired(passport)]);
      expect(entry.placeChanges, isEmpty);
    });

    test('other documents still end, but say nothing about any place', () {
      final visa = visaOf('USA', expiry: '2027-06-30');
      final entries = timeline([passport, visa]);
      expect(entries.whereType<PassportsEnded>(), hasLength(1));
      expect(
        entries.last,
        TimelineEntry.noComparison(
          date: dateOf('2027-07-01'),
          milestones: NonEmptyList.of(DocumentExpired(visa)),
        ),
      );
      // Without a passport today, that is what you need, and nothing else.
      expect(timeline([visa]), isEmpty);
      expect(
        timeline([passportOf('IND', expiry: '2026-12-31'), visa]),
        isEmpty,
      );
    });

    test('is only so once the last one expires', () {
      final brazil = passportOf('BRA', expiry: '2028-03-14');
      final [first, last] = timeline([passport, brazil]);
      expect(first, isA<AccessChanged>());
      expect(
        last,
        TimelineEntry.noPassport(
          date: dateOf('2028-03-15'),
          expired: NonEmptyList.of(brazil),
        ),
      );
    });

    test('names every passport that ends that day, and no visa', () {
      final brazil = passportOf('BRA', expiry: '2027-03-14');
      final entry = timeline([
        passport,
        visaOf('USA', expiry: '2027-03-14'),
        brazil,
      ]).last;
      expect(entry.reasons, [
        TimelineCause.expired(passport),
        TimelineCause.expired(brazil),
      ]);
    });
  });

  test('a visa can expire too long ago', () {
    final visa = visaOf('USA', expiry: '2020-01-31');
    final entry = timeline([india, visa]).single;
    expect(entry.date, dateOf('2030-02-01'));
    expect(entry.reasons, [TimelineCause.tooOld(visa)]);
    expect(places(entry), {'TWN'});
    expect(
      entry.reasonFor(entry.placeChanges.single),
      Some(TimelineCause.tooOld(visa)),
    );
  });

  test('every change knows which reason it has', () {
    Option<TimelineCause> why(TimelineEntry entry, String place) =>
        entry.reasonFor(
          entry.placeChanges.firstWhere((c) => c.place.value == place),
        );
    final uk = visaOf('GBR', expiry: '2027-03-14');
    final us = visaOf('USA', expiry: '2027-03-14');
    final visas = ending(timeline([india, uk, us]));
    expect(why(visas, 'GBR'), Some(TimelineCause.expired(uk)));
    expect(why(visas, 'USA'), Some(TimelineCause.expired(us)));

    final passport = passportOf('IND', expiry: '2027-03-14');
    final last = timeline([passport, passportOf('BRA')]).single;
    expect(why(last, 'IND'), Some(TimelineCause.expired(passport)));
    expect(why(last, 'NPL'), Some(TimelineCause.expired(passport)));
    // Nothing was known about it before, so no document explains it.
    final unknown = PlaceChange.between(
      placeOf('UMI'),
      before: PlaceAccess.noData,
      after: PlaceAccess.of(NonEmptyList.of(AccessWay.home(india))),
    ).getOrElse(() => fail('nothing changes'));
    expect(last.reasonFor(unknown), const None());

    final panama = timeline([india, visaOf('USA', expiry: '2028-06-30')]).first;
    expect(
      why(panama, 'PAN'),
      Some(TimelineCause.tooShort(visaOf('USA', expiry: '2028-06-30'))),
    );
    final malaysia = timeline([india], today: '2026-12-27').single;
    expect(why(malaysia, 'MYS'), Some(TimelineCause.newRules(india)));
  });

  test('two documents ending together share an entry', () {
    final uk = visaOf('GBR', expiry: '2027-03-14');
    final us = visaOf('USA', expiry: '2027-03-14');
    final entry = ending(timeline([india, uk, us]));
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

  test('a transit visa begins and ends without changing a place', () {
    final visa = transitVisaOf('USA', expiry: '2027-03-14');
    final entry = timeline([india, visa]).single;

    expect(entry, isA<NothingChanged>());
    expect(entry.date, dateOf('2027-03-15'));
    expect(entry.reasons, [TimelineCause.expired(visa)]);
  });

  test('a transit visa does not explain what a visa changes', () {
    final visa = visaOf('USA', expiry: '2027-03-14');
    final transit = transitVisaOf('USA', expiry: '2027-03-14');
    final entry = ending(timeline([india, transit, visa]));

    expect(entry.placeChanges, isNotEmpty);
    for (final change in entry.placeChanges) {
      expect(
        entry.reasonFor(change),
        isNot(Some(TimelineCause.expired(transit))),
      );
    }
  });

  group('the past', () {
    test('has what was issued and what expired, oldest first', () {
      final visa = visaOf('USA', issued: '2024-05-01', expiry: '2026-04-30');
      final entries = history([india, visa], today: '2026-12-27');
      final [issued, ..., expired] = entries;

      expect(issued.date, dateOf('2024-05-01'));
      expect(issued.reasons, [TimelineCause.issued(visa)]);
      expect(places(issued), containsAll(['USA', 'MEX']));
      final mexico = issued.placeChanges.firstWhere(
        (change) => change.place.value == 'MEX',
      );
      expect(mexico.kind, ChangeKind.easier);
      expect(issued.reasonFor(mexico), Some(TimelineCause.issued(visa)));

      expect(expired.date, dateOf('2026-05-01'));
      expect(expired.reasons, [TimelineCause.expired(visa)]);
      expect(places(expired), containsAll(['USA', 'MEX']));
      expect(
        entries.every((entry) => entry.isPastOn(dateOf('2026-12-27'))),
        isTrue,
      );
    });

    test('has rules that have changed by now', () {
      final entry = history([india], today: '2027-01-01').single;
      expect(entry.reasons, [TimelineCause.newRules(india)]);
      expect(entry.isPastOn(dateOf('2027-01-01')), isTrue);
    });

    test('ends today, where the future begins', () {
      final visa = permitOf('USA', expiry: '2027-01-01');
      expect(timeline([india, visa]), isEmpty);
      expect(history([india, visa]).last.date, dateOf('2027-01-02'));
      expect(timeline([india, visa], today: '2027-01-01'), hasLength(1));
    });

    test('compares nothing with a time without a passport', () {
      final passport = passportOf('IND', issued: '2020-03-01');
      final visa = visaOf('USA', issued: '2018-01-01');
      final [first, second, _] = history([passport, visa]);
      expect(
        first,
        TimelineEntry.noComparison(
          date: dateOf('2018-01-01'),
          milestones: NonEmptyList.of(DocumentIssued(visa)),
        ),
      );
      expect(second, isA<AccessBegan>());
      expect(second.reasons, [TimelineCause.issued(passport)]);
      // What the passport and the older visa open together, and home.
      expect(places(second), containsAll(['IND', 'NPL', 'USA', 'MEX']));
      expect(places(second), isNot(contains('BRA')));
      expect(second.changesByKind.keys, [ChangeKind.opened]);
      final usa = second.placeChanges.firstWhere((c) => c.place.value == 'USA');
      // The visa had been there before.
      expect(second.reasonFor(usa), const None());
      final nepal = second.placeChanges.firstWhere(
        (c) => c.place.value == 'NPL',
      );
      expect(second.reasonFor(nepal), Some(TimelineCause.issued(passport)));
    });

    test('knows the day with the most access', () {
      Option<AccessPeak> peak(List<TravelDocument> documents) =>
          buildTimeline(dateOf('2027-01-02'), documents, catalog).peak;
      final passport = passportOf('IND', issued: '2020-03-01');
      final visa = visaOf('USA', issued: '2024-05-01', expiry: '2026-04-30');

      final alone = peak([passport]).getOrElse(() => fail('no peak'));
      expect(alone.date, dateOf('2020-03-01'));
      final best = peak([passport, visa]).getOrElse(() => fail('no peak'));
      expect(best.date, dateOf('2024-05-01'));
      expect(best.places, greaterThan(alone.places));
      // Without a passport, no day is better than another.
      expect(peak([visa]), const None());
      expect(peak([]), const None());
    });

    test('a visa is not too short before it exists', () {
      // It never had the year that Panama asks for.
      final visa = visaOf('USA', issued: '2026-01-01', expiry: '2026-09-30');
      final entries = history([india, visa]);
      expect(entries.first.reasons, [TimelineCause.issued(visa)]);
      expect(places(entries.first), isNot(contains('PAN')));
      expect(entries.skip(1).expand(places), isNot(contains('PAN')));
    });

    test('is found by its day, like the future', () {
      final view = buildTimeline(dateOf('2027-01-02'), [
        india,
        visaOf('USA', issued: '2024-05-01', expiry: '2027-02-14'),
      ], catalog);
      expect(view.on(dateOf('2024-05-01')).isSome(), isTrue);
      expect(view.on(dateOf('2027-02-15')).isSome(), isTrue);
      expect(view.on(dateOf('2027-02-16')), const None());
    });
  });
}
