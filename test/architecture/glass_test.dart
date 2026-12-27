import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// ADR 0016: screens use the wrappers in the design system.
void main() {
  test('only the design system knows the glass package', () {
    final users = [
      for (final file in Directory('lib').listSync(recursive: true))
        if (file is File &&
            file.path.endsWith('.dart') &&
            file.readAsStringSync().contains('package:liquid_glass_widgets/'))
          file.path,
    ];
    expect(users, ['lib/design_system/glass.dart']);
  });
}
