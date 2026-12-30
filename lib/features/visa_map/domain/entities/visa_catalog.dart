import 'package:app_core/app_core.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:visa_world_map/features/places/domain/entities/place.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_date.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_period.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/localized_text.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/stay.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/visa_type.dart';

part 'visa_catalog.freezed.dart';

/// A group of countries that rules mention together.
enum Zone {
  /// The Schengen area: one visa for all.
  schengen,

  /// The European Union.
  eu,

  /// The Gulf Cooperation Council.
  gcc,
}

/// Who issued a document, as a rule names them.
@freezed
sealed class Issuer with _$Issuer {
  /// The country [code].
  const factory country(PlaceCode code) = IssuerCountry;

  /// Any country in [zone].
  const factory zone(Zone zone) = IssuerZone;
}

/// A kind of document that a rule accepts.
enum AcceptedDocument {
  /// A visa for one entry.
  singleVisa,

  /// A visa for several entries.
  multipleVisa,

  /// A residence permit that has to be renewed.
  temporaryPermit,

  /// Permanent residence.
  permanentPermit,
}

/// One way in: what is asked for and how long you may stay.
@freezed
abstract class EntryOption with _$EntryOption {
  /// Creates an option.
  const factory({
    required VisaType type,
    required Option<Stay> stay,

    /// A condition the app cannot check.
    required Option<LocalizedText> condition,
  }) = _EntryOption;
}

/// What a place asks of a passport.
@freezed
abstract class Requirement with _$Requirement {
  /// Creates a requirement.
  const factory({
    /// First day it applies; `None` when it already does.
    required Option<CalendarDate> from,

    /// The ways in, easiest first.
    required NonEmptyList<EntryOption> options,

    /// Remarks from the source, in English.
    required IList<String> notes,
  }) = _Requirement;
}

/// How long a document must still be valid on the day of entry, or may have
/// been expired.
@freezed
sealed class RequiredValidity with _$RequiredValidity {
  const new _();

  /// Valid on the day itself.
  const factory onTheDay() = ValidOnTheDay;

  /// Still valid [period] later.
  const factory stillFor(CalendarPeriod period) = ValidStillFor;

  /// Valid, or expired no more than [period] ago.
  const factory expiredWithin(CalendarPeriod period) = ExpiredWithin;

  /// Whether a document that is valid until [expiry] is good enough on [date].
  /// One that does not end always is.
  bool isMetBy(Option<CalendarDate> expiry, CalendarDate date) => expiry.match(
    () => true,
    (last) => switch (this) {
      ValidOnTheDay() => !last.isBefore(date),
      ValidStillFor(:final period) => !last.isBefore(date.add(period)),
      ExpiredWithin(:final period) => !last.add(period).isBefore(date),
    },
  );
}

/// What another visa or permit unlocks for a passport.
@freezed
abstract class Perk with _$Perk {
  /// Creates a perk.
  const factory({
    /// Whose documents count.
    required NonEmptyList<Issuer> issuers,

    /// Which documents count.
    required NonEmptyList<AcceptedDocument> accepts,

    /// The way in it opens.
    required EntryOption option,

    /// How fresh the document must be.
    required RequiredValidity validity,
  }) = _Perk;
}

/// Where rules come from.
@freezed
abstract class RulesSource with _$RulesSource {
  /// Creates a source.
  const factory({required HttpUrl url, required CalendarDate date}) =
      _RulesSource;
}

/// All rules for holders of one passport.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class PassportRules with _$PassportRules {
  const new _();

  const factory _internal({
    required RulesSource source,

    /// Per place, in the order in which they apply.
    required IMap<PlaceCode, NonEmptyList<Requirement>> requirements,

    /// Per place.
    required IMap<PlaceCode, IList<Perk>> perks,
  }) = _PassportRules;

  /// Puts the [requirements] of each place in the order in which they apply.
  ///
  /// `None` when a place has none, or two that start on the same day: nobody
  /// could say which one counts.
  static Option<PassportRules> create({
    required RulesSource source,
    required Map<PlaceCode, List<Requirement>> requirements,
    required Map<PlaceCode, List<Perk>> perks,
  }) => Option.Do(
    ($) => PassportRules._internal(
      source: source,
      requirements: {
        for (final MapEntry(key: place, value: all) in requirements.entries)
          place: $(
            Option.fromPredicate(
              all.sortWith((requirement) => requirement, _earliestFirst),
              (sorted) =>
                  {for (final r in sorted) r.from}.length == sorted.length,
            ).flatMap(NonEmptyList.fromList),
          ),
      }.lock,
      perks: {
        for (final MapEntry(key: place, value: list) in perks.entries)
          place: list.lock,
      }.lock,
    ),
  );

  /// What already applies comes before what starts on a day.
  static final Order<Requirement> _earliestFirst = Order.from(
    (a, b) => switch ((a.from, b.from)) {
      (Some(value: final x), Some(value: final y)) => x.compareTo(y),
      (Some(), None()) => 1,
      (None(), Some()) => -1,
      (None(), None()) => 0,
    },
  );

  /// Every place that the rules name.
  Set<PlaceCode> get _places => {
    ...requirements.keys,
    ...perks.keys,
    for (final all in perks.values)
      for (final perk in all) ...perk.issuers.items.expand(_countriesIn),
  };

  /// What [place] asks on [date], when the rules say.
  Option<Requirement> requirementOn(CalendarDate date, PlaceCode place) =>
      Option.fromNullable(requirements[place]).flatMap(
        (all) => all.items
            .filter((r) => r.from.match(() => true, (d) => !d.isAfter(date)))
            .lastOption,
      );
}

