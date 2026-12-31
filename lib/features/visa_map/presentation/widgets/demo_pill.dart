import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/app_icon.dart';
import 'package:visa_world_map/design_system/glass.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// Says that the demo mode is on: what the map shows are not the user's
/// documents. A tap ends it.
class DemoPill extends StatelessWidget {
  /// Creates the pill.
  const new({required this.onEnd, super.key});

  /// Ends the demo.
  final VoidCallback onEnd;

  @override
  Widget build(BuildContext context) => Align(
    alignment: AlignmentDirectional.centerStart,
    child: SolidPanel(
      radius: context.sizes.control / 2,
      child: Tooltip(
        message: context.l10n.demoEnd,
        child: MergeSemantics(
          child: Semantics(
            button: true,
            child: InkWell(
              onTap: onEnd,
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: context.sizes.control),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: context.mapTokens.bannerPadding,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    spacing: context.spacing.sm,
                    children: [
                      Flexible(
                        child: Text(
                          context.l10n.demoLabel,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: context.textTheme.titleSmall,
                        ),
                      ),
                      Icon(
                        AppIcons.close.of(context),
                        size: context.sizes.iconSm,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  );
}
