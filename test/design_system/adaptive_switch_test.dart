import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/adaptive_switch.dart';
import 'package:visa_world_map/theme/app_theme.dart';

import '../helpers/pump_app.dart';

void main() {
  for (final (platform, type) in [
    (TargetPlatform.iOS, CupertinoSwitch),
    (TargetPlatform.android, Switch),
  ]) {
    testWidgets('switches on $platform', (tester) async {
      final changes = <bool>[];
      await tester.pumpApp(
        Scaffold(body: AdaptiveSwitch(value: false, onChanged: changes.add)),
        theme: AppTheme.standard().copyWith(platform: platform),
      );
      await tester.tap(find.byType(type));
      expect(changes, [true]);
    });
  }
}
