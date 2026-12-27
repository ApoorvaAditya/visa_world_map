import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/adaptive_buttons.dart';
import 'package:visa_world_map/features/counter/presentation/routes/counter_route.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// Shown for unknown routes (bad deep links, typed web URLs) instead of a
/// crash or blank screen.
class NotFoundPage extends StatelessWidget {
  /// Creates the not-found page.
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.notFoundTitle)),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(context.spacing.md),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  l10n.notFoundMessage,
                  textAlign: TextAlign.center,
                  style: context.textTheme.bodyLarge,
                ),
                SizedBox(height: context.spacing.md),
                AdaptiveButton(
                  label: l10n.goHomeButtonLabel,
                  onPressed: () => const CounterRoute().go(context),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
