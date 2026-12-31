import 'package:visa_world_map/features/friends/domain/failures/exchange_failure.dart';
import 'package:visa_world_map/features/friends/domain/failures/friends_failure.dart';
import 'package:visa_world_map/features/friends/domain/failures/share_code_failure.dart';
import 'package:visa_world_map/l10n/l10n.dart';

/// Flutter-side mapping of [FriendsFailure].
extension FriendsFailureMessage on FriendsFailure {
  /// Localized description of this failure.
  String message(AppLocalizations l10n) => switch (this) {
    FriendsStorageFailure() => l10n.friendsErrorStorage,
    FriendsCorruptedDataFailure() => l10n.friendsErrorCorruptedData,
  };
}

/// Flutter-side mapping of [ShareCodeFailure].
extension ShareCodeFailureMessage on ShareCodeFailure {
  /// Localized description of this failure.
  String message(AppLocalizations l10n) => switch (this) {
    ShareCodeMissingFailure() => l10n.friendsCodeMissing,
    ShareCodeDamagedFailure() => l10n.friendsCodeDamaged,
    ShareCodeNewerFailure() => l10n.friendsCodeNewer,
    ShareCodeEmptyFailure() => l10n.friendsCodeEmpty,
  };
}

/// Flutter-side mapping of [ExchangeFailure].
extension ExchangeFailureMessage on ExchangeFailure {
  /// Localized description of this failure.
  String message(AppLocalizations l10n) => switch (this) {
    ExchangeSharingFailure() => l10n.friendsErrorSharing,
    ExchangeClipboardFailure() => l10n.friendsErrorClipboard,
  };
}
