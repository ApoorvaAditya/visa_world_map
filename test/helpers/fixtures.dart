import 'package:app_core/app_core.dart';
import 'package:app_core/testing.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_date.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_period.dart';

/// A valid [HttpUrl]; fails the test if [url] is invalid.
HttpUrl httpUrlOf(String url) =>
    HttpUrl.create(url).getOrElse((f) => fail('$f'));

/// A valid [PlaceCode]; fails the test if [code] is invalid.
PlaceCode placeOf(String code) =>
    PlaceCode.create(code).getOrElse((f) => fail('$f'));

/// A valid [CalendarDate] from `yyyy-mm-dd`; fails the test if it is not one.
CalendarDate dateOf(String iso) =>
    CalendarDate.parse(iso).getOrElse((f) => fail('$f'));

/// A valid [CalendarPeriod] such as `P6M`; fails the test if it is not one.
CalendarPeriod periodOf(String iso) =>
    CalendarPeriod.parse(iso).getOrElse((f) => fail('$f'));

final _ids = <String, UniqueId>{};
final _idGenerator = SequentialIdGenerator();

/// The same id every time for the same [name].
UniqueId idOf(String name) => _ids.putIfAbsent(name, _idGenerator.next);

Option<CalendarDate> _expiryOf(String? iso) =>
    Option.fromNullable(iso).map(dateOf);

/// A passport of [issuer], valid until [expiry] (`yyyy-mm-dd`).
TravelDocument passportOf(String issuer, {String? expiry}) =>
    TravelDocument.passport(
      id: idOf('passport $issuer'),
      issuer: placeOf(issuer),
      expiry: _expiryOf(expiry),
    );

/// A visa for [issuer], valid until [expiry] (`yyyy-mm-dd`).
TravelDocument visaOf(
  String issuer, {
  String? expiry,
  VisaEntries entries = VisaEntries.multiple,
}) => TravelDocument.visa(
  id: idOf('visa $issuer'),
  issuer: placeOf(issuer),
  expiry: _expiryOf(expiry),
  entries: entries,
);

/// A residence permit of [issuer], valid until [expiry] (`yyyy-mm-dd`).
TravelDocument permitOf(
  String issuer, {
  String? expiry,
  PermitDuration duration = PermitDuration.temporary,
}) => TravelDocument.residencePermit(
  id: idOf('permit $issuer'),
  issuer: placeOf(issuer),
  expiry: _expiryOf(expiry),
  duration: duration,
);
