import 'package:cupertino_native_better/cupertino_native_better.dart'
    show CNButton, CNDatePicker, CNDatePickerStyle;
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
    ThemeData? theme,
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
            theme: theme ?? AppTheme.standard(),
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

  Future<void> done(WidgetTester tester) async {
    tester.widget<CNButton>(find.byType(CNButton)).onPressed?.call();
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

  group("Apple's calendar", () {
    testWidgets('gives the chosen day', (tester) async {
      await ask(tester, UiStyle.apple);
      expect(find.text('Expiry date'), findsOneWidget);
      final calendar = tester.widget<CNDatePicker>(find.byType(CNDatePicker));
      expect(calendar.style, CNDatePickerStyle.inline);
      expect(calendar.value, DateTime(2027, 1, 2));
      expect(calendar.minimumDate, DateTime(2007));
      expect(calendar.maximumDate, DateTime(2077, 12, 31));
      expect(calendar.locale, const Locale('en'));
      expect(calendar.semanticLabel, 'Expiry date');
      calendar.onChanged(DateTime(2031, 5, 6));
      await tester.pump();
      expect(answers, 0);
      await done(tester);
      expect(picked, DateTime(2031, 5, 6));
    });

    // Before iOS 26 it is wheels, which need texts that the app does not have
    // otherwise.
    testWidgets('becomes wheels on older systems', (tester) async {
      await ask(tester, UiStyle.apple, locale: const Locale('es'));
      expect(tester.takeException(), isNull);
      expect(find.text('enero'), findsOneWidget);
      await tester.drag(find.text('2027'), const Offset(0, 100));
      await tester.pumpAndSettle();
      expect(answers, 0, reason: 'the wheel turns, not the drawer');
      await done(tester);
      expect(picked?.year, lessThan(2027));
    });
  });

  group('the drawn calendar', () {
    final doneButton = find.widgetWithText(FilledButton, 'Done');

    testWidgets('gives the chosen day', (tester) async {
      await ask(tester, UiStyle.appleDrawn);
      await tester.tap(find.text('28'));
      await tester.pumpAndSettle();
      await tester.tap(doneButton);
      await tester.pumpAndSettle();
      expect(picked, DateTime(2027, 1, 28));
    });

    testWidgets('gets to another year in a few steps', (tester) async {
      await ask(tester, UiStyle.appleDrawn);
      await tester.tap(find.text('January 2027'));
      await tester.pumpAndSettle();
      // Down as well: that must not pull the drawer with it.
      for (final years in [-4, 9]) {
        await tester.timedDrag(
          find.byType(ListWheelScrollView).last,
          Offset(0, -34.0 * years),
          const Duration(seconds: 1),
        );
        await tester.pumpAndSettle();
      }
      expect(answers, 0);
      final month = find.textContaining('January 20');
      final year = int.parse(
        tester.widget<Text>(month).data?.split(' ').last ?? '',
      );
      expect(year, greaterThan(2028));
      await tester.tap(month);
      await tester.pumpAndSettle();
      await tester.tap(find.text('15'));
      await tester.pumpAndSettle();
      await tester.tap(doneButton);
      await tester.pumpAndSettle();
      expect(picked, DateTime(year, 1, 15));
    });

    testWidgets('speaks the language of the app', (tester) async {
      final semantics = tester.ensureSemantics();
      await ask(tester, UiStyle.appleDrawn, locale: const Locale('es'));
      expect(find.text('enero 2027'), findsOneWidget);
      // Weeks start on Monday.
      expect(
        tester.getTopLeft(find.text('lun')).dx,
        lessThan(tester.getTopLeft(find.text('dom')).dx),
      );
      expect(find.semantics.byLabel('Mes siguiente'), findsOneWidget);
      semantics.dispose();
    });

    testWidgets('closing it gives nothing', (tester) async {
      Future<void> expectNothing(Future<void> Function() close) async {
        await ask(tester, UiStyle.appleDrawn);
        await tester.tap(find.text('28'));
        await tester.pumpAndSettle();
        await close();
        await tester.pumpAndSettle();
        expect(answers, 1);
        expect(picked, isNull);
        expect(find.text('Expiry date'), findsNothing);
      }

      await expectNothing(() => tester.tap(find.byTooltip('Close')));
      await expectNothing(() => tester.tapAt(const Offset(200, 10)));
      await expectNothing(
        () =>
            tester.fling(find.text('Expiry date'), const Offset(0, 500), 2000),
      );
    });

    for (final (name, theme) in [
      ('standard', AppTheme.standard()),
      ('more contrast', AppTheme.highContrast()),
    ]) {
      testWidgets('is readable ($name)', (tester) async {
        final semantics = tester.ensureSemantics();
        await ask(tester, UiStyle.appleDrawn, theme: theme);
        await expectLater(tester, meetsGuideline(textContrastGuideline));
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
        semantics.dispose();
      });
    }

    testWidgets('fits large text and a phone on its side', (tester) async {
      await ask(
        tester,
        UiStyle.appleDrawn,
        size: const Size(844, 390),
        textScale: 2,
      );
      expect(tester.takeException(), isNull);
      await tester.scrollUntilVisible(
        doneButton,
        100,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.tap(doneButton);
      await tester.pumpAndSettle();
      expect(picked, DateTime(2027, 1, 2));
    });
  });
}
