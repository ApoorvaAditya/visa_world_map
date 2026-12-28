import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/app_icon.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// Something that has a page of its own, in short: a day that matters, or a
/// visa to get.
class SummaryRow extends StatelessWidget {
  /// Creates the row.
  const new({
    required this.leading,
    required this.title,
    required this.lines,
    this.trailing,
    this.onTap,
    super.key,
  });

  /// Room for [leading], so that the words start in one line.
  static const double _leadingWidth = 42;

  /// Where the words start, for lines between rows.
  static double textStartOf(BuildContext context) => context.hasLargeText
      ? context.spacing.lg
      : context.spacing.lg + _leadingWidth + context.spacing.md;

  /// Picture or number before the words.
  final Widget leading;

  /// What it is.
  final String title;

  /// What matters about it.
  final List<Widget> lines;

  /// Number after the words.
  final Widget? trailing;

  /// Opens the page. `null` when there is nothing more to say.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final large = context.hasLargeText;
    return MergeSemantics(
      child: Semantics(
        button: onTap != null,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: context.spacing.lg,
              vertical: context.spacing.md,
            ),
            child: Flex(
              direction: large ? Axis.vertical : Axis.horizontal,
              crossAxisAlignment: large
                  ? CrossAxisAlignment.stretch
                  : CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              spacing: large ? context.spacing.sm : context.spacing.md,
              children: [
                if (large)
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: leading,
                  )
                else
                  ConstrainedBox(
                    constraints: const BoxConstraints(minWidth: _leadingWidth),
                    child: Center(widthFactor: 1, child: leading),
                  ),
                Flexible(
                  fit: large ? FlexFit.loose : FlexFit.tight,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    mainAxisSize: MainAxisSize.min,
                    spacing: context.spacing.xs,
                    children: [
                      Text(title, style: context.textTheme.titleLarge),
                      ...lines,
                    ],
                  ),
                ),
                ?trailing,
                if (onTap != null && !large)
                  Icon(
                    AppIcons.forward.of(context),
                    size: 16,
                    color: context.colorScheme.onSurfaceVariant,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
