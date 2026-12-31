import 'package:cupertino_native_better/cupertino_native_better.dart'
    show CNButton;
import 'package:cupertino_ui/cupertino_ui.dart'
    show CupertinoDatePicker, CupertinoIcons;
import 'package:flutter/gestures.dart' show PointerDeviceKind;
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/adaptive_date_picker.dart';
import 'package:visa_world_map/design_system/glass.dart';
import 'package:visa_world_map/design_system/ui_style.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/app_theme.dart';

void main() {
  DateTime? picked;
  var answers = 0;

  Future<void> ask(
    WidgetTester tester,
    UiStyle style, {
    Locale locale = const Locale('en'),
    Size size = const Size(390, 844),
    double textScale = 1,
  }) async {
    picked = null;
    answers = 0;
    tester.view
      ..physicalSize = size
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (context, _) => Scaffold(
            body: Center(
              child: TextButton(
                onPressed: () async {
                  picked = await pickDate(
                    context,
                    title: 'Expiry date',
                    initialDate: DateTime(2027, 1, 2),
                    firstDate: DateTime(2007),
                    lastDate: DateTime(2077, 12, 31),
                  );
                  answers++;
                },
                child: const Text('ask'),
              ),
            ),
          ),
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      GlassScope(
        child: UiStyleOverride(
          style: style,
          child: MaterialApp.router(
            theme: AppTheme.standard(),
            locale: locale,
            localizationsDelegates: appLocalizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            routerConfig: router,
            builder: (context, child) => MediaQuery.withClampedTextScaling(
              minScaleFactor: textScale,
              child: child ?? const SizedBox.shrink(),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('ask'));
    await tester.pumpAndSettle();
  }

  testWidgets('Material shows its own picker', (tester) async {
    await ask(tester, UiStyle.material);
    expect(find.byType(DatePickerDialog), findsOneWidget);
    await tester.tap(find.text('28'));
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    expect(picked, DateTime(2027, 1, 28));
  });

  group("Apple's wheels", () {
    final doneButton = find.widgetWithText(FilledButton, 'Done');

    testWidgets('give the day they stop at', (tester) async {
      await ask(tester, UiStyle.appleDrawn);
      // Down: that must not pull the drawer with it.
      await tester.drag(
        find.text('2027'),
        const Offset(0, 100),
        kind: PointerDeviceKind.mouse,
      );
      await tester.pumpAndSettle();
      expect(answers, 0);
      await tester.tap(doneButton);
      await tester.pumpAndSettle();
      expect(picked?.year, lessThan(2027));
      expect((picked?.month, picked?.day), (1, 2));
    });

    testWidgets('never move the drawer', (tester) async {
      await ask(tester, UiStyle.appleDrawn);
      double top() => tester.getTopLeft(find.text('Expiry date')).dy;
      final before = top();
      for (final wheel in ['January', '2', '2027']) {
        for (final way in [1, -1]) {
          final finger = await tester.startGesture(
            tester.getCenter(find.text(wheel).first),
          );
          for (var i = 0; i < 12; i++) {
            await finger.moveBy(Offset(0, 10.0 * way));
            await tester.pump(const Duration(milliseconds: 16));
            // The finger is still down: later the drawer would be back.
            expect(top(), before, reason: '$wheel, way $way, step $i');
          }
          await finger.up();
          await tester.pumpAndSettle();
          await finger.removePointer();
          // Back to where it was, for the next way.
          await tester.tap(find.byIcon(CupertinoIcons.xmark));
          await tester.pumpAndSettle();
          await tester.tap(find.text('ask'));
          await tester.pumpAndSettle();
        }
      }
    });

    testWidgets('leave no empty space below the button', (tester) async {
      await ask(tester, UiStyle.appleDrawn);
      expect(844 - tester.getBottomLeft(doneButton).dy, lessThan(40));
      expect(
        tester.getTopLeft(doneButton).dy -
            tester.getBottomLeft(find.byType(CupertinoDatePicker)).dy,
        lessThan(40),
      );
    });

    testWidgets('speak the language of the app', (tester) async {
      await ask(tester, UiStyle.appleDrawn, locale: const Locale('es'));
      expect(find.text('enero'), findsOneWidget);
    });

    testWidgets('closing it gives nothing', (tester) async {
      Future<void> expectNothing(Future<void> Function() close) async {
        await ask(tester, UiStyle.appleDrawn);
        await tester.drag(find.text('2027'), const Offset(0, -100));
        await tester.pumpAndSettle();
        await close();
        await tester.pumpAndSettle();
        expect(answers, 1);
        expect(picked, isNull);
        expect(find.text('Expiry date'), findsNothing);
      }

      await expectNothing(() => tester.tap(find.byIcon(CupertinoIcons.xmark)));
    });

    testWidgets('are white, whatever the device prefers', (tester) async {
      tester.platformDispatcher.platformBrightnessTestValue = Brightness.light;
      addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);
      await ask(tester, UiStyle.appleDrawn);
      final year = tester.widget<Text>(find.text('2027'));
      expect(year.style?.color?.computeLuminance(), greaterThan(0.9));
    });

    testWidgets('fit large text and a phone on its side', (tester) async {
      await ask(
        tester,
        UiStyle.appleDrawn,
        size: const Size(844, 390),
        textScale: 2,
      );
      expect(tester.takeException(), isNull);
      expect(doneButton.hitTestable(), findsOneWidget);
      await tester.tap(doneButton);
      await tester.pumpAndSettle();
      expect(picked, DateTime(2027, 1, 2));
    });

    testWidgets('are also what an iPhone shows, with drawn buttons', (
      tester,
    ) async {
      await ask(tester, UiStyle.apple);
      await tester.drag(find.text('2027'), const Offset(0, -100));
      await tester.pumpAndSettle();
      // Only the cross is native: more would lag in a drawer that slides.
      expect(find.byType(CNButton), findsOneWidget);
      await tester.tap(doneButton);
      await tester.pumpAndSettle();
      expect(picked?.year, greaterThan(2027));
    });
  });
}
