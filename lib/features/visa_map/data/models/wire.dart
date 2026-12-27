import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_period.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_catalog.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/stay.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/visa_type.dart';

// The spelling of each value in `assets/data/`. Spelled out, not `Enum.name`:
// the files must keep working when an enum value is renamed, and in obfuscated
// release builds.

/// Reads a zone name.
Option<Zone> zoneFromWire(String wire) => switch (wire) {
  'schengen' => const Some(Zone.schengen),
  'eu' => const Some(Zone.eu),
  'gcc' => const Some(Zone.gcc),
  _ => const None(),
};

/// Reads a zone name or a place code.
Option<Issuer> issuerFromWire(String wire) =>
    zoneFromWire(wire)
        .map<Issuer>(Issuer.zone)
        .alt(() => PlaceCode.create(wire).toOption().map(Issuer.country));

/// Reads a list of place codes.
Option<List<PlaceCode>> placesFromWire(List<String> wire) =>
    Option.traverseList(wire, (code) => PlaceCode.create(code).toOption());

/// Reads a list that must have something in it.
Option<NonEmptyList<T>> nonEmptyFromWire<W, T>(
  List<W> wire,
  Option<T> Function(W wire) read,
) => Option.traverseList(wire, read).flatMap(NonEmptyList.fromList);

/// Reads a kind of document.
Option<AcceptedDocument> acceptedFromWire(String wire) => switch (wire) {
  'singleVisa' => const Some(AcceptedDocument.singleVisa),
  'multipleVisa' => const Some(AcceptedDocument.multipleVisa),
  'temporaryPermit' => const Some(AcceptedDocument.temporaryPermit),
  'permanentPermit' => const Some(AcceptedDocument.permanentPermit),
  _ => const None(),
};

/// Reads a visa type.
Option<VisaType> visaTypeFromWire(String wire) => switch (wire) {
  'visaFree' => const Some(VisaType.visaFree),
  'freeMovement' => const Some(VisaType.freeMovement),
  'visaOnArrival' => const Some(VisaType.visaOnArrival),
  'permitOnArrival' => const Some(VisaType.permitOnArrival),
  'eVisa' => const Some(VisaType.eVisa),
  'eta' => const Some(VisaType.eta),
  'eVisaOnArrival' => const Some(VisaType.eVisaOnArrival),
  'onlineVisa' => const Some(VisaType.onlineVisa),
  'electronicBorderSystem' => const Some(VisaType.electronicBorderSystem),
  'visaRequired' => const Some(VisaType.visaRequired),
  'specialPermit' => const Some(VisaType.specialPermit),
  'admissionRestricted' => const Some(VisaType.admissionRestricted),
  'undefined' => const Some(VisaType.undefined),
  _ => const None(),
};

/// Reads a length of stay: `unlimited` or an ISO 8601 duration.
Option<Stay> stayFromWire(String wire) => switch (wire) {
  'unlimited' => const Some(Stay.unlimited()),
  _ => CalendarPeriod.parse(wire).toOption().map(Stay.upTo),
};

/// Reads an optional field: `Some(None())` when [wire] is `null`, `None` when
/// it is there but [read] rejects it.
Option<Option<T>> optionalFromWire<W extends Object, T>(
  W? wire,
  Option<T> Function(W wire) read,
) => switch (wire) {
  null => const Some(None()),
  final W value => read(value).map(Option.of),
};
