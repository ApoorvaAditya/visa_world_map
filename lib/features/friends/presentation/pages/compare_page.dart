import 'package:app_core/app_core.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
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
import 'package:visa_world_map/features/visa_map/domain/value_objects/access_status.dart';
import 'package:visa_world_map/features/visa_map/presentation/pages/map_overlay.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/changes_page.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/map_ready_builder.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// Where you and friends can all go, while the globe shows the hardest way in
/// of the group.
class ComparePage extends StatelessWidget {
  /// Creates the comparison with the friends with [ids].
  const new(this.ids, {super.key});

  /// Which friends; those who are not there are left out.
  final ISet<UniqueId> ids;

  @override
  Widget build(BuildContext context) => MapReadyBuilder(
    builder: (context, view) => BlocBuilder<FriendsBloc, FriendsState>(
      builder: (context, state) => switch (state) {
        FriendsInitial() => const SizedBox.shrink(),
        FriendsReady(:final friends) => _Found(
          friends: friends.withIds(ids),
          view: view,
        ),
      },
    ),
  );
}

class _Found extends HookWidget {
  const new({required this.friends, required this.view});

  final IList<Friend> friends;
  final MapView view;

  @override
  Widget build(BuildContext context) {
    // Kept while the drawer closes on a friend who has just been removed.
    final last = useRef(friends);
    if (friends.isNotEmpty) last.value = friends;
    final filter = MapOverlay.maybeOf(context)?.groupFilter;
    useListenable(filter);
    useEffect(() {
      // Every comparison starts with all there is.
      changeMapOverlay(
        context,
        (overlay) => overlay.groupFilter.value = const ISetConst({}),
      );
      return null;
    }, const []);
    final l10n = context.l10n;
    return NonEmptyList.fromList(last.value.unlock).match(
      () => ChangesPage(
        title: l10n.friendsTitle,
        lines: [l10n.friendsUnknown],
        sections: const [],
      ),
      (shown) {
        // One alone can be looked at, and removed.
        final only = shown.length == 1 ? shown.first : null;
        return ChangesPage(
          title: only?.name.value ?? l10n.friendsGroupTitle,
          picture: Icon(
            (only == null ? AppIcons.friends : AppIcons.person).of(context),
            size: context.sizes.iconXl,
          ),
          action: only == null
              ? null
              : DrawerIconButton(
                  icon: AppIcons.delete,
                  label: l10n.friendsDelete,
                  onPressed: () => _delete(context, only).ignore(),
                ),
          lines: const [],
          sections: [
            ComparisonSections(
              friends: shown,
              view: view,
              comparison: context.read<AccessComparer>().compare(view, shown),
              filter: filter?.value ?? const ISetConst(<AccessStatus>{}),
            ),
          ],
        );
      },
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
