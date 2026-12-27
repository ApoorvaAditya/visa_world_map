import 'package:fpdart/fpdart.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_date.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/place_access.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_catalog.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/access_status.dart';

/// How [documents] let you into every place on [date].
///
/// Expired documents do not count. Visas and permits only count together with
/// a valid passport.
Map<PlaceCode, PlaceAccess> accessOn(
  CalendarDate date,
  List<TravelDocument> documents,
  VisaCatalog catalog,
) {
  final valid = documents.where((d) => d.isValidOn(date)).toList();
  final passports = valid.whereType<Passport>().toList();
  if (passports.isEmpty) {
    return {
      for (final place in catalog.places.keys)
        place: const PlaceAccess(status: AccessStatus.notSet, ways: []),
    };
  }
  final others = valid.where((d) => d is! Passport).toList();
  final covered = {
    for (final document in others) document: catalog.coveredBy(document.issuer),
  };

  PlaceAccess at(PlaceCode place) {
    final ways = <AccessWay>[
      for (final passport in passports)
        if (passport.issuer == place) AccessWay.home(passport),
      for (final MapEntry(key: document, value: places) in covered.entries)
        if (places.contains(place)) AccessWay.covered(document),
      for (final passport in passports)
        if (catalog.passports[passport.issuer] case final PassportRules rules)
          ..._waysByRules(place, date, passport, rules, others, catalog),
    ];
    final sorted = ways.sortWith((way) => way, _easiestFirst);
    return PlaceAccess(
      status: sorted.firstOption.match(
        () => AccessStatus.noData,
        (way) => way.status,
      ),
      ways: sorted,
    );
  }

  return {for (final place in catalog.places.keys) place: at(place)};
}

Iterable<AccessWay> _waysByRules(
  PlaceCode place,
  CalendarDate date,
  Passport passport,
  PassportRules rules,
  List<TravelDocument> others,
  VisaCatalog catalog,
) sync* {
  for (final perk in rules.perks[place] ?? const <Perk>[]) {
    for (final document in others) {
      if (catalog.unlocks(document, perk, date)) {
        yield AccessWay.perk(
          passport: passport,
          document: document,
          perk: perk,
        );
      }
    }
  }
  if (rules.requirementOn(date, place) case Some(value: final requirement)) {
    for (final option in requirement.options.items) {
      yield AccessWay.rule(passport: passport, option: option);
    }
  }
}

/// By group, then by longest stay. An unknown stay comes last.
final Order<AccessWay> _easiestFirst = Order.from((a, b) {
  final byStatus = a.status.index.compareTo(b.status.index);
  if (byStatus != 0) return byStatus;
  return switch ((a.stay, b.stay)) {
    (Some(value: final x), Some(value: final y)) =>
      x.isLongerThan(y)
          ? -1
          : y.isLongerThan(x)
          ? 1
          : 0,
    (Some(), None()) => -1,
    (None(), Some()) => 1,
    (None(), None()) => 0,
  };
});
