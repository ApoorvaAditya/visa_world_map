import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:visa_world_map/features/friends/domain/entities/friend.dart';
import 'package:visa_world_map/features/friends/domain/failures/exchange_failure.dart';
import 'package:visa_world_map/features/friends/domain/failures/friends_failure.dart';
import 'package:visa_world_map/features/friends/domain/failures/share_code_failure.dart';
import 'package:visa_world_map/features/visa_map/presentation/l10n/visa_map_presentation.dart';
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

/// How many friends [groupLabel] names before it only counts them.
const int _named = 3;

/// You and [friends], in few enough words for a line or two: "You, Amy and
/// Ben", or "You, Amy and 4 others".
String groupLabel(AppLocalizations l10n, IList<Friend> friends) =>
    switch ([for (final friend in friends) friend.name.value]) {
      [final first, ...final others] when friends.length > _named =>
        l10n.friendsOthers('${l10n.friendsYouName}, $first', others.length),
      final names => joinAnd(l10n, [l10n.friendsYouName, ...names]),
    };
