import 'package:app_core/app_core.dart';
import 'package:app_core/testing.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:visa_world_map/features/friends/domain/entities/friend.dart';
import 'package:visa_world_map/features/friends/domain/value_objects/friend_name.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_date.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_period.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/validity.dart';

/// A valid [HttpUrl]; fails the test if [url] is invalid.
HttpUrl httpUrlOf(String url) =>
    HttpUrl.create(url).getOrElse((f) => fail('$f'));

/// A valid [PlaceCode]; fails the test if [code] is invalid.
PlaceCode placeOf(String code) =>
    PlaceCode.create(code).getOrElse((f) => fail('$f'));

/// A valid [FriendName]; fails the test if [name] is not one.
FriendName friendNameOf(String name) =>
    FriendName.create(name).getOrElse((f) => fail('$f'));

/// A friend called [name] who holds [documents].
Friend friendOf(String name, List<TravelDocument> documents) => Friend(
  id: idOf('friend $name'),
  name: friendNameOf(name),
  documents: NonEmptyList.of(documents.first, documents.sublist(1)),
);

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

/// From [issued] until [expiry] (`yyyy-mm-dd`), or long before and after any
/// day in the tests; fails the test if that is no time at all.
Validity validityOf({String? issued, String? expiry}) => Validity.create(
  issued: dateOf(issued ?? '2000-01-01'),
  expiry: dateOf(expiry ?? '2099-12-31'),
).getOrElse((f) => fail('$f'));

/// A passport of [issuer], valid from [issued] until [expiry]
/// (`yyyy-mm-dd`).
Passport passportOf(String issuer, {String? issued, String? expiry}) =>
    Passport(
      id: idOf('passport $issuer'),
      issuer: placeOf(issuer),
      validity: validityOf(issued: issued, expiry: expiry),
    );

/// A visa for [issuer], valid from [issued] until [expiry]
/// (`yyyy-mm-dd`).
EntryDocument visaOf(
  String issuer, {
  String? issued,
  String? expiry,
  VisaEntries entries = VisaEntries.multiple,
}) => Visa(
  id: idOf('visa $issuer'),
  issuer: placeOf(issuer),
  validity: validityOf(issued: issued, expiry: expiry),
  entries: entries,
);

/// A transit visa of [issuer], valid from [issued] until [expiry]
/// (`yyyy-mm-dd`).
TransitVisa transitVisaOf(String issuer, {String? issued, String? expiry}) =>
    TransitVisa(
      id: idOf('transit visa $issuer'),
      issuer: placeOf(issuer),
      validity: validityOf(issued: issued, expiry: expiry),
    );

/// A residence permit of [issuer] that has to be renewed, valid from [issued]
/// until [expiry] (`yyyy-mm-dd`).
EntryDocument permitOf(String issuer, {String? issued, String? expiry}) =>
    ResidencePermit(
      id: idOf('permit $issuer'),
      issuer: placeOf(issuer),
      validity: validityOf(issued: issued, expiry: expiry),
    );

/// Permanent residence in [issuer] since [issued] (`yyyy-mm-dd`).
EntryDocument permanentPermitOf(String issuer, {String? issued}) =>
    PermanentResidence(
      id: idOf('permanent permit $issuer'),
      issuer: placeOf(issuer),
      since: dateOf(issued ?? '2000-01-01'),
    );
