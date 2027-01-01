import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/drawer_scaffold.dart';
import 'package:visa_world_map/features/friends/presentation/pages/friends_list.dart';
import 'package:visa_world_map/features/travel_documents/presentation/widgets/documents_notice.dart';
import 'package:visa_world_map/l10n/l10n.dart';

/// Your friends, and whom of them to compare with.
class FriendsPage extends StatelessWidget {
  /// Creates the page.
  const new({super.key});

  @override
  Widget build(BuildContext context) => DrawerList(
    bar: DrawerTitleBar(title: context.l10n.friendsTitle),
    slivers: const [
      SliverToBoxAdapter(child: DocumentsNotice()),
      FriendsList(),
    ],
  );
}
