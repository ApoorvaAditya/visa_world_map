import 'package:app_core/app_core.dart';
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
  const factory({required VisaType type, required Option<Stay> stay}) =
      _EntryOption;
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
    required List<String> notes,
  }) = _Requirement;
}

/// What another visa or permit unlocks for a passport.
@freezed
abstract class Perk with _$Perk {
  /// Creates a perk.
  const factory({
    /// Whose documents count.
    required List<Issuer> issuers,

    /// Which documents count.
    required Set<AcceptedDocument> accepts,

    /// The way in it opens.
    required EntryOption option,

    /// How long the document must still be valid on the day of entry.
    required Option<CalendarPeriod> minValidity,

    /// A condition the app cannot check.
    required Option<LocalizedText> condition,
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
@freezed
abstract class PassportRules with _$PassportRules {
  /// Creates the rules.
  const factory({
    required RulesSource source,

    /// Per place, in the order in which they apply.
    required Map<PlaceCode, NonEmptyList<Requirement>> requirements,

    /// Per place.
    required Map<PlaceCode, List<Perk>> perks,
  }) = _PassportRules;

  const new _();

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
    required List<Issuer> issuers,
    required Set<PlaceCode> covers,
  }) = _Coverage;
}

/// Everything the app knows about places and entry rules.
@freezed
abstract class VisaCatalog with _$VisaCatalog {
  /// Creates a catalog.
  const factory({
    required Map<PlaceCode, Place> places,
    required Map<Zone, Set<PlaceCode>> zones,
    required List<Coverage> coverage,

    /// Rules per passport. Passports without rules are missing.
    required Map<PlaceCode, PassportRules> passports,
  }) = _VisaCatalog;

  const new _();

  /// Whether [issuers] include [country], by itself or through a zone.
  bool includes(List<Issuer> issuers, PlaceCode country) => issuers.any(
    (issuer) => switch (issuer) {
      IssuerCountry(:final code) => code == country,
      IssuerZone(:final zone) => zones[zone]?.contains(country) ?? false,
    },
  );

  /// Every place that a visa or permit issued by [country] admits you to.
  Set<PlaceCode> coveredBy(PlaceCode country) => {
    country,
    for (final rule in coverage)
      if (includes(rule.issuers, country)) ...rule.covers,
  };

  /// Whether [document] unlocks [perk] on [date].
  bool unlocks(TravelDocument document, Perk perk, CalendarDate date) {
    final kind = switch (document) {
      Passport() => null,
      Visa(entries: VisaEntries.single) => AcceptedDocument.singleVisa,
      Visa(entries: VisaEntries.multiple) => AcceptedDocument.multipleVisa,
      ResidencePermit(duration: PermitDuration.temporary) =>
        AcceptedDocument.temporaryPermit,
      ResidencePermit(duration: PermitDuration.permanent) =>
        AcceptedDocument.permanentPermit,
    };
    final neededUntil = perk.minValidity.match(() => date, date.add);
    return perk.accepts.contains(kind) &&
        includes(perk.issuers, document.issuer) &&
        document.isValidOn(date) &&
        document.isValidOn(neededUntil);
  }
}
