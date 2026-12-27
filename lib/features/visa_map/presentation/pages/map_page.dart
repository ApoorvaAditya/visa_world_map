import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/adaptive_buttons.dart';
import 'package:visa_world_map/design_system/app_icon.dart';
import 'package:visa_world_map/features/settings/presentation/routes/settings_route.dart';
import 'package:visa_world_map/l10n/l10n.dart';

/// The home screen: the world map.
class MapPage extends StatelessWidget {
  /// Creates the map page.
  const new({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text(context.l10n.appTitle),
      actions: [
        AdaptiveIconButton(
          icon: AppIcons.settings,
          label: context.l10n.settingsOpenTooltip,
          onPressed: () => const SettingsRoute().push<void>(context),
        ),
      ],
    ),
  );
}
