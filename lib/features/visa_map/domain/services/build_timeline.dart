import 'package:app_core/app_core.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:fpdart/fpdart.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_date.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_period.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/place_access.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/timeline_entry.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_catalog.dart';
import 'package:visa_world_map/features/visa_map/domain/services/access_on.dart';

/// Every day on which your access changes, seen from [today].
///
/// That is the day a document is issued and the day after it expires, but also
/// the day a visa has less time left than a country asks for, and the day a
/// country changes its rules. Each entry lists only places that no other
/// document makes up for. After the day your last passport expires, only the
/// ends of other documents are left, because nothing counts without one.
/// Without a passport [today], no such day is ahead: what you need is a
/// passport.
///
/// The past goes by the rules known today, so what a country asked for years
/// ago may have been different.
Timeline buildTimeline(
  CalendarDate today,
  Iterable<TravelDocument> documents,
  VisaCatalog catalog,
) {
  final causes = <CalendarDate, List<TimelineCause>>{};
  void add(CalendarDate date, TimelineCause cause) {
    final known = causes.putIfAbsent(date, () => []);
    if (!known.contains(cause)) known.add(cause);
  }

  // The rules of a passport do not matter while it is not valid.
  void addRule(Passport passport, CalendarDate date, TimelineCause cause) {
    if (passport.isValidOn(date)) add(date, cause);
  }

  void addFor(
    Passport passport,
    EntryDocument document,
    CalendarDate date,
    TimelineCause cause,
  ) {
    // A short visa can have too little time left from the start.
    if (document.hasBegunOn(date)) addRule(passport, date, cause);
  }

  for (final document in documents) {
    add(document.issued, TimelineCause.issued(document));
    if (document.expiry case Some(value: final expiry)) {
      add(expiry.addDays(1), TimelineCause.expired(document));
    }
  }
  for (final passport in documents.whereType<Passport>()) {
    final rules = catalog.passports[passport.issuer];
    if (rules == null) continue;
    for (final requirements in rules.requirements.values) {
      for (final requirement in requirements.items) {
        if (requirement.from case Some(value: final from)) {
          addRule(passport, from, TimelineCause.newRules(passport));
        }
      }
    }
    for (final perk in rules.perks.values.expand((perks) => perks)) {
      for (final document in documents.whereType<EntryDocument>()) {
        if (!catalog.accepts(perk, document)) continue;
        if (document.expiry case Some(value: final expiry)) {
          switch (perk.validity) {
            case ValidOnTheDay():
              break;
            case ValidStillFor(:final period):
              addFor(
                passport,
                document,
                _lastDayWith(period, until: expiry).addDays(1),
                TimelineCause.tooShort(document),
              );
            case ExpiredWithin(:final period):
              addFor(
                passport,
                document,
                expiry.add(period).addDays(1),
                TimelineCause.tooOld(document),
              );
          }
        }
      }
    }
  }

  // A day is asked for up to three times.
  final known = <CalendarDate, Map<PlaceCode, PlaceAccess>>{};
  Map<PlaceCode, PlaceAccess> accessAt(CalendarDate date) =>
      known.putIfAbsent(date, () => accessOn(date, documents, catalog));

  final entries = [
    for (final date in causes.keys.toList()..sort())
      ?_entryOn(date, causes[date] ?? const [], documents, accessAt),
  ];
  final hasPassport = documents.whereType<Passport>().any(
    (passport) => passport.isValidOn(today),
  );
  int reachableOn(CalendarDate date) =>
      accessAt(date).values.where((access) => access.status.isReachable).length;
  return Timeline(
    past: [
      for (final entry in entries)
        if (entry.isPastOn(today)) entry,
    ].lock,
    upcoming: [
      for (final entry in entries)
        if (!entry.isPastOn(today) &&
            (hasPassport || entry is! NothingToCompare))
          entry,
    ].lock,
    peak: entries.firstOption.flatMap((first) {
      final before = reachableOn(first.date.addDays(-1));
      return [
            for (final entry in entries)
              (date: entry.date, places: reachableOn(entry.date)),
          ]
          .where((day) => day.places > before)
          // The first of several equal ones.
          .fold(
            const None(),
            (best, day) =>
                best.match(() => true, (best) => day.places > best.places)
                ? Some(day)
                : best,
          );
    }),
  );
}

TimelineEntry? _entryOn(
  CalendarDate date,
  List<TimelineCause> causes,
  Iterable<TravelDocument> documents,
  Map<PlaceCode, PlaceAccess> Function(CalendarDate date) accessAt,
) {
  bool hasPassportOn(CalendarDate date) =>
      documents.whereType<Passport>().any((p) => p.isValidOn(date));
  final milestones = NonEmptyList.fromList(
    causes.whereType<DocumentMilestone>().toList(),
  );
  if (!hasPassportOn(date.addDays(-1))) {
    // Without a passport on [date], there are none.
    final opened = NonEmptyList.fromList(placesOpenedBy(accessAt(date)));
    return milestones
        .map(
          (milestones) => opened.match(
            () =>
                TimelineEntry.noComparison(date: date, milestones: milestones),
            (opened) => TimelineEntry.began(
              date: date,
              milestones: milestones,
              opened: opened,
            ),
          ),
        )
        .toNullable();
  }
  if (!hasPassportOn(date)) {
    final expired = [
      for (final cause in causes)
        if (cause case DocumentExpired(document: final Passport passport))
          passport,
    ];
    return NonEmptyList.fromList(expired)
        .map(
          (expired) => TimelineEntry.noPassport(date: date, expired: expired),
        )
        .toNullable();
  }
  final before = accessAt(date.addDays(-1));
  final after = accessAt(date);
  final changes = [
    for (final MapEntry(key: place, value: old) in before.entries)
      if (after[place] case final PlaceAccess now)
        ?PlaceChange.between(place, before: old, after: now).toNullable(),
  ];
  return switch ((
    NonEmptyList.fromList(causes),
    NonEmptyList.fromList(changes),
    milestones,
  )) {
    (Some(value: final causes), Some(value: final changes), _) =>
      TimelineEntry.changed(date: date, causes: causes, changes: changes),
    (_, None(), Some(value: final milestones)) => TimelineEntry.noEffect(
      date: date,
      milestones: milestones,
    ),
    _ => null,
  };
}

/// The last day on which a document valid [until] still has [period] left.
CalendarDate _lastDayWith(
  CalendarPeriod period, {
  required CalendarDate until,
}) {
  // Months differ in length, so start close and step to the exact day.
  var day = until.addDays(-period.approximateDays);
  while (!day.add(period).isAfter(until)) {
    day = day.addDays(1);
  }
  while (day.add(period).isAfter(until)) {
    day = day.addDays(-1);
  }
  return day;
}
