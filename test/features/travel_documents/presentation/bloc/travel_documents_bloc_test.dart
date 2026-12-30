import 'package:bloc_test/bloc_test.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:visa_world_map/features/travel_documents/application/delete_travel_document.dart';
import 'package:visa_world_map/features/travel_documents/application/get_travel_documents.dart';
import 'package:visa_world_map/features/travel_documents/application/save_travel_document.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/travel_documents/domain/failures/travel_documents_failure.dart';
import 'package:visa_world_map/features/travel_documents/domain/repositories/i_travel_documents_repository.dart';
import 'package:visa_world_map/features/travel_documents/presentation/bloc/travel_documents_bloc.dart';

import '../../../../helpers/fixtures.dart';

class _MockRepository extends Mock implements ITravelDocumentsRepository;

// The use cases are thin, so the bloc is tested together with them.
void main() {
  late _MockRepository repository;
  final passport = passportOf('IND');
  final visa = visaOf('USA', expiry: '2027-03-14');

  setUpAll(() => registerFallbackValue(<TravelDocument>[]));

  setUp(() {
    repository = _MockRepository();
    when(() => repository.getAll())
        .thenAnswer((_) async => right([passport, visa]));
    when(() => repository.saveAll(any())).thenAnswer((_) async => right(unit));
    when(() => repository.setAside()).thenAnswer((_) async => right(unit));
  });

  TravelDocumentsBloc build() => TravelDocumentsBloc(
    GetTravelDocuments(repository),
    SaveTravelDocument(repository),
    DeleteTravelDocument(repository),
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
}
