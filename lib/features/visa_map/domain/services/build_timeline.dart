import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_date.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_period.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/place_access.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/timeline_entry.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_catalog.dart';
import 'package:visa_world_map/features/visa_map/domain/services/access_on.dart';

/// Every day after [today] on which your access changes, soonest first.
///
/// That is the day after a document expires, but also the day a visa has less
/// time left than a country asks for, and the day a country changes its
/// rules. Each entry lists only places that no other document makes up for.
/// Nothing comes after the day your last passport expires, because nothing
/// counts without one.
List<TimelineEntry> buildTimeline(
  CalendarDate today,
  List<TravelDocument> documents,
  VisaCatalog catalog,
) {
  final causes = <CalendarDate, List<TimelineCause>>{};
  void add(CalendarDate date, TimelineCause cause) {
    if (!date.isAfter(today)) return;
    final known = causes.putIfAbsent(date, () => []);
    if (!known.contains(cause)) known.add(cause);
  }

  for (final document in documents) {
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
          add(from, TimelineCause.newRules(passport));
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
              add(
                _lastDayWith(period, until: expiry).addDays(1),
                TimelineCause.tooShort(document),
              );
            case ExpiredWithin(:final period):
              add(
                expiry.add(period).addDays(1),
                TimelineCause.tooOld(document),
              );
          }
        }
      }
    }
  }

  return [
    for (final date in causes.keys.toList()..sort())
      ?_entryOn(date, causes[date] ?? const [], documents, catalog),
  ];
}

TimelineEntry? _entryOn(
  CalendarDate date,
  List<TimelineCause> causes,
  List<TravelDocument> documents,
  VisaCatalog catalog,
) {
  if (!documents.whereType<Passport>().any((p) => p.isValidOn(date))) {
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
  final before = accessOn(date.addDays(-1), documents, catalog);
  final after = accessOn(date, documents, catalog);
  final changes = [
    for (final MapEntry(key: place, value: old) in before.entries)
      if (after[place] case final PlaceAccess now)
        ?PlaceChange.between(place, before: old, after: now).toNullable(),
  ];
  return switch ((
    NonEmptyList.fromList(causes),
    NonEmptyList.fromList(changes),
    // An expired document is worth knowing about even when nothing changes.
    NonEmptyList.fromList(causes.whereType<DocumentExpired>().toList()),
  )) {
    (Some(value: final causes), Some(value: final changes), _) =>
      TimelineEntry.changed(date: date, causes: causes, changes: changes),
    (_, None(), Some(value: final expired)) => TimelineEntry.noEffect(
      date: date,
      expired: expired,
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
