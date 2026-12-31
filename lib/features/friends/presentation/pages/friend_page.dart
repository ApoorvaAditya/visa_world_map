import 'package:app_core/app_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/adaptive_confirmation.dart';
import 'package:visa_world_map/design_system/app_icon.dart';
import 'package:visa_world_map/design_system/drawer_scaffold.dart';
import 'package:visa_world_map/features/friends/domain/entities/friend.dart';
import 'package:visa_world_map/features/friends/domain/services/compare_access.dart';
import 'package:visa_world_map/features/friends/presentation/bloc/friends_bloc.dart';
import 'package:visa_world_map/features/friends/presentation/widgets/comparison_sections.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/map_view.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/changes_page.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/map_ready_builder.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// Where you and a friend can go, while the globe shows the harder way in for
/// the two of you.
class FriendPage extends StatelessWidget {
  /// Creates the comparison with the friend with [id].
  const new(this.id, {super.key});

  /// Which friend; `None` when the address makes no sense.
  final Option<UniqueId> id;

  @override
  Widget build(BuildContext context) => MapReadyBuilder(
    builder: (context, view) => BlocBuilder<FriendsBloc, FriendsState>(
      builder: (context, state) => switch (state) {
        FriendsInitial() => const SizedBox.shrink(),
        FriendsReady(:final friends) => _Found(
          friend: id.flatMap(friends.withId),
          view: view,
        ),
      },
    ),
  );
}

class _Found extends HookWidget {
  const new({required this.friend, required this.view});

  final Option<Friend> friend;
  final MapView view;

  @override
  Widget build(BuildContext context) {
    // Kept while the drawer closes on a friend who has just been removed.
    final last = useRef<Friend?>(null);
    last.value = friend.toNullable() ?? last.value;
    final l10n = context.l10n;
    final shown = last.value;
    if (shown == null) {
      return ChangesPage(
        title: l10n.friendsTitle,
        lines: [l10n.friendsUnknown],
        sections: const [],
      );
    }
    return ChangesPage(
      title: shown.name.value,
      picture: Icon(AppIcons.person.of(context), size: context.sizes.iconXl),
      action: DrawerIconButton(
        icon: AppIcons.delete,
        label: l10n.friendsDelete,
        onPressed: () => _delete(context, shown).ignore(),
      ),
      lines: const [],
      sections: [
        ComparisonSections(
          friend: shown,
          view: view,
          comparison: context.read<AccessComparer>().compare(view, shown),
        ),
      ],
    );
  }

  Future<void> _delete(BuildContext context, Friend friend) async {
    final l10n = context.l10n;
    final bloc = context.read<FriendsBloc>();
    final confirmed = await confirmDeletion(
      context,
      title: l10n.friendsDeleteTitle(friend.name.value),
      message: l10n.friendsDeleteMessage,
      confirmLabel: l10n.deleteButton,
      cancelLabel: l10n.cancelButton,
    );
    if (confirmed && context.mounted) {
      bloc.add(FriendsEvent.deleted(friend.id));
      context.pop();
    }
  }
}
