import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/app_icon.dart';
import 'package:visa_world_map/design_system/grouped_list.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// What has no tab of its own in the bar. A sliver.
class MoreTab extends StatelessWidget {
  /// Creates the list.
  const new({required this.onTimeline, required this.onPlan, super.key});

  /// Opens the timeline.
  final VoidCallback onTimeline;

  /// Opens the plan.
  final VoidCallback onPlan;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return SliverPadding(
      padding: EdgeInsets.symmetric(horizontal: context.spacing.md),
      sliver: SliverToBoxAdapter(
        child: GroupedSection(
          children: [
            for (final (icon, title, subtitle, onTap) in [
              (
                AppIcons.timeline,
                l10n.tabTimeline,
                l10n.timelineSubtitle,
                onTimeline,
              ),
              (AppIcons.plan, l10n.planTitle, l10n.planSubtitle, onPlan),
            ])
              GroupedRow(
                leading: Icon(icon.of(context), size: context.sizes.iconLg),
                title: Text(title),
                subtitle: Text(subtitle),
                trailing: Icon(AppIcons.forward.of(context)),
                onTap: onTap,
              ),
          ],
        ),
      ),
    );
  }
}
