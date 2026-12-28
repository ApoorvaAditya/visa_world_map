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

/// How long a residence permit lasts.
enum PermitDuration {
  /// It has to be renewed.
  temporary,

  /// Permanent residence, such as a US green card.
  permanent,
}

/// Something you hold that decides where you may travel.
///
/// One variant per kind, so a residence permit cannot have a number of
/// entries and a passport cannot be permanent.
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

  /// Permission to live in [issuer].
  @Implements<EntryDocument>()
  const factory residencePermit({
    required UniqueId id,
    required PlaceCode issuer,
    required Validity validity,
    required PermitDuration duration,
  }) = ResidencePermit;

  /// The day it was issued, when known.
  Option<CalendarDate> get issued => validity.issued;

  /// Last day it is valid, when known.
  Option<CalendarDate> get expiry => validity.expiry;

  /// Whether it counts on [date].
  bool isValidOn(CalendarDate date) => validity.includes(date);
}

/// A [Visa] or a [ResidencePermit]: what lets you into a country that is not
/// your own. A [Passport] is not one.
sealed class EntryDocument implements TravelDocument;

/// How a list of documents is shown.
extension DocumentOrder on Iterable<TravelDocument> {
  /// Passports first, then the other documents. In both groups those that last
  /// longest come first, and those without a known last day at the end.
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
    Visa() || ResidencePermit() => 1,
  };
}
