import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:visa_world_map/features/settings/domain/entities/app_settings.dart';
import 'package:visa_world_map/features/settings/domain/failures/settings_failure.dart';
import 'package:visa_world_map/features/settings/domain/value_objects/map_palette.dart';
import 'package:visa_world_map/features/settings/presentation/bloc/settings_bloc.dart';
import 'package:visa_world_map/features/settings/presentation/l10n/settings_presentation.dart';
import 'package:visa_world_map/features/settings/presentation/pages/settings_page.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_map_data.dart';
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
  late MockUrlService links;

  setUpAll(() async => data = await shippedData());

  setUp(() {
    bloc = _MockSettingsBloc();
    links = MockUrlService();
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
        links: links,
        child: BlocProvider<SettingsBloc>.value(
          value: bloc,
          child: const Scaffold(body: SettingsPage()),
        ),
      ),
      theme: theme,
    );
  }

  testWidgets('shows the languages under a heading', (tester) async {
    final semantics = tester.ensureSemantics();
    await pump(tester, const SettingsState.ready(AppSettings.defaults));

    expect(find.text('Language'), findsOneWidget);
    // Each language is named in itself.
    expect(find.text('English'), findsOneWidget);
    expect(find.text('Español'), findsOneWidget);
    expect(
      tester.getSemantics(find.text('Language')),
      matchesSemantics(label: 'Language', isHeader: true),
    );
    semantics.dispose();
  });

  testWidgets('says where the data comes from, with a link', (tester) async {
    await pump(tester, const SettingsState.ready(AppSettings.defaults));
    final source = find.text('Visa rules for the passport from India');
    await tester.scrollUntilVisible(source, 200);
    final url = data.catalog.passports.values.single.source.url;
    when(() => links.openWebLink(url)).thenAnswer((_) async => right(unit));
    await tester.ensureVisible(source);
    await tester.pumpAndSettle();
    await tester.tap(source);
    await tester.pumpAndSettle();
    verify(() => links.openWebLink(url)).called(1);
  });

  testWidgets('selecting an option dispatches an event', (tester) async {
    await pump(tester, const SettingsState.ready(AppSettings.defaults));

    await tester.tap(find.text('Color-blind friendly'));
    await tester.ensureVisible(find.text('Español'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Español'));

    verify(
      () => bloc.add(const SettingsEvent.paletteChanged(MapPalette.colorBlind)),
    ).called(1);
    verify(() => bloc.add(SettingsEvent.localeChanged(languageOf('es'))))
        .called(1);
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
    ].map((f) => f.message(l10n)).toList();
    expect(messages.toSet(), hasLength(2));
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