/// Places that a visa or permit from [issuers] also admits you to.
@freezed
abstract class Coverage with _$Coverage {
  /// Creates a coverage rule.
  const factory({
    required NonEmptyList<Issuer> issuers,
    required NonEmptyList<PlaceCode> covers,
  }) = _Coverage;
}

/// The country that [issuer] names, if it is one.
Iterable<PlaceCode> _countriesIn(Issuer issuer) => switch (issuer) {
  IssuerCountry(:final code) => [code],
  IssuerZone() => const [],
};

/// Everything the app knows about places and entry rules.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class VisaCatalog with _$VisaCatalog {
  const new _();

  const factory _internal({
    required IMap<PlaceCode, Place> places,
    required IMap<Zone, ISet<PlaceCode>> zones,
    required IList<Coverage> coverage,

    /// Rules per passport. Passports without rules are missing.
    required IMap<PlaceCode, PassportRules> passports,
  }) = _VisaCatalog;

  /// `None` when a place is there twice, a zone is missing, or anything names
  /// a place that is not in [places].
  static Option<VisaCatalog> create({
    required List<Place> places,
    required Map<Zone, Set<PlaceCode>> zones,
    required List<Coverage> coverage,
    required Map<PlaceCode, PassportRules> passports,
  }) {
    final byCode = {for (final place in places) place.code: place};
    final named = [
      ...zones.values.expand((members) => members),
      for (final rule in coverage) ...[
        ...rule.covers.items,
        ...rule.issuers.items.expand(_countriesIn),
      ],
      ...passports.keys,
      for (final rules in passports.values) ...rules._places,
    ];
    return byCode.length == places.length &&
            zones.length == Zone.values.length &&
            named.every(byCode.containsKey)
        ? Some(
            VisaCatalog._internal(
              places: byCode.lock,
              zones: {
                for (final MapEntry(key: zone, value: members) in zones.entries)
                  zone: members.lock,
              }.lock,
              coverage: coverage.lock,
              passports: passports.lock,
            ),
          )
        : const None();
  }

  /// Whether [issuers] include [country], by itself or through a zone.
  bool includes(NonEmptyList<Issuer> issuers, PlaceCode country) =>
      issuers.items.any(
        (issuer) => switch (issuer) {
          IssuerCountry(:final code) => code == country,
          IssuerZone(:final zone) => zones[zone]?.contains(country) ?? false,
        },
      );

  /// Every place that a visa or permit issued by [country] admits you to.
  Set<PlaceCode> coveredBy(PlaceCode country) => {
    country,
    for (final rule in coverage)
      if (includes(rule.issuers, country)) ...rule.covers.items,
  };

  /// The zone that [country] shares one visa with, if any: a visa from one
  /// member admits you to all of them.
  Option<Zone> sharedVisaZone(PlaceCode country) => [
    for (final MapEntry(key: zone, value: members) in zones.entries)
      if (members.contains(country) &&
          coverage.any(
            (rule) =>
                rule.issuers.items.contains(Issuer.zone(zone)) &&
                rule.covers.items.toSet().containsAll(members),
          ))
        zone,
  ].firstOption;

  /// Countries whose visas and permits open more than the country itself, for
  /// holders of [passports].
  Set<PlaceCode> issuersThatOpenMore(Iterable<Passport> passports) => {
    for (final issuer in [
      for (final rule in coverage) ...rule.issuers.items,
      for (final passport in passports)
        for (final perks
            in this.passports[passport.issuer]?.perks.values ??
                const <IList<Perk>>[])
          for (final perk in perks) ...perk.issuers.items,
    ])
      ...switch (issuer) {
        IssuerCountry(:final code) => {code},
        IssuerZone(:final zone) =>
          zones[zone] ?? const ISetConst<PlaceCode>({}),
      },
  };

  /// Whether [perk] asks for a document such as [document], however long it is
  /// valid.
  bool accepts(Perk perk, EntryDocument document) =>
      includes(perk.issuers, document.issuer) &&
      perk.accepts.items.contains(switch (document) {
        Visa(entries: VisaEntries.single) => AcceptedDocument.singleVisa,
        Visa(entries: VisaEntries.multiple) => AcceptedDocument.multipleVisa,
        ResidencePermit() => AcceptedDocument.temporaryPermit,
        PermanentResidence() => AcceptedDocument.permanentPermit,
      });

  /// Whether [document] unlocks [perk] on [date].
  bool unlocks(EntryDocument document, Perk perk, CalendarDate date) =>
      accepts(perk, document) &&
      document.hasBegunOn(date) &&
      perk.validity.isMetBy(document.expiry, date);
}
