import 'dart:async';

import 'package:alchemist/alchemist.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:leak_tracker_flutter_testing/leak_tracker_flutter_testing.dart';
import 'package:visa_world_map/design_system/ui_style.dart';

import 'helpers/fake_globe.dart';

/// Runs before every test file.
///
/// Golden tests use alchemist's CI mode only: text is drawn as solid blocks,
/// so goldens are identical on macOS, Linux and Windows. Platform goldens
/// (real fonts) differ per OS and are disabled.
///
/// Regenerate after intentional UI changes:
/// `fvm flutter test --update-goldens --tags golden`
Future<void> testExecutable(FutureOr<void> Function() testMain) {
  // Every widget test fails if it leaves behind a controller, focus node or
  // other disposable object that was never disposed, or one that is disposed
  // but still referenced after the test.
  LeakTesting.enable();
  // `cupertino_native_better` keeps these notifiers alive for as long as a
  // native view exists and does not dispose them when the view goes away.
  // Only these exact types are ignored: the footgun test already bans
  // creating `ValueNotifier`s by hand in the app.
  // `liquid_glass_widgets` keeps one 1x1 placeholder `Image` in a static
  // field for as long as the app runs. The app itself creates no `Image`s.
  // Flutter's own cache keeps the pictures of flags (`Image.asset`) after a
  // test, on purpose: they are shared by the whole app.
  LeakTesting.settings = LeakTesting.settings.withIgnored(
    notDisposed: const {
      'ValueNotifier<int>': null,
      'ValueNotifier<bool>': null,
      'ValueNotifier<Rect?>': null,
      'Image': null,
      'ImageStreamCompleterHandle': null,
      '_CachedImage': null,
      '_LiveImage': null,
      'ImageInfo': null,
    },
  );
  return AlchemistConfig.runWithConfig(
    // No `theme:` here: alchemist uses the legacy `flutter/material.dart`
    // ThemeData, a different type from material_ui's. Screens get the app
    // theme from `goldenScreen` (test/helpers/golden.dart) instead.
    config: const AlchemistConfig(
      platformGoldensConfig: PlatformGoldensConfig(enabled: false),
      // Edges between two pixels are blended a little differently on Linux,
      // where CI runs, than on a Mac.
      ciGoldensConfig: CiGoldensConfig(diffThreshold: 0.005),
    ),
    run: () async {
      setUp(FakeGlobe.install);
      // The same bar on every computer: CI runs on Linux, which has no Apple
      // controls. Tests of the native bar ask for it.
      setUp(() => debugHasNativeControls = false);
      await testMain();
    },
  );
}
