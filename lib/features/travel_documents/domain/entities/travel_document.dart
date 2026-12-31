import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_date.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/validity.dart';

part 'travel_document.freezed.dart';

/// How often a visa lets you in.
enum VisaEntries {
  /// Once.
  single,

  /// As often as you like while it is valid.
  multiple,
}

/// Something you hold that decides where you may travel.
///
/// One variant per kind, so a residence permit cannot have a number of
/// entries and permanent residence cannot end.
@freezed
sealed class TravelDocument with _$TravelDocument {
  const new _();

  /// A passport of [issuer].
  const factory passport({
    required UniqueId id,
    required PlaceCode issuer,
    required Validity validity,
  }) = Passport;

  /// A visa for [issuer].
  @Implements<EntryDocument>()
  const factory visa({
    required UniqueId id,
    required PlaceCode issuer,
    required Validity validity,
    required VisaEntries entries,
  }) = Visa;

  /// A transit visa of [issuer]: you may change planes or pass through, and
  /// nothing else.
  ///
  /// It is not an [EntryDocument], so by its type it opens no place, unlocks
  /// no perk and covers no other country.
  const factory transitVisa({
    required UniqueId id,
    required PlaceCode issuer,
    required Validity validity,
  }) = TransitVisa;

  /// Permission to live in [issuer] for some time.
  @Implements<EntryDocument>()
  const factory residencePermit({
    required UniqueId id,
    required PlaceCode issuer,
    required Validity validity,
  }) = ResidencePermit;

  /// Permission to live in [issuer] for good, such as a US green card. The
  /// card has to be renewed, but the right does not end.
  @Implements<EntryDocument>()
  const factory permanentResidence({
    required UniqueId id,
    required PlaceCode issuer,

    /// The day it was issued.
    required CalendarDate since,
  }) = PermanentResidence;

  /// The day it was issued.
  CalendarDate get issued => switch (this) {
    Passport(:final validity) ||
    Visa(:final validity) ||
    TransitVisa(:final validity) ||
    ResidencePermit(:final validity) => validity.issued,
    PermanentResidence(:final since) => since,
  };

  /// Last day it is valid. `None` for [PermanentResidence], which does not end.
  Option<CalendarDate> get expiry => switch (this) {
    Passport(:final validity) ||
    Visa(:final validity) ||
    TransitVisa(:final validity) ||
    ResidencePermit(:final validity) => Some(validity.expiry),
    PermanentResidence() => const None(),
  };

  /// Whether its last day is before [date]. Never for [PermanentResidence].
  bool hasExpiredOn(CalendarDate date) => switch (expiry) {
    Some(value: final last) => last.isBefore(date),
    None() => false,
  };

  /// Whether it has been issued by [date].
  bool hasBegunOn(CalendarDate date) => !issued.isAfter(date);

  /// Whether it counts on [date].
  bool isValidOn(CalendarDate date) => switch (this) {
    Passport(:final validity) ||
    Visa(:final validity) ||
    TransitVisa(:final validity) ||
    ResidencePermit(:final validity) => validity.includes(date),
    PermanentResidence() => hasBegunOn(date),
  };
}

/// A [Visa], a [ResidencePermit] or [PermanentResidence]: what lets you into a
/// country that is not your own. A [Passport] is not one, and neither is a
/// [TransitVisa].
sealed class EntryDocument implements TravelDocument;

/// How a list of documents is shown.
extension DocumentOrder on Iterable<TravelDocument> {
  /// Passports first, then visas and permits, then transit visas. In each group
  /// those that last longest come first, and those that do not end at the end.
  List<TravelDocument> get inOrder => toList().sortBy(
    Order.from<TravelDocument>((a, b) {
      final byKind = _rank(a) - _rank(b);
      if (byKind != 0) return byKind;
      return switch ((a.expiry, b.expiry)) {
        (Some(value: final first), Some(value: final second)) =>
          second.compareTo(first),
        (Some(), None()) => -1,
        (None(), Some()) => 1,
        (None(), None()) => 0,
      };
    }),
  );

  static int _rank(TravelDocument document) => switch (document) {
    Passport() => 0,
    Visa() || ResidencePermit() || PermanentResidence() => 1,
    TransitVisa() => 2,
  };
}
