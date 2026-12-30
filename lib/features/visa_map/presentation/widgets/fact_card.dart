import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/localized_text.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// A group of facts about a country, with lines between them.
class FactCard extends StatelessWidget {
  /// Creates the card.
  const new({required this.children, this.title, this.tint, super.key});

  /// The facts.
  final List<Widget> children;

  /// Heading above the card.
  final String? title;

  /// Colours the card a little, for the answer itself.
  final Color? tint;

  @override
  Widget build(BuildContext context) {
    final onSurface = context.colorScheme.onSurface;
    return Padding(
      padding: EdgeInsets.only(bottom: context.spacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: context.spacing.sm,
        children: [
          if (title case final title?)
            Padding(
              padding: EdgeInsets.only(
                // In line with the text on the card.
                left: context.spacing.md,
                right: context.spacing.md,
                top: context.spacing.sm,
              ),
              child: Semantics(
                header: true,
                child: Text(title, style: context.textTheme.titleMedium),
              ),
            ),
          DecoratedBox(
            decoration: ShapeDecoration(
              shape: RoundedSuperellipseBorder(
                borderRadius: BorderRadius.circular(
                  context.mapTokens.factCardRadius,
                ),
              ),
              color:
                  tint?.withValues(alpha: context.mapTokens.tintOpacity) ??
                  onSurface.withValues(alpha: context.mapTokens.fillOpacity),
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: context.spacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final (index, child) in children.indexed) ...[
                    if (index > 0)
                      Divider(
                        height: context.strokes.divider,
                        thickness: context.strokes.hairline,
                        color: onSurface.withValues(
                          alpha: context.mapTokens.dividerOpacity,
                        ),
                      ),
                    Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: context.mapTokens.factPadding,
                      ),
                      child: child,
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// A detail below a fact, in quieter type.
class FactDetail extends StatelessWidget {
  /// Creates the detail.
  const new(this.text, {this.maxLines, super.key});

  /// The detail.
  final String text;

  /// Where it is cut off, if anywhere.
  final int? maxLines;

  @override
  Widget build(BuildContext context) => Text(
    text,
    maxLines: maxLines,
    overflow: maxLines == null ? null : TextOverflow.ellipsis,
    style: context.textTheme.bodyMedium?.copyWith(
      color: context.colorScheme.onSurfaceVariant,
    ),
  );
}

/// What a rule asks for that the app cannot check, in the user's language.
class FactCondition extends StatelessWidget {
  /// Creates the detail.
  const new(this.condition, {super.key});

  /// What the rule says.
  final LocalizedText condition;

  @override
  Widget build(BuildContext context) => FactDetail(
    condition.inLanguage(Localizations.localeOf(context).languageCode),
  );
}
