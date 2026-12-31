import 'dart:convert';

import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:visa_world_map/features/friends/data/models/share_code_model.dart';
import 'package:visa_world_map/features/friends/domain/failures/share_code_failure.dart';
import 'package:visa_world_map/features/friends/domain/repositories/i_share_codes.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';

/// [IShareCodes] as `VISADO1.` and the documents as JSON in base64url without
/// padding.
@LazySingleton(as: IShareCodes)
final class ShareCodesImpl implements IShareCodes {
  /// Creates codes whose documents get ids from [_ids].
  const new(this._ids);

  final IdGenerator _ids;

  static const String _version = '1';
  static final RegExp _code = RegExp(r'VISADO([0-9]+)\.([A-Za-z0-9_-]*)');

  @override
  String write(NonEmptyList<TravelDocument> documents) {
    final model = ShareCodeModel(
      documents: [
        for (final document in documents.items.take(IShareCodes.maxDocuments))
          SharedDocumentModel.fromDomain(document),
      ],
    );
    final bytes = utf8.encode(jsonEncode(model.toJson()));
    return 'VISADO$_version.${base64Url.encode(bytes).replaceAll('=', '')}';
  }

  @override
  Either<ShareCodeFailure, NonEmptyList<TravelDocument>> read(String text) {
    // Before anything looks through it.
    if (text.length > IShareCodes.maxTextLength) {
      return left(const ShareCodeFailure.damaged());
    }
    final found = _code.firstMatch(text);
    if (found == null) return left(const ShareCodeFailure.noCode());
    return switch ((found.group(1), found.group(2))) {
      (_version, final String body) => _decode(body),
      (final String version, _) when !version.startsWith('0') => left(
        const ShareCodeFailure.newerVersion(),
      ),
      _ => left(const ShareCodeFailure.damaged()),
    };
  }

  Either<ShareCodeFailure, NonEmptyList<TravelDocument>> _decode(String body) =>
      _textOf(body)
          .flatMap((json) => decodeJsonModel(json, ShareCodeModel.fromJson))
          .match(() => left(const ShareCodeFailure.damaged()), _documentsOf);

  /// The text in [body]; `None` when it is not base64 of UTF-8.
  static Option<String> _textOf(String body) {
    try {
      return Some(utf8.decode(base64Url.decode(base64Url.normalize(body))));
    } on FormatException {
      return const None();
    }
  }

  Either<ShareCodeFailure, NonEmptyList<TravelDocument>> _documentsOf(
    ShareCodeModel model,
  ) {
    if (model.documents.length > IShareCodes.maxDocuments) {
      return left(const ShareCodeFailure.damaged());
    }
    return Option.traverseList(
      model.documents,
      (document) => document.toDomain(_ids.next()),
    ).match(
      () => left(const ShareCodeFailure.damaged()),
      (documents) =>
          NonEmptyList.fromList(documents)
              .toEither(() => const ShareCodeFailure.noDocuments()),
    );
  }
}
