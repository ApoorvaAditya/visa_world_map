import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:visa_world_map/design_system/adaptive_pop_up_button.dart';
import 'package:visa_world_map/design_system/grouped_list.dart';
import 'package:visa_world_map/features/settings/domain/entities/app_settings.dart';
import 'package:visa_world_map/features/settings/domain/failures/settings_failure.dart';
import 'package:visa_world_map/features/settings/domain/value_objects/haptics_preference.dart';
import 'package:visa_world_map/features/settings/domain/value_objects/locale_preference.dart';
import 'package:visa_world_map/features/settings/domain/value_objects/map_palette.dart';
import 'package:visa_world_map/features/settings/domain/value_objects/reminders_preference.dart';
import 'package:visa_world_map/features/settings/presentation/bloc/settings_bloc.dart';
import 'package:visa_world_map/features/settings/presentation/l10n/settings_presentation.dart';
import 'package:visa_world_map/features/settings/presentation/pages/settings_page.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_map_data.dart';
import 'package:visa_world_map/features/visa_map/presentation/pages/about_data_page.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/app_theme.dart';

import '../../../../helpers/map_app.dart';
import '../../../../helpers/pump_app.dart';
import '../../../../helpers/visa_data.dart';
import '../../helpers.dart';

class _MockSettingsBloc extends MockBloc<SettingsEvent, SettingsState>
    implements SettingsBloc;

