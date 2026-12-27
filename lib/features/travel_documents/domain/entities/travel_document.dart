import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_date.dart';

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

    /// Last day it is valid, when known.
    required Option<CalendarDate> expiry,
  }) = Passport;

  /// A visa for [issuer].
  @Implements<EntryDocument>()
  const factory visa({
    required UniqueId id,
    required PlaceCode issuer,

    /// Last day it is valid, when known.
    required Option<CalendarDate> expiry,
    required VisaEntries entries,
  }) = Visa;

  /// Permission to live in [issuer].
  @Implements<EntryDocument>()
  const factory residencePermit({
    required UniqueId id,
    required PlaceCode issuer,

    /// Last day it is valid, when known.
    required Option<CalendarDate> expiry,
    required PermitDuration duration,
  }) = ResidencePermit;

  /// Whether it still counts on [date]. Its last day counts, and without a
  /// known last day it always does.
  bool isValidOn(CalendarDate date) =>
      expiry.match(() => true, (last) => !last.isBefore(date));
}

/// A [Visa] or a [ResidencePermit]: what lets you into a country that is not
/// your own. A [Passport] is not one.
sealed class EntryDocument implements TravelDocument;
