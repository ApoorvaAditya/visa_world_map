import 'package:visa_world_map/features/favorites/domain/failures/favorites_failure.dart';
import 'package:visa_world_map/l10n/l10n.dart';

/// Flutter-side mapping of [FavoritesFailure].
extension FavoritesFailureMessage on FavoritesFailure {
  /// Localized description of this failure.
  String message(AppLocalizations l10n) => switch (this) {
    FavoritesStorageFailure() => l10n.favoritesErrorStorage,
    FavoritesCorruptedDataFailure() => l10n.favoritesErrorCorruptedData,
  };
}
