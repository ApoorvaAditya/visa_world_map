import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/features/travel_documents/presentation/widgets/documents_notice.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/map_ready_builder.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/timeline_view.dart';
import 'package:visa_world_map/l10n/l10n.dart';

/// What has changed and what will, while the globe shows the day that is
/// picked.
class TimelinePage extends StatelessWidget {
  /// Creates the page.
  const new({super.key});

  @override
  Widget build(BuildContext context) => Semantics(
    // The day stands where others have their name.
    scopesRoute: true,
    namesRoute: true,
    explicitChildNodes: true,
    label: context.l10n.tabTimeline,
    child: MapReadyBuilder(
      builder: (context, view) =>
          TimelineView(view: view, notice: const DocumentsNotice()),
    ),
  );
}
