import 'dart:convert';

import 'package:app_core/app_core.dart';
import 'package:app_core/testing.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:visa_world_map/features/travel_documents/data/datasources/travel_documents_local_data_source_impl.dart';
import 'package:visa_world_map/features/travel_documents/data/models/travel_document_model.dart';
import 'package:visa_world_map/features/travel_documents/data/repositories/travel_documents_repository_impl.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/travel_documents/domain/failures/travel_documents_failure.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/validity.dart';

import '../../../helpers/fixtures.dart';

class _MockLogger extends Mock implements AppLogger;

void main() {
  late FakeStorage storage;
  late TravelDocumentsRepositoryImpl repository;

  setUp(() {
    storage = FakeStorage();
    repository = TravelDocumentsRepositoryImpl(
      TravelDocumentsLocalDataSourceImpl(storage),
      _MockLogger(),
    );
  });

  final documents = [
    passportOf('IND', issued: '2020-02-01', expiry: '2030-01-31'),
    passportOf('MEX'),
    visaOf('USA', expiry: '2027-03-14'),
    visaOf('GBR', entries: VisaEntries.single),
    permitOf('FRA', expiry: '2028-06-30'),
    permanentPermitOf('CAN'),
  ];

  test('nothing stored is no documents', () async {
    expect((await repository.getAll()).getOrElse((f) => fail('$f')), isEmpty);
  });

  test('every kind of document survives saving and loading', () async {
    expect((await repository.saveAll(documents)).isRight(), isTrue);
    expect((await repository.getAll()).getOrElse((f) => fail('$f')), documents);
  });

  test('the stored spelling is pinned: it is on users’ disks', () {
    final json = jsonDecode(
      jsonEncode(TravelDocumentsModel.fromDomain(documents).toJson()),
    );
    Map<String, String?> entry(
      TravelDocument document,
      String kind,
      String issuer, {
      String? issued,
      String? expiry,
      String? entries,
      String? duration,
    }) => {
      'id': document.id.value,
      'kind': kind,
      'issuer': issuer,
      'issued': issued,
      'expiry': expiry,
      'entries': entries,
      'duration': duration,
    };

    expect(json, {
      'documents': [
        entry(
          documents[0],
          'passport',
          'IND',
          issued: '2020-02-01',
          expiry: '2030-01-31',
        ),
        entry(documents[1], 'passport', 'MEX'),
        entry(
          documents[2],
          'visa',
          'USA',
          expiry: '2027-03-14',
          entries: 'multiple',
        ),
        entry(documents[3], 'visa', 'GBR', entries: 'single'),
        entry(
          documents[4],
          'residence_permit',
          'FRA',
          expiry: '2028-06-30',
          duration: 'temporary',
        ),
        entry(documents[5], 'residence_permit', 'CAN', duration: 'permanent'),
      ],
    });
  });

  test('permanent residence from an older version loses its last day', () {
    final model = TravelDocumentModel(
      id: idOf('x').value,
      kind: 'residence_permit',
      issuer: 'CAN',
      issued: '2020-01-01',
      expiry: '2030-01-01',
      duration: 'permanent',
    );
    final permit = model.toDomain().getOrElse(() => fail('not read'));
    expect(permit.issued, Some(dateOf('2020-01-01')));
    expect(permit.expiry, const None());
  });

  test('stored data that makes no sense is reported as corrupted', () async {
    final valid = {
      'id': idOf('x').value,
      'kind': 'visa',
      'issuer': 'USA',
      'entries': 'single',
    };
    final broken = [
      'not json',
      '{"documents": 1}',
      for (final change in [
        {'id': '1'},
        {'kind': 'ticket'},
        {'issuer': 'usa'},
        {'entries': 'double'},
        {'expiry': '2027-02-30'},
        {'kind': 'residence_permit', 'duration': 'long'},
      ])
        jsonEncode({
          'documents': [
            {...valid, ...change},
          ],
        }),
      // Which of the two would an edit change?
      jsonEncode({
        'documents': [valid, valid],
      }),
    ];
    for (final raw in broken) {
      storage.data[TravelDocumentsLocalDataSourceImpl.key] = raw;
      expect(
        await repository.getAll(),
        left<TravelDocumentsFailure, List<TravelDocument>>(
          const TravelDocumentsFailure.corruptedData(),
        ),
        reason: raw,
      );
    }
  });

  test('a bad day of issue is dropped, not the document', () async {
    for (final (issued, expiry, expected) in [
      // As it was stored before there was one.
      (null, '2027-03-14', validityOf(expiry: '2027-03-14')),
      ('2026-02-30', '2027-03-14', validityOf(expiry: '2027-03-14')),
      ('2027-03-15', '2027-03-14', validityOf(expiry: '2027-03-14')),
      ('soon', null, Validity.unknown),
      ('2026-03-01', null, validityOf(issued: '2026-03-01')),
    ]) {
      storage.data[TravelDocumentsLocalDataSourceImpl.key] = jsonEncode({
        'documents': [
          {
            'id': idOf('x').value,
            'kind': 'passport',
            'issuer': 'IND',
            'issued': ?issued,
            'expiry': ?expiry,
          },
        ],
      });
      final documents = await repository.getAll();
      expect(
        documents.getOrElse((f) => fail('$f')).single.validity,
        expected,
        reason: '$issued',
      );
    }
  });

  test('damaged data can be set aside, and stays there', () async {
    expect((await repository.setAside()).isRight(), isTrue);
    expect(storage.data, isEmpty);

    storage.data[TravelDocumentsLocalDataSourceImpl.key] = 'not json';
    expect((await repository.setAside()).isRight(), isTrue);
    expect((await repository.saveAll(documents)).isRight(), isTrue);
    expect(
      storage.data[TravelDocumentsLocalDataSourceImpl.setAsideKey],
      'not json',
    );
  });

  test('storage failures are returned', () async {
    storage.failAll(const Some(StorageFailure.unavailable()));
    const failure = TravelDocumentsFailure.storage();
    expect(
      await repository.getAll(),
      left<TravelDocumentsFailure, List<TravelDocument>>(failure),
    );
    expect(
      await repository.saveAll(documents),
      left<TravelDocumentsFailure, Unit>(failure),
    );
    expect(
      await repository.setAside(),
      left<TravelDocumentsFailure, Unit>(failure),
    );
  });
}
