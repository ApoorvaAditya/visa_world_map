import 'package:app_core/app_core.dart';
import 'package:app_core/testing.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:visa_world_map/features/travel_documents/application/delete_travel_document.dart';
import 'package:visa_world_map/features/travel_documents/application/get_travel_documents.dart';
import 'package:visa_world_map/features/travel_documents/application/save_travel_document.dart';
import 'package:visa_world_map/features/travel_documents/data/datasources/travel_documents_local_data_source_impl.dart';
import 'package:visa_world_map/features/travel_documents/data/repositories/demo_travel_documents_repository.dart';
import 'package:visa_world_map/features/travel_documents/data/repositories/travel_documents_repository_impl.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/travel_documents/domain/failures/travel_documents_failure.dart';
import 'package:visa_world_map/features/travel_documents/domain/repositories/i_demo_travel_documents_repository.dart';
import 'package:visa_world_map/features/travel_documents/presentation/bloc/travel_documents_bloc.dart';

import '../../../../helpers/fixtures.dart';

class _MockRepository extends Mock implements IDemoTravelDocumentsRepository;

// The use cases are thin, so the bloc is tested together with them.
class _MockLogger extends Mock implements AppLogger;

void main() {
  late _MockRepository repository;
  final passport = passportOf('IND');
  final visa = visaOf('USA', expiry: '2027-03-14');

  setUpAll(() => registerFallbackValue(<TravelDocument>[]));

  setUp(() {
    repository = _MockRepository();
    when(() => repository.mode).thenReturn(DocumentsMode.stored);
    when(() => repository.endDemo()).thenReturn(unit);
    when(() => repository.getAll())
        .thenAnswer((_) async => right([passport, visa]));
    when(() => repository.saveAll(any())).thenAnswer((_) async => right(unit));
    when(() => repository.setAside()).thenAnswer((_) async => right(unit));
  });

  TravelDocumentsBloc build() => TravelDocumentsBloc(
    GetTravelDocuments(repository),
    SaveTravelDocument(repository),
    DeleteTravelDocument(repository),
    repository,
  );

  blocTest<TravelDocumentsBloc, TravelDocumentsState>(
    'loads the saved documents',
    build: build,
    act: (bloc) => bloc.add(const TravelDocumentsEvent.started()),
    expect: () => [
      TravelDocumentsState.ready([passport, visa].lock),
    ],
  );

  blocTest<TravelDocumentsBloc, TravelDocumentsState>(
    'adds a new document at the end',
    build: build,
    act: (bloc) => bloc.add(TravelDocumentsEvent.saved(permitOf('FRA'))),
    expect: () => [
      TravelDocumentsState.ready([passport, visa, permitOf('FRA')].lock),
    ],
  );

  blocTest<TravelDocumentsBloc, TravelDocumentsState>(
    'replaces a document with the same id in place',
    build: build,
    act: (bloc) => bloc.add(
      TravelDocumentsEvent.saved(passportOf('IND', expiry: '2031-01-01')),
    ),
    expect: () => [
      TravelDocumentsState.ready(
        [passportOf('IND', expiry: '2031-01-01'), visa].lock,
      ),
    ],
  );

  blocTest<TravelDocumentsBloc, TravelDocumentsState>(
    'deletes a document',
    build: build,
    act: (bloc) => bloc.add(TravelDocumentsEvent.deleted(visa.id)),
    expect: () => [
      TravelDocumentsState.ready([passport].lock),
    ],
    verify: (_) => verify(() => repository.saveAll([passport])).called(1),
  );

  blocTest<TravelDocumentsBloc, TravelDocumentsState>(
    'keeps the last good documents when saving fails',
    setUp: () => when(() => repository.saveAll(any()))
        .thenAnswer((_) async => left(const TravelDocumentsFailure.storage())),
    build: build,
    seed: () => TravelDocumentsState.ready([passport, visa].lock),
    act: (bloc) => bloc.add(TravelDocumentsEvent.deleted(visa.id)),
    expect: () => [
      TravelDocumentsState.ready(
        [passport, visa].lock,
        failure: const Some(TravelDocumentsFailure.storage()),
      ),
    ],
  );

  blocTest<TravelDocumentsBloc, TravelDocumentsState>(
    'starts over when the saved documents cannot be read',
    setUp: () => when(() => repository.getAll()).thenAnswer(
      (_) async => left(const TravelDocumentsFailure.corruptedData()),
    ),
    build: build,
    act: (bloc) => bloc
      ..add(const TravelDocumentsEvent.started())
      ..add(TravelDocumentsEvent.saved(passport)),
    expect: () => [
      const TravelDocumentsState.unavailable(
        TravelDocumentsFailure.corruptedData(),
      ),
      TravelDocumentsState.ready([passport].lock),
    ],
    verify: (_) => verifyInOrder([
      () => repository.setAside(),
      () => repository.saveAll([passport]),
    ]),
  );

  blocTest<TravelDocumentsBloc, TravelDocumentsState>(
    'does not save over damaged documents without a copy of them',
    setUp: () {
      when(() => repository.getAll()).thenAnswer(
        (_) async => left(const TravelDocumentsFailure.corruptedData()),
      );
      when(
        () => repository.setAside(),
      ).thenAnswer((_) async => left(const TravelDocumentsFailure.storage()));
    },
    build: build,
    act: (bloc) => bloc.add(TravelDocumentsEvent.saved(passport)),
    expect: () => [
      const TravelDocumentsState.unavailable(TravelDocumentsFailure.storage()),
    ],
    verify: (_) => verifyNever(() => repository.saveAll(any())),
  );

  blocTest<TravelDocumentsBloc, TravelDocumentsState>(
    'does not save over documents that storage failed to read',
    setUp: () => when(() => repository.getAll())
        .thenAnswer((_) async => left(const TravelDocumentsFailure.storage())),
    build: build,
    act: (bloc) => bloc.add(TravelDocumentsEvent.saved(passport)),
    expect: () => [
      const TravelDocumentsState.unavailable(TravelDocumentsFailure.storage()),
    ],
    verify: (_) => verifyNever(() => repository.saveAll(any())),
  );

  group('demo mode', () {
    late FakeStorage storage;
    late DemoTravelDocumentsRepository demo;

    setUp(() async {
      storage = FakeStorage();
      demo = DemoTravelDocumentsRepository(
        TravelDocumentsRepositoryImpl(
          TravelDocumentsLocalDataSourceImpl(storage),
          _MockLogger(),
        ),
      );
      final saved = await demo.saveAll([passport, visa]);
      expect(saved.isRight(), isTrue);
    });

    TravelDocumentsBloc demoBloc() => TravelDocumentsBloc(
      GetTravelDocuments(demo),
      SaveTravelDocument(demo),
      DeleteTravelDocument(demo),
      demo,
    );

    final real = TravelDocumentsState.ready([passport, visa].lock);
    TravelDocumentsState inDemo(
      List<TravelDocument> documents, {
      DocumentsMode mode = DocumentsMode.demoCanCopy,
    }) => TravelDocumentsState.ready(documents.lock, mode: mode);
    final permit = permitOf('FRA');

    blocTest<TravelDocumentsBloc, TravelDocumentsState>(
      'start, edit, copy and end, one after the other',
      build: demoBloc,
      act: (bloc) => bloc
        ..add(const TravelDocumentsEvent.started())
        ..add(const TravelDocumentsEvent.demoStarted())
        ..add(TravelDocumentsEvent.saved(permit))
        ..add(const TravelDocumentsEvent.demoCopied())
        ..add(const TravelDocumentsEvent.demoCopied())
        ..add(TravelDocumentsEvent.deleted(visa.id))
        ..add(const TravelDocumentsEvent.demoEnded())
        ..add(const TravelDocumentsEvent.demoEnded()),
      expect: () => [
        real,
        inDemo([]),
        inDemo([permit]),
        inDemo([passport, visa, permit], mode: DocumentsMode.demo),
        inDemo([passport, permit], mode: DocumentsMode.demo),
        real,
      ],
      verify: (_) async => expect(
        (await demo.getAll()).getOrElse((f) => fail('$f')),
        [passport, visa],
      ),
    );

    blocTest<TravelDocumentsBloc, TravelDocumentsState>(
      'what is saved after the demo ended is stored',
      build: demoBloc,
      act: (bloc) => bloc
        ..add(const TravelDocumentsEvent.demoStarted())
        ..add(const TravelDocumentsEvent.demoEnded())
        ..add(TravelDocumentsEvent.saved(permit)),
      expect: () => [
        inDemo([]),
        real,
        TravelDocumentsState.ready([passport, visa, permit].lock),
      ],
    );

    blocTest<TravelDocumentsBloc, TravelDocumentsState>(
      'loading again ends a demo',
      build: demoBloc,
      act: (bloc) => bloc
        ..add(const TravelDocumentsEvent.demoStarted())
        ..add(const TravelDocumentsEvent.started()),
      expect: () => [inDemo([]), real],
    );

    blocTest<TravelDocumentsBloc, TravelDocumentsState>(
      'a copy that fails keeps the documents of the demo',
      build: demoBloc,
      act: (bloc) async {
        bloc.add(const TravelDocumentsEvent.demoStarted());
        await bloc.stream.first;
        storage.readFailure = some(const StorageFailure.unavailable());
        bloc.add(const TravelDocumentsEvent.demoCopied());
      },
      expect: () => [
        inDemo([]),
        const TravelDocumentsState.ready(
          IListConst([]),
          failure: Some(TravelDocumentsFailure.storage()),
          mode: DocumentsMode.demoCanCopy,
        ),
      ],
    );

    blocTest<TravelDocumentsBloc, TravelDocumentsState>(
      'ends even when the saved documents cannot be read, without showing '
      'those of the demo',
      build: demoBloc,
      act: (bloc) async {
        bloc
          ..add(const TravelDocumentsEvent.demoStarted())
          ..add(TravelDocumentsEvent.saved(permit));
        await bloc.stream.take(2).last;
        storage.readFailure = some(const StorageFailure.unavailable());
        bloc.add(const TravelDocumentsEvent.demoEnded());
      },
      expect: () => [
        inDemo([]),
        inDemo([permit]),
        const TravelDocumentsState.unavailable(
          TravelDocumentsFailure.storage(),
        ),
      ],
      verify: (_) => expect(demo.mode, DocumentsMode.stored),
    );

    blocTest<TravelDocumentsBloc, TravelDocumentsState>(
      'starts when the saved documents cannot be read, and stores nothing',
      setUp: () =>
          storage.readFailure = some(const StorageFailure.unavailable()),
      build: demoBloc,
      act: (bloc) => bloc
        ..add(const TravelDocumentsEvent.started())
        ..add(const TravelDocumentsEvent.demoStarted())
        ..add(TravelDocumentsEvent.saved(permit)),
      expect: () => [
        const TravelDocumentsState.unavailable(
          TravelDocumentsFailure.storage(),
        ),
        inDemo([]),
        inDemo([permit]),
      ],
    );
  });
}
