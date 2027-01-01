import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/drawer_scaffold.dart';
import 'package:visa_world_map/features/travel_documents/presentation/widgets/documents_notice.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/map_ready_builder.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/plan_list.dart';
import 'package:visa_world_map/l10n/l10n.dart';

/// Which visa or residence permit to get next.
class PlanPage extends StatelessWidget {
  /// Creates the page.
  const new({super.key});

  @override
  Widget build(BuildContext context) => MapReadyBuilder(
    builder: (context, view) => DrawerList(
      bar: DrawerTitleBar(title: context.l10n.planTitle),
      slivers: [
        const SliverToBoxAdapter(child: DocumentsNotice()),
        PlanList(view: view),
      ],
    ),
  );
}
