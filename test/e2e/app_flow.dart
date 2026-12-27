import 'package:cupertino_native_better/cupertino_native_better.dart'
    show CNButton, CNSegmentedControl;
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/app/app.dart';
import 'package:visa_world_map/bootstrap.dart';

/// Registers the end-to-end flow: start the real app (real DI, real storage),
/// change theme and language in settings, add a passport, restore.
///
/// Shared by the device run (`integration_test/app_test.dart`) and the
/// headless run (`test/e2e/app_flow_headless_test.dart`). The binding must
/// be the live `IntegrationTestWidgetsFlutterBinding`: the flow does real
/// disk I/O, which a fake-async test binding would never complete.
///
/// [beforeStart] runs first (the headless run stubs the OS plugins there).
/// The flow is independent of the device language and of values left over
/// from earlier runs.
void defineAppFlowTest({VoidCallback? beforeStart}) {
  testWidgets('settings apply app-wide', (tester) async {
    final semantics = tester.ensureSemantics();
    beforeStart?.call();

    // bootstrap installs app-wide error handlers; restore the test
    // framework's so failures are still reported to the test.
    final flutterOnError = FlutterError.onError;
    final platformOnError = PlatformDispatcher.instance.onError;
    final errorWidgetBuilder = ErrorWidget.builder;
    await bootstrap(() => const App());
    FlutterError.onError = flutterOnError;
    PlatformDispatcher.instance.onError = platformOnError;
    ErrorWidget.builder = errorWidgetBuilder;
    // Settings load through real disk I/O, which
    // pumpAndSettle does not wait for.
    await tester.pumpUntilFound(buttonLabelled('Open settings'));

    // Switch to English via its native name (works in any device language),
    // and to dark mode.
    await tester.pressButton('Open settings');
    await tester.pumpAndSettle();
    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();
    await tester.selectSegment('Dark');
    await tester.pumpAndSettle();
    expect(
      tester.widget<MaterialApp>(find.byType(MaterialApp)).themeMode,
      ThemeMode.dark,
    );
    await tester.pageBack();
    // Waits for the route transition to finish.
    await tester.pumpAndSettle();

    // Leave the device as we found it: follow the system again.
    await tester.pressButton('Open settings');
    await tester.pumpAndSettle();
    await tester.selectSegment('System default');
    await tester.pumpAndSettle();
    // The language option (the last "System default" on screen).
    // Not yet: the rest of the flow reads English.
    await tester.pageBack();
    await tester.pumpAndSettle();

    // An Indian passport fills the map.
    await tester.tap(find.text('Add your passport'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Choose a country'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'indi');
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(ListTile, 'India'));
    await tester.pumpAndSettle();
    await tester.pressButton('Save');
    await tester.pumpUntilFound(
      find.textContaining('places without an embassy visit'),
    );
    await tester.pumpAndSettle();

    // It is a card among the documents. Leave no trace of it.
    await tester.tap(find.text('Documents'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('No expiry date'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('No expiry date'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(buttonLabelled('Delete'));
    await tester.pumpAndSettle();
    await tester.pressButton('Delete');
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(TextButton, 'Delete').last);
    await tester.pumpUntilFound(find.text('See where your passport takes you'));
    await tester.pumpAndSettle();

    await tester.pressButton('Open settings');
    await tester.pumpAndSettle();
    await tester.tap(find.text('System default').last);
    await tester.pumpAndSettle();

    semantics.dispose();
  });
}

/// The adaptive button labelled [label]: a native `CNButton` on Apple
/// platforms, a Material button (found by its tooltip) elsewhere. Native
/// button semantics live in the platform view, so the semantics finder
/// cannot be used.
Finder buttonLabelled(String label) => find.byWidgetPredicate(
  (widget) =>
      (widget is CNButton && widget.semanticLabel == label) ||
      (widget is Tooltip && widget.message == label) ||
      (widget is ButtonStyleButton &&
          widget.child is Text &&
          (widget.child! as Text).data == label),
  description: 'button "$label"',
);

extension on WidgetTester {
  /// Presses the adaptive button labelled [label].
  ///
  /// On Apple platforms it is a native `CNButton` (Liquid Glass): Flutter's
  /// synthetic pointer events cannot reach the AppKit/UIKit view, so its
  /// `onPressed` is invoked directly. Elsewhere the Material button is
  /// tapped.
  Future<void> pressButton(String label) async {
    final finder = buttonLabelled(label);
    final native = finder.evaluate().map((e) => e.widget).whereType<CNButton>();
    if (native.isNotEmpty) {
      native.first.onPressed?.call();
      await pump();
    } else {
      await tap(finder);
    }
  }

  /// Selects the theme segment labelled [label]: a native segmented control
  /// on Apple platforms (invoked directly, like [pressButton]), Material
  /// `SegmentedButton` text elsewhere.
  Future<void> selectSegment(String label) async {
    final native = find
        .byType(CNSegmentedControl)
        .evaluate()
        .map((e) => e.widget)
        .whereType<CNSegmentedControl>();
    if (native.isNotEmpty) {
      final control = native.first;
      control.onValueChanged(control.labels.indexOf(label));
      await pump();
    } else {
      // Scoped: option labels like "System default" also appear in the
      // language list.
      await tap(
        find.descendant(
          of: find.byWidgetPredicate((widget) => widget is SegmentedButton),
          matching: find.text(label),
        ),
      );
    }
  }

  /// Pumps frames until [condition] holds, failing after [timeout].
  Future<void> pumpUntil(
    bool Function() condition, {
    Duration timeout = const Duration(seconds: 10),
  }) async {
    final deadline = DateTime.now().add(timeout);
    while (!condition()) {
      if (DateTime.now().isAfter(deadline)) {
        fail('Condition not met within $timeout');
      }
      await pump(const Duration(milliseconds: 100));
    }
  }

  /// Pumps frames until [finder] matches at least one widget.
  Future<void> pumpUntilFound(Finder finder) =>
      pumpUntil(() => finder.evaluate().isNotEmpty);
}
