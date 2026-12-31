import 'package:cupertino_native_better/cupertino_native_better.dart'
    show CNButton, CNTabBar;
import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoDialogAction;
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/app/app.dart';
import 'package:visa_world_map/bootstrap.dart';
import 'package:visa_world_map/design_system/adaptive_pop_up_button.dart';
import 'package:visa_world_map/features/settings/domain/value_objects/app_language.dart';
import 'package:visa_world_map/features/settings/domain/value_objects/locale_preference.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/place_search_field.dart';

/// Registers the end-to-end flow: start the real app (real DI, real storage),
/// change the language in settings, add a passport, restore.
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

    // Works in any device language.
    await tester.pressButton('Open settings');
    await tester.pumpAndSettle();
    await tester.chooseLanguage(
      const LocalePreference.language(AppLanguage.english),
    );
    await tester.pumpAndSettle();
    await tester.pressButton('Close');
    // Waits for the route transition to finish.
    await tester.pumpAndSettle();

    // An Indian passport fills the map.
    await tester.tap(find.text('Add your passport'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Choose a country'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(PlaceSearchField), 'indi');
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(InkWell, 'India'));
    await tester.pumpAndSettle();
    // For one day. The pickers start at today.
    for (final field in ['Add issue date', 'Add expiry date']) {
      await tester.ensureVisible(find.text(field));
      await tester.pumpAndSettle();
      await tester.tap(find.text(field));
      await tester.pumpAndSettle();
      await tester.confirmDate();
      await tester.pumpAndSettle();
    }
    await tester.ensureVisible(buttonLabelled('Save'));
    await tester.pumpAndSettle();
    await tester.pressButton('Save');
    await tester.pumpUntilFound(
      find.textContaining('visa-free, on arrival or online'),
    );
    await tester.pumpAndSettle();

    // A demo starts with no documents, and ending it brings them back.
    await tester.openTab('More');
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Demo mode'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Demo mode'));
    await tester.pumpUntilFound(find.text('Demo'));
    await tester.openTab('Countries');
    await tester.pumpUntilFound(find.text('Add your passport'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Demo'));
    await tester.pumpUntilFound(
      find.textContaining('visa-free, on arrival or online'),
    );
    await tester.pumpAndSettle();

    // It is a card among the documents. Leave no trace of it.
    await tester.openTab('Documents');
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.textContaining('Valid until'));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('Valid until'));
    await tester.pumpAndSettle();
    await tester.pressButton('Edit document');
    await tester.pumpAndSettle();
    await tester.ensureVisible(buttonLabelled('Delete'));
    await tester.pumpAndSettle();
    await tester.pressButton('Delete');
    await tester.pumpAndSettle();
    await tester.tap(_answer('Delete'));
    await tester.pumpUntilFound(
      find.textContaining('They stay on this device'),
    );
    await tester.pumpAndSettle();

    // Leave the device as we found it: follow the system again.
    await tester.pressButton('Open settings');
    await tester.pumpAndSettle();
    await tester.chooseLanguage(const LocalePreference.system());
    await tester.pumpAndSettle();

    semantics.dispose();
  });
}

/// The answer [label] to a question: in an alert on Apple platforms, in a
/// Material dialog elsewhere.
Finder _answer(String label) => find
    .ancestor(
      of: find.text(label),
      matching: find.byWidgetPredicate(
        (widget) => widget is CupertinoDialogAction || widget is TextButton,
      ),
    )
    .last;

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

  /// Takes the day that the open picker shows: Apple's wheels, or Material's
  /// calendar.
  Future<void> confirmDate() async {
    final done = buttonLabelled('Done');
    if (done.evaluate().isEmpty) {
      await tap(find.text('OK'));
    } else {
      await pressButton('Done');
    }
  }

  /// Chooses [locale] in the settings.
  Future<void> chooseLanguage(LocalePreference locale) async {
    final menu = find.byType(AdaptivePopUpButton<LocalePreference>);
    await ensureVisible(menu);
    await pumpAndSettle();
    final button = widget<AdaptivePopUpButton<LocalePreference>>(menu);
    await tap(menu);
    await pumpAndSettle();
    final option = button.options.firstWhere((o) => o.value == locale);
    await tap(find.text(option.label).last);
  }

  /// Opens the tab named [label] in the bar at the bottom, which is a native
  /// `CNTabBar` on Apple platforms.
  Future<void> openTab(String label) async {
    final bars = widgetList<CNTabBar>(find.byType(CNTabBar));
    if (bars.isEmpty) {
      await tap(find.text(label).first);
      return;
    }
    final bar = bars.first;
    bar.onTap(bar.items.indexWhere((item) => item.label == label));
    await pump();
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