void main() {
  late _MockSettingsBloc bloc;
  late VisaMapData data;

  setUpAll(() async => data = await shippedData());

  setUp(() {
    bloc = _MockSettingsBloc();
  });

  Future<void> pump(
    WidgetTester tester,
    SettingsState state, {
    Stream<SettingsState>? stream,
    ThemeData? theme,
  }) {
    whenListen(
      bloc,
      stream ?? const Stream<SettingsState>.empty(),
      initialState: state,
    );
    return tester.pumpApp(
      withMapData(
        data,
        child: BlocProvider<SettingsBloc>.value(
          value: bloc,
          child: const Scaffold(body: SettingsPage()),
        ),
      ),
      theme: theme,
    );
  }

  testWidgets('shows the language and lists the others', (tester) async {
    final semantics = tester.ensureSemantics();
    await pump(tester, const SettingsState.ready(AppSettings.defaults));

    expect(find.text('Language'), findsOneWidget);
    expect(find.bySemanticsLabel('Language, System Default'), findsOneWidget);
    expect(find.text('English'), findsNothing);

    await tester.ensureVisible(find.text('System Default'));
    await tester.tap(find.text('System Default'));
    await tester.pumpAndSettle();
    // Each language is named in itself.
    expect(find.text('English'), findsOneWidget);
    expect(find.text('Español'), findsOneWidget);
    semantics.dispose();
  });

  for (final reminders in RemindersPreference.values) {
    testWidgets('switches reminders that are ${reminders.name}', (
      tester,
    ) async {
      await pump(
        tester,
        SettingsState.ready(
          AppSettings.defaults.copyWith(reminders: reminders),
        ),
      );
      await tester.ensureVisible(find.text('Reminders'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Reminders'));
      verify(
        () => bloc.add(
          SettingsEvent.remindersChanged(switch (reminders) {
            RemindersPreference.off => RemindersPreference.on,
            RemindersPreference.on => RemindersPreference.off,
          }),
        ),
      ).called(1);
    });
  }

  testWidgets('has the switch in a row as high as the others', (tester) async {
    await pump(
      tester,
      const SettingsState.ready(AppSettings.defaults),
      theme: AppTheme.standard().copyWith(platform: TargetPlatform.macOS),
    );
    await tester.pump(const Duration(seconds: 1));
    double heightOf(String title) => tester
        .getSize(find.widgetWithText(GroupedRow, title, skipOffstage: false))
        .height;
    expect(heightOf('Reminders'), heightOf('About the Data'));
  });

  testWidgets('offers reminders on a Mac, and not on Windows', (tester) async {
    for (final (platform, matcher) in [
      (TargetPlatform.macOS, findsOneWidget),
      (TargetPlatform.windows, findsNothing),
    ]) {
      await pump(
        tester,
        const SettingsState.ready(AppSettings.defaults),
        theme: AppTheme.standard().copyWith(platform: platform),
      );
      await tester.pump(const Duration(seconds: 1));
      expect(find.text('Reminders', skipOffstage: false), matcher);
    }
  });

  testWidgets('one row leads to where the data comes from, and back', (
    tester,
  ) async {
    final app = MapApp(right(data));
    await app.pump(tester, location: '/settings');
    final row = find.text('About the Data');
    await tester.scrollUntilVisible(
      row,
      200,
      scrollable: find.descendant(
        of: find.byType(SettingsPage),
        matching: find.byType(Scrollable),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.chevron_right), findsOneWidget);
    expect(find.textContaining('Wikipedia'), findsNothing);
    await tester.tap(row);
    await tester.pumpAndSettle();
    expect(app.router.state.uri.path, '/settings/about');
    expect(find.byType(AboutDataPage), findsOneWidget);

    await tester.tap(find.byTooltip('Close').last);
    await tester.pumpAndSettle();
    expect(app.router.state.uri.path, '/settings');
    expect(find.byType(AboutDataPage), findsNothing);
    expect(find.byType(SettingsPage), findsOneWidget);
  });

  for (final platform in [TargetPlatform.iOS, TargetPlatform.android]) {
    testWidgets('rows are evenly padded (${platform.name})', (tester) async {
      await pump(
        tester,
        const SettingsState.ready(AppSettings.defaults),
        theme: AppTheme.standard().copyWith(platform: platform),
      );
      // Apple's buttons take a moment to appear.
      await tester.pump(const Duration(seconds: 1));
      final rows = find.byType(GroupedRow);
      for (var index = 0; index < MapPalette.values.length; index++) {
        final row = tester.getRect(rows.at(index));
        Rect inRow(Finder finder) => tester.getRect(
          find.descendant(of: rows.at(index), matching: finder),
        );
        final title = inRow(find.byType(Text));
        final bar = inRow(find.byType(ClipRRect));
        expect(bar.top - title.bottom, 8);
        // Above the title there are 6 more inside the line, over its capitals.
        expect(title.top - row.top, 12);
        expect(row.bottom - bar.bottom, 12 + 6);
        expect(inRow(find.byType(Icon)).center.dy, row.center.dy);
      }
      expect(
        tester.getCenter(find.byType(AdaptivePopUpButton<LocalePreference>)).dy,
        closeTo(tester.getCenter(find.text('Language')).dy, 1),
      );
    });
  }

  testWidgets('selecting an option dispatches an event', (tester) async {
    await pump(tester, const SettingsState.ready(AppSettings.defaults));

    await tester.tap(find.text('Color-blind friendly'));
    await tester.ensureVisible(find.text('System Default'));
    await tester.tap(find.text('System Default'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Español'));
    await tester.pumpAndSettle();

    verify(
      () => bloc.add(const SettingsEvent.paletteChanged(MapPalette.colorBlind)),
    ).called(1);
    verify(() => bloc.add(SettingsEvent.localeChanged(languageOf('es'))))
        .called(1);
  });

  testWidgets('haptics are off, and can follow the phone', (tester) async {
    final semantics = tester.ensureSemantics();
    await pump(tester, const SettingsState.ready(AppSettings.defaults));

    expect(find.bySemanticsLabel('Haptics, Off'), findsOneWidget);
    await tester.ensureVisible(find.text('Off'));
    await tester.tap(find.text('Off'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('System Default').last);
    await tester.pumpAndSettle();
    verify(
      () => bloc.add(
        const SettingsEvent.hapticsChanged(HapticsPreference.system),
      ),
    ).called(1);
    semantics.dispose();
  });

  testWidgets('a Mac has no setting for haptics', (tester) async {
    await pump(
      tester,
      const SettingsState.ready(AppSettings.defaults),
      theme: AppTheme.standard().copyWith(platform: TargetPlatform.macOS),
    );
    // Apple's buttons take a moment to appear.
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('Language'), findsOneWidget);
    expect(find.text('Haptics'), findsNothing);
  });

  testWidgets('reports a failure in a snack bar', (tester) async {
    await pump(
      tester,
      const SettingsState.ready(AppSettings.defaults),
      stream: Stream.value(
        const SettingsState.ready(
          AppSettings.defaults,
          failure: Some(SettingsFailure.storage()),
        ),
      ),
    );
    await tester.pump();
    expect(
      find.text("Couldn't save your settings. Please try again."),
      findsOneWidget,
    );
  });

  testWidgets('a bloc that returns to initial shows nothing and no error', (
    tester,
  ) async {
    await pump(
      tester,
      const SettingsState.ready(AppSettings.defaults),
      stream: Stream.value(const SettingsState.initial()),
    );
    await tester.pump();
    expect(find.byType(SnackBar), findsNothing);
    expect(find.text('Language'), findsNothing);
  });

  testWidgets('every settings failure has its own localized message', (
    tester,
  ) async {
    final l10n = await AppLocalizations.delegate.load(const Locale('en'));
    final messages = const [
      SettingsFailure.storage(),
      SettingsFailure.corruptedData(),
      SettingsFailure.noNotifications(),
      SettingsFailure.remindersNotStopped(),
    ].map((f) => f.message(l10n)).toList();
    expect(messages.toSet(), hasLength(4));
    expect(messages, everyElement(isNotEmpty));
  });

  for (final (name, theme) in [
    ('standard', AppTheme.standard()),
    ('more contrast', AppTheme.highContrast()),
  ]) {
    testWidgets('meets accessibility guidelines ($name)', (tester) async {
      final semantics = tester.ensureSemantics();
      await pump(
        tester,
        const SettingsState.ready(AppSettings.defaults),
        theme: theme,
      );
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      await expectLater(tester, meetsGuideline(textContrastGuideline));
      semantics.dispose();
    });
  }
}
