// The demo mode must never change what is stored: it is the only copy of the
// user's documents.
import 'package:app_core/app_core.dart';
import 'package:app_core/testing.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:visa_world_map/features/travel_documents/application/delete_travel_document.dart';
import 'package:visa_world_map/features/travel_documents/application/save_travel_document.dart';
import 'package:visa_world_map/features/travel_documents/data/datasources/travel_documents_local_data_source.dart';
import 'package:visa_world_map/features/travel_documents/data/datasources/travel_documents_local_data_source_impl.dart';
import 'package:visa_world_map/features/travel_documents/data/models/travel_document_model.dart';
import 'package:visa_world_map/features/travel_documents/data/repositories/demo_travel_documents_repository.dart';
import 'package:visa_world_map/features/travel_documents/data/repositories/travel_documents_repository_impl.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/travel_documents/domain/failures/travel_documents_failure.dart';
import 'package:visa_world_map/features/travel_documents/domain/repositories/i_demo_travel_documents_repository.dart';

import '../../../helpers/fixtures.dart';

class _MockLogger extends Mock implements AppLogger;

class _MockDataSource extends Mock implements TravelDocumentsLocalDataSource;

void main() {
  final passport = passportOf('IND');
  final visa = visaOf('USA', expiry: '2027-03-14');
  final permit = permitOf('FRA');

  DemoTravelDocumentsRepository over(TravelDocumentsLocalDataSource source) =>
      DemoTravelDocumentsRepository(
        TravelDocumentsRepositoryImpl(source, _MockLogger()),
      );

  Future<List<TravelDocument>> all(DemoTravelDocumentsRepository repository) =>
      repository.getAll().then((r) => r.getOrElse((f) => fail('$f')));

  setUpAll(() => registerFallbackValue(TravelDocumentsModel.fromDomain([])));

  group('nothing done in a demo is written or removed', () {
    late _MockDataSource source;

    for (final (name, stored)
        in <(String, Either<StorageFailure, Option<TravelDocumentsModel>>)>[
          (
            'saved documents',
            right(some(TravelDocumentsModel.fromDomain([passport, visa]))),
          ),
          ('unreadable data', left(const StorageFailure.corrupted())),
          ('storage that fails', left(const StorageFailure.unavailable())),
        ]) {
      test('with $name', () async {
        source = _MockDataSource();
        when(source.read).thenAnswer((_) async => stored);
        final repository = over(source);
        final save = SaveTravelDocument(repository);
        final delete = DeleteTravelDocument(repository);

        await repository.startDemo();
        expect((await save(permit)).isRight(), isTrue);
        expect((await save(passport)).isRight(), isTrue);
        expect((await delete(permit.id)).isRight(), isTrue);
        final _ = await repository.copyStored();
        expect((await delete(visa.id)).isRight(), isTrue);
        final aside = await repository.setAside();
        expect(aside.isRight(), isTrue);
        repository.endDemo();

        verifyNever(() => source.write(any()));
        verifyNever(source.setAside);
      });
    }
  });

  group('with stored documents', () {
    late FakeStorage storage;
    late DemoTravelDocumentsRepository repository;

    setUp(() async {
      storage = FakeStorage();
      repository = over(TravelDocumentsLocalDataSourceImpl(storage));
      final saved = await repository.saveAll([passport, visa]);
      expect(saved.isRight(), isTrue);
    });

    test('starts empty, and ending brings them back as they were', () async {
      final before = Map.of(storage.data);
      expect(repository.mode, DocumentsMode.stored);

      await repository.startDemo();
      expect(repository.mode, DocumentsMode.demoCanCopy);
      expect(await all(repository), isEmpty);
      final saved = await repository.saveAll([permit]);
      expect(saved.isRight(), isTrue);
      expect(await all(repository), [permit]);

      repository.endDemo();
      expect(repository.mode, DocumentsMode.stored);
      expect(await all(repository), [passport, visa]);
      expect(storage.data, before);
    });

    test('starting again keeps the demo that is on', () async {
      await repository.startDemo();
      final _ = await repository.saveAll([permit]);
      await repository.startDemo();
      expect(await all(repository), [permit]);
    });

    test('copying adds them once, keeping what the demo had', () async {
      await repository.startDemo();
      final _ = await repository.saveAll([permit]);

      final copied = await repository.copyStored();
      expect(copied.getOrElse((f) => fail('$f')), [passport, visa, permit]);
      expect(repository.mode, DocumentsMode.demo);
      expect(await all(repository), [passport, visa, permit]);

      final deleted = await repository.saveAll([passport]);
      expect(deleted.isRight(), isTrue);
      final again = await repository.copyStored();
      expect(again.getOrElse((f) => fail('$f')), [passport, visa]);
    });

    test('a copy that cannot be read leaves the demo as it was', () async {
      await repository.startDemo();
      final _ = await repository.saveAll([permit]);
      storage.readFailure = some(const StorageFailure.unavailable());

      final copied = await repository.copyStored();
      expect(
        copied,
        left<TravelDocumentsFailure, List<TravelDocument>>(
          const TravelDocumentsFailure.storage(),
        ),
      );
      expect(repository.mode, DocumentsMode.demoCanCopy);
      expect(await all(repository), [permit]);
    });

    test('without a demo, copying only reads them', () async {
      final copied = await repository.copyStored();
      expect(copied.getOrElse((f) => fail('$f')), [passport, visa]);
      expect(repository.mode, DocumentsMode.stored);
    });

    test('without a demo, unreadable data is set aside as before', () async {
      expect((await repository.setAside()).isRight(), isTrue);
      expect(storage.data, hasLength(2));
    });
  });

  test('with no documents there is nothing to copy', () async {
    final repository = over(TravelDocumentsLocalDataSourceImpl(FakeStorage()));
    await repository.startDemo();
    expect(repository.mode, DocumentsMode.demo);
  });
}
