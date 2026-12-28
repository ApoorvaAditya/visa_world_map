import 'dart:math' show max;

import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/drawer_scaffold.dart';
import 'package:visa_world_map/design_system/glass.dart';
import 'package:visa_world_map/design_system/scroll_ink.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/fact_card.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// A page about places that change: a heading, a few lines, and lists.
class ChangesPage extends StatelessWidget {
  /// Creates the page.
  const new({
    required this.title,
    required this.lines,
    required this.sections,
    this.picture,
    this.action,
    super.key,
  });

  /// What changes them.
  final String title;

  /// Stands before the title.
  final Widget? picture;

  /// A button next to the cross.
  final Widget? action;

  /// What to know about it.
  final List<String> lines;

  /// The places. Slivers.
  final List<Widget> sections;

  @override
  Widget build(BuildContext context) => FitsDrawer(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DrawerBar(
          action: action,
          child: DrawerHeading(title, picture: picture),
        ),
        Flexible(
          child: ScrollInk(
            child: CustomScrollView(
              shrinkWrap: true,
              slivers: [
                SliverPadding(
                  padding: EdgeInsets.fromLTRB(
                    context.spacing.lg,
                    context.spacing.xs,
                    context.spacing.lg,
                    context.spacing.sm,
                  ),
                  sliver: SliverList.separated(
                    itemCount: lines.length,
                    separatorBuilder: (context, _) =>
                        SizedBox(height: context.spacing.xs),
                    itemBuilder: (context, index) => FactDetail(lines[index]),
                  ),
                ),
                ...sections,
                SliverPadding(
                  padding: EdgeInsets.only(
                    bottom: max(
                      context.spacing.lg,
                      MediaQuery.paddingOf(context).bottom,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}
