import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// ADR 0016 and 0018: screens use the wrappers in the design system, and only
/// one widget knows each globe.
void main() {
  for (final (package, wrapper) in [
    ('liquid_glass_widgets', 'lib/design_system/glass.dart'),
    ('mapkit_flutter', '$_globes/apple_globe.dart'),
    ('webview_flutter', '$_globes/globe_frame_native.dart'),
  ]) {
    test('only $wrapper knows $package', () {
      final users = [
        for (final file in Directory('lib').listSync(recursive: true))
          if (file is File &&
              file.path.endsWith('.dart') &&
              file.readAsStringSync().contains('package:$package/'))
            file.path,
      ];
      expect(users, [wrapper]);
    });
  }
}

const _globes = 'lib/features/visa_map/presentation/widgets';
