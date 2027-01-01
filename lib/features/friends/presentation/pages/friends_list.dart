import 'package:app_core/app_core.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/app_icon.dart';
import 'package:visa_world_map/design_system/glass.dart';
import 'package:visa_world_map/design_system/grouped_list.dart';
import 'package:visa_world_map/features/friends/application/friend_exchange.dart';
import 'package:visa_world_map/features/friends/domain/entities/friend.dart';
import 'package:visa_world_map/features/friends/domain/repositories/i_text_sharer.dart';
import 'package:visa_world_map/features/friends/presentation/bloc/friends_bloc.dart';
import 'package:visa_world_map/features/friends/presentation/l10n/friends_presentation.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/travel_documents/presentation/bloc/travel_documents_bloc.dart';
import 'package:visa_world_map/features/visa_map/presentation/routes/map_route.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// Your friends, how to add one, and how to share your documents with them.
/// A sliver.
class FriendsList extends HookWidget {
  /// Creates the list.
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    // Everyone is in, also a friend who is added later. Not stored.
    final leftOut = useState<ISet<UniqueId>>(const ISetConst({}));
    return SliverPadding(
      padding: EdgeInsets.symmetric(horizontal: context.spacing.md),
      sliver: SliverToBoxAdapter(
        child: BlocBuilder<FriendsBloc, FriendsState>(
          builder: (context, state) => switch (state) {
            FriendsInitial() => const SizedBox.shrink(),
            FriendsReady(:final friends, :final failure) => Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Not while they could not be read: there may be some.
                if (friends.all.isEmpty && failure.isNone())
                  Padding(
                    padding: EdgeInsets.only(
                      left: context.spacing.md,
                      right: context.spacing.md,
                      bottom: context.spacing.lg,
                    ),
                    child: Text(context.l10n.friendsEmpty),
                  ),
                if (friends.all.isNotEmpty) ...[
                  GroupedSection(
                    footer: context.l10n.friendsChoose,
                    children: [
                      for (final friend in friends.all)
                        _FriendRow(
                          friend: friend,
                          isIn: !leftOut.value.contains(friend.id),
                          onToggle: () =>
                              leftOut.value = leftOut.value.toggle(friend.id),
                        ),
                    ],
                  ),
                  _CompareButton([
                    for (final friend in friends.all)
                      if (!leftOut.value.contains(friend.id)) friend.id,
                  ]),
                ],
                GroupedSection(
                  footer: context.l10n.friendsShareNote,
                  error: failure
                      .map((failure) => failure.message(context.l10n))
                      .toNullable(),
                  children: [
                    GroupedRow(
                      leading: Icon(
                        AppIcons.add.of(context),
                        size: context.sizes.iconLg,
                      ),
                      title: Text(context.l10n.friendsAdd),
                      trailing: Icon(AppIcons.forward.of(context)),
                      onTap: () => const NewFriendRoute().push<void>(context),
                    ),
                    const _ShareRow(),
                  ],
                ),
              ],
            ),
          },
        ),
      ),
    );
  }
}

/// A friend with a tick while they are compared, and a button to see only
/// them.
class _FriendRow extends StatelessWidget {
  const new({required this.friend, required this.isIn, required this.onToggle});

  final Friend friend;
  final bool isIn;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Expanded(
        child: GroupedRow.check(
          title: Text(friend.name.value),
          isChecked: isIn,
          onTap: onToggle,
        ),
      ),
      // Drawn by Flutter: a native button per row would slow the list down.
      IconButton(
        icon: Icon(AppIcons.forward.of(context)),
        tooltip: context.l10n.friendsAbout(friend.name.value),
        onPressed: () {
          uncoverGlobe(context);
          CompareRoute.of([friend.id]).push<void>(context).ignore();
        },
      ),
    ],
  );
}

class _CompareButton extends StatelessWidget {
  const new(this.ids);

  /// Who is ticked.
  final List<UniqueId> ids;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.only(bottom: context.spacing.xl),
    // Not an AdaptiveButton: a native view cannot lie on a drawer that
    // slides.
    child: FilledButton(
      onPressed: ids.isEmpty
          ? null
          : () {
              uncoverGlobe(context);
              CompareRoute.of(ids).push<void>(context).ignore();
            },
      child: Text(context.l10n.friendsCompare(ids.length)),
    ),
  );
}

/// Shares a code of your documents, or of those of the demo.
class _ShareRow extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final documents = context
        .select<TravelDocumentsBloc, Option<IList<TravelDocument>>>(
          (bloc) => switch (bloc.state) {
            TravelDocumentsReady(:final documents) => Some(documents),
            TravelDocumentsInitial() ||
            TravelDocumentsUnavailable() => const None(),
          },
        );
    final held = documents.flatMap(
      (documents) => NonEmptyList.fromList(documents.toList()),
    );
    return GroupedRow(
      leading: Icon(AppIcons.share.of(context), size: context.sizes.iconLg),
      title: Text(context.l10n.friendsShare),
      isEnabled: held.isSome(),
      onTap: () =>
          held.match(() {}, (documents) => _share(context, documents).ignore()),
    );
  }

  Future<void> _share(
    BuildContext context,
    NonEmptyList<TravelDocument> documents,
  ) async {
    final l10n = context.l10n;
    final messenger = ScaffoldMessenger.of(context);
    final result = await context.read<FriendExchange>().share(
      documents,
      message: l10n.friendsShareMessage,
      from: _originOf(context),
    );
    result.match(
      (failure) => messenger.showSnackBar(
        SnackBar(content: Text(failure.message(l10n))),
      ),
      (_) {},
    );
  }

  /// Where this row is on the screen.
  static Option<ShareOrigin> _originOf(BuildContext context) {
    if (context.findRenderObject() case final RenderBox box when box.hasSize) {
      final corner = box.localToGlobal(Offset.zero);
      return Some((
        left: corner.dx,
        top: corner.dy,
        width: box.size.width,
        height: box.size.height,
      ));
    }
    return const None();
  }
}
