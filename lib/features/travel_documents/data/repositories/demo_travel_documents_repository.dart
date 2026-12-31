import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:visa_world_map/features/travel_documents/data/travel_documents_data_module.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/travel_documents/domain/failures/travel_documents_failure.dart';
import 'package:visa_world_map/features/travel_documents/domain/repositories/i_demo_travel_documents_repository.dart';
import 'package:visa_world_map/features/travel_documents/domain/repositories/i_travel_documents_repository.dart';

/// What a demo holds.
typedef _Demo = ({IList<TravelDocument> documents, bool canCopy});

/// [IDemoTravelDocumentsRepository] on top of the repository of the saved
/// documents, which it only reads while a demo is on.
@LazySingleton(as: IDemoTravelDocumentsRepository)
final class DemoTravelDocumentsRepository
    implements IDemoTravelDocumentsRepository {
  /// Creates the repository in front of [_stored].
  new(@Named(storedTravelDocuments) this._stored);

  final ITravelDocumentsRepository _stored;

  /// The demo, while one is on.
  Option<_Demo> _demo = const None();

  @override
  DocumentsMode get mode => _demo.match(
    () => DocumentsMode.stored,
    (demo) => demo.canCopy ? DocumentsMode.demoCanCopy : DocumentsMode.demo,
  );

  @override
  Future<Unit> startDemo() async {
    if (_demo.isNone()) {
      // Saved documents that cannot be read may be readable when copied.
      final canCopy = (await _stored.getAll()).match(
        (_) => true,
        (documents) => documents.isNotEmpty,
      );
      _demo = some((documents: const IListConst([]), canCopy: canCopy));
    }
    return unit;
  }

  @override
  Unit endDemo() {
    _demo = const None();
    return unit;
  }

  @override
  Future<Either<TravelDocumentsFailure, List<TravelDocument>>>
  copyStored() async {
    final saved = await _stored.getAll();
    return _demo.match<Either<TravelDocumentsFailure, List<TravelDocument>>>(
      () => saved,
      (demo) => saved.map((documents) {
        final ids = {for (final document in documents) document.id};
        final merged = [
          ...documents,
          ...demo.documents.where((document) => !ids.contains(document.id)),
        ];
        _demo = some((documents: merged.lock, canCopy: false));
        return merged;
      }),
    );
  }

  @override
  Future<Either<TravelDocumentsFailure, List<TravelDocument>>> getAll() => _demo
      .match(_stored.getAll, (demo) async => right(demo.documents.toList()));

  @override
  Future<Either<TravelDocumentsFailure, Unit>> setAside() =>
      _demo.match(_stored.setAside, (_) => Future.syncValue(right(unit)));

  @override
  Future<Either<TravelDocumentsFailure, Unit>> saveAll(
    List<TravelDocument> documents,
  ) => _demo.match(() => _stored.saveAll(documents), (demo) {
    _demo = some((documents: documents.lock, canCopy: demo.canCopy));
    return Future.syncValue(right(unit));
  });
}
