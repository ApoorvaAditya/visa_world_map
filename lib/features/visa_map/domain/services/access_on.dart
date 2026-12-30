import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_date.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/place_access.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_catalog.dart';

/// How [documents] let you into every place on [date].
///
/// Expired documents do not count, unless a rule says that they do. Visas and
/// permits only count together with a valid passport.
Map<PlaceCode, PlaceAccess> accessOn(
  CalendarDate date,
  Iterable<TravelDocument> documents,
  VisaCatalog catalog,
) {
  final valid = documents.where((d) => d.isValidOn(date)).toList();
  final passports = valid.whereType<Passport>().toList();
  if (passports.isEmpty) {
    return {for (final place in catalog.places.keys) place: PlaceAccess.notSet};
  }
  final others = documents.whereType<EntryDocument>().toList();
  final covered = {
    for (final document in valid.whereType<EntryDocument>())
      document: catalog.coveredBy(document.issuer),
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
    return NonEmptyList.fromList(ways)
        .match(() => PlaceAccess.noData, PlaceAccess.of);
  }

  return {for (final place in catalog.places.keys) place: at(place)};
}

Iterable<AccessWay> _waysByRules(
  PlaceCode place,
  CalendarDate date,
  Passport passport,
  PassportRules rules,
  List<EntryDocument> others,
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
