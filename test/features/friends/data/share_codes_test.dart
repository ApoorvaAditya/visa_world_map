import 'dart:convert';

import 'package:app_core/app_core.dart';
import 'package:app_core/testing.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:visa_world_map/features/friends/data/repositories/share_codes_impl.dart';
import 'package:visa_world_map/features/friends/domain/failures/share_code_failure.dart';
import 'package:visa_world_map/features/friends/domain/repositories/i_share_codes.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';

import '../../../helpers/fixtures.dart';

/// One document of each kind.
final NonEmptyList<TravelDocument> _documents = NonEmptyList.of<TravelDocument>(
  passportOf('IND', issued: '2023-05-02', expiry: '2033-05-01'),
  [
    visaOf(
      'USA',
      issued: '2024-01-03',
      expiry: '2027-02-14',
      entries: VisaEntries.single,
    ),
    visaOf('GBR', issued: '2024-01-03', expiry: '2027-02-14'),
    transitVisaOf('CAN', issued: '2024-01-03', expiry: '2027-02-14'),
    permitOf('DEU', issued: '2024-01-03', expiry: '2027-02-14'),
    permanentPermitOf('NZL', issued: '2020-06-07'),
  ],
);

const _json =
    '{"d":['
    '{"k":"p","c":"IND","i":"2023-05-02","e":"2033-05-01"},'
    '{"k":"v","c":"USA","i":"2024-01-03","e":"2027-02-14","n":"s"},'
    '{"k":"v","c":"GBR","i":"2024-01-03","e":"2027-02-14","n":"m"},'
    '{"k":"t","c":"CAN","i":"2024-01-03","e":"2027-02-14"},'
    '{"k":"r","c":"DEU","i":"2024-01-03","e":"2027-02-14"},'
    '{"k":"g","c":"NZL","i":"2020-06-07"}'
    ']}';

/// What the app has written since version 1. Must stay readable.
const _pinned =
    'VISADO1.eyJkIjpbeyJrIjoicCIsImMiOiJJTkQiLCJpIjoiMjAyMy0wNS0wMiIsImUi'
    'OiIyMDMzLTA1LTAxIn1dfQ';

ShareCodesImpl _codes() => ShareCodesImpl(SequentialIdGenerator());

String _codeOf(String json) =>
    'VISADO1.${base64Url.encode(utf8.encode(json)).replaceAll('=', '')}';

/// The documents without their ids.
Iterable<Object> _facts(NonEmptyList<TravelDocument> documents) => [
  for (final d in documents.items)
    (
      d.runtimeType,
      d.issuer.value,
      d.issued.iso,
      d.expiry.map((e) => e.iso),
      switch (d) {
        Visa(:final entries) => entries,
        Passport() ||
        TransitVisa() ||
        ResidencePermit() ||
        PermanentResidence() => null,
      },
    ),
];

void main() {
  test('writes the wire format, and nothing else', () {
    final code = _codes().write(_documents);
    expect(code, matches(RegExp(r'^VISADO1\.[A-Za-z0-9_-]+$')));
    final body = base64Url.normalize(code.substring('VISADO1.'.length));
    expect(utf8.decode(base64Url.decode(body)), _json);
    expect(code, _codeOf(_json));
  });

  test('reads what version 1 wrote', () {
    final read = _codes().read(_pinned).getOrElse((f) => fail('$f'));
    expect(read.length, 1);
    expect(
      _facts(read),
      _facts(NonEmptyList.of<TravelDocument>(_documents.first)),
    );
  });

  test('reads back every kind, with new ids', () {
    final codes = _codes();
    final read = codes
        .read('Hi! Here you go:\n${codes.write(_documents)}\nBye.')
        .getOrElse((f) => fail('$f'));
    expect(_facts(read), _facts(_documents));
    expect({for (final d in read.items) d.id}, hasLength(6));
    final again = codes
        .read(codes.write(_documents))
        .getOrElse((f) => fail('$f'));
    expect(again.first.id, isNot(read.first.id));
  });

  test('writes no more documents than it reads', () {
    final many = NonEmptyList.of<TravelDocument>(passportOf('IND'), [
      for (var i = 0; i < 150; i++) passportOf('IND'),
    ]);
    final codes = _codes();
    final code = codes.write(many);
    expect(code.length, lessThan(IShareCodes.maxTextLength));
    expect(
      codes.read(code).getOrElse((f) => fail('$f')).length,
      IShareCodes.maxDocuments,
    );
  });

  String entry(Map<String, Object?> fields) => jsonEncode({
    'd': [fields],
  });
  const passport = {'k': 'p', 'c': 'IND', 'i': '2023-05-02', 'e': '2033-05-01'};

  for (final (name, text, failure) in [
    ('no code', 'Hello there', const ShareCodeFailure.noCode()),
    ('nothing', '', const ShareCodeFailure.noCode()),
    ('an empty code', 'VISADO1.', const ShareCodeFailure.damaged()),
    ('half a code', 'VISADO1.eyJkIjpbeyJr', const ShareCodeFailure.damaged()),
    ('no base64', 'VISADO1.a', const ShareCodeFailure.damaged()),
    ('no UTF-8', 'VISADO1.__79', const ShareCodeFailure.damaged()),
    ('no JSON', _codeOf('hello'), const ShareCodeFailure.damaged()),
    ('other JSON', _codeOf('{"x":1}'), const ShareCodeFailure.damaged()),
    ('wrong types', _codeOf('{"d":[1]}'), const ShareCodeFailure.damaged()),
    ('a newer version', 'VISADO2.abcd', const ShareCodeFailure.newerVersion()),
    (
      'a far newer version',
      'VISADO99999999999999999999999.x',
      const ShareCodeFailure.newerVersion(),
    ),
    ('version zero', 'VISADO0.abcd', const ShareCodeFailure.damaged()),
    ('no documents', _codeOf('{"d":[]}'), const ShareCodeFailure.noDocuments()),
    (
      'too many documents',
      _codeOf(jsonEncode({'d': List.filled(101, passport)})),
      const ShareCodeFailure.damaged(),
    ),
    (
      'a text that is too long',
      '${_codeOf(entry(passport))} ${'a' * 20000}',
      const ShareCodeFailure.damaged(),
    ),
    for (final (field, value) in [
      ('k', 'x'),
      ('c', 'in'),
      ('i', '2023-02-30'),
      ('e', 'soon'),
      ('e', '2000-01-01'),
      ('e', null),
    ])
      (
        '$field = $value',
        _codeOf(entry({...passport, field: value})),
        const ShareCodeFailure.damaged(),
      ),
    (
      'a visa without entries',
      _codeOf(entry({...passport, 'k': 'v'})),
      const ShareCodeFailure.damaged(),
    ),
  ]) {
    test('rejects $name', () {
      expect(_codes().read(text).getLeft().toNullable(), failure);
    });
  }
}
