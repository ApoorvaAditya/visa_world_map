import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/app_icon.dart';
import 'package:visa_world_map/design_system/grouped_list.dart';
import 'package:visa_world_map/features/travel_documents/domain/repositories/i_demo_travel_documents_repository.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// What has no tab of its own in the bar. A sliver.
class MoreTab extends StatelessWidget {
  /// Creates the list.
  const new({
    required this.onTimeline,
    required this.onPlan,
    required this.onTrip,
    required this.onFriends,
    required this.demo,
    required this.onDemoChanged,
    required this.onCopy,
    super.key,
  });

  /// Opens the timeline.
  final VoidCallback onTimeline;

  /// Opens the plan.
  final VoidCallback onPlan;

  /// Opens the check of a trip.
  final VoidCallback onTrip;

  /// Opens the comparison with friends.
  final VoidCallback onFriends;

  /// Whether the demo mode is on, and what can be done in it.
  final DocumentsMode demo;

  /// Starts or ends the demo.
  final ValueChanged<bool> onDemoChanged;

  /// Puts the user's documents into the demo.
  final VoidCallback onCopy;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return SliverPadding(
      padding: EdgeInsets.symmetric(horizontal: context.spacing.md),
      sliver: SliverToBoxAdapter(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            GroupedSection(
              children: [
                for (final (icon, title, subtitle, onTap) in [
                  (
                    AppIcons.timeline,
                    l10n.tabTimeline,
                    l10n.timelineSubtitle,
                    onTimeline,
                  ),
                  (AppIcons.plan, l10n.planTitle, l10n.planSubtitle, onPlan),
                  (AppIcons.flight, l10n.tripTitle, l10n.tripSubtitle, onTrip),
                  (
                    AppIcons.friends,
                    l10n.friendsTitle,
                    l10n.friendsSubtitle,
                    onFriends,
                  ),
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
            GroupedSection(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    GroupedRow.toggle(
                      leading: Icon(
                        AppIcons.demo.of(context),
                        size: context.sizes.iconLg,
                      ),
                      title: Text(l10n.demoMode),
                      subtitle: Text(l10n.demoModeSubtitle),
                      isOn: demo.isDemo,
                      onChanged: onDemoChanged,
                    ),
                    _FadeIn(
                      child: demo == DocumentsMode.demoCanCopy
                          ? Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                const GroupedDivider(),
                                GroupedRow(
                                  leading: Icon(
                                    AppIcons.copy.of(context),
                                    size: context.sizes.iconLg,
                                  ),
                                  title: Text(l10n.demoCopyDocuments),
                                  onTap: onCopy,
                                ),
                              ],
                            )
                          : null,
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Fades its child in, and back out, while the card makes room for it.
class _FadeIn extends StatelessWidget {
  const new({required this.child});

  /// `null` while there is nothing to show.
  final Widget? child;

  @override
  Widget build(BuildContext context) => AnimatedSwitcher(
    duration: MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : context.mapTokens.slide,
    switchInCurve: Curves.easeOutCubic,
    switchOutCurve: Curves.easeInCubic,
    transitionBuilder: (child, animation) => SizeTransition(
      sizeFactor: animation,
      alignment: AlignmentDirectional.topStart,
      child: FadeTransition(opacity: animation, child: child),
    ),
    child: child ?? const SizedBox.shrink(key: ValueKey(_FadeIn)),
  );
}
