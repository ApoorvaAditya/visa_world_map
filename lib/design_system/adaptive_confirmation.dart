import 'package:cupertino_ui/cupertino_ui.dart'
    show CupertinoAlertDialog, CupertinoDialogAction, showCupertinoDialog;
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/ui_style.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// Asks before something is deleted: an alert on Apple platforms, a Material
/// dialog elsewhere.
///
/// Only a tap on [confirmLabel] gives `true`.
Future<bool> confirmDeletion(
  BuildContext context, {
  required String title,
  required String message,
  required String confirmLabel,
  required String cancelLabel,
}) async {
  final confirmed = await switch (UiStyle.of(context)) {
    UiStyle.apple || UiStyle.appleDrawn => showCupertinoDialog<bool>(
      context: context,
      // Its blur does not reach native views and the globe of the web, so what
      // lies below would shine through it.
      barrierColor: context.colorScheme.scrim.withValues(
        alpha: context.mapTokens.dialogScrimOpacity,
      ),
      builder: (context) => CupertinoAlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          CupertinoDialogAction(
            isDefaultAction: true,
            onPressed: () => Navigator.pop(context, false),
            child: Text(cancelLabel),
          ),
          CupertinoDialogAction(
            isDestructiveAction: true,
            onPressed: () => Navigator.pop(context, true),
            child: Text(confirmLabel),
          ),
        ],
      ),
    ),
    UiStyle.material => showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(cancelLabel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(confirmLabel),
          ),
        ],
      ),
    ),
  };
  return confirmed ?? false;
}
