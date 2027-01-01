import 'package:app_core/app_core.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/features/friends/domain/entities/friend.dart';
import 'package:visa_world_map/features/friends/domain/services/compare_access.dart';
import 'package:visa_world_map/features/friends/presentation/bloc/friends_bloc.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/map_view.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/access_status.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/status_filter.dart';

/// The filters over the globe while you are compared with friends. They count
/// the places by the hardest way in of the group, like the list does.
///
/// Nothing while the app knows too little about somebody to compare.
class GroupFilter extends HookWidget {
  /// Creates the filters of the comparison with the friends with [ids].
  const new({
    required this.ids,
    required this.view,
    required this.filter,
    super.key,
  });

  /// Which friends; those who are not there are left out.
  final ISet<UniqueId> ids;

  /// What the map shows.
  final MapView view;

  /// Which ways in show. Empty shows everything.
  final ValueNotifier<ISet<AccessStatus>> filter;

  @override
  Widget build(BuildContext context) {
    final friends = context.select<FriendsBloc, IList<Friend>>(
      (bloc) => bloc.state.inEffect.withIds(ids),
    );
    final on = useValueListenable(filter);
    return NonEmptyList.fromList(friends.unlock)
        .filter((friends) => isComparable(view, friends))
        .match(() => const SizedBox.shrink(), (friends) {
          final comparison = context.read<AccessComparer>().compare(
            view,
            friends,
          );
          return FilterRow(
            counts: [
              for (final way in AccessStatus.groups)
                if (comparison.of(way).length case final count
                    when count > 0 || on.contains(way))
                  (way, count),
            ],
            filter: on,
            onToggled: (way) =>
                filter.value = on.contains(way) ? on.remove(way) : on.add(way),
            onCleared: () => filter.value = const ISetConst({}),
          );
        });
  }
}
