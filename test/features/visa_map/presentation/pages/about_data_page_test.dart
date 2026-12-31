import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_map_data.dart';
import 'package:visa_world_map/features/visa_map/presentation/bloc/visa_map_bloc.dart';
import 'package:visa_world_map/features/visa_map/presentation/pages/about_data_page.dart';
import 'package:visa_world_map/theme/app_theme.dart';

import '../../../../helpers/fixtures.dart';
import '../../../../helpers/map_app.dart';
import '../../../../helpers/pump_app.dart';
import '../../../../helpers/visa_data.dart';

void main() {
  late VisaMapData data;
  setUpAll(() async => data = await shippedData());

  Future<void> pump(
    WidgetTester tester, {
    MockUrlService? links,
    ThemeData? theme,
  }) => tester.pumpApp(
    withMapData(
      data,
      links: links,
      child: const Scaffold(body: AboutDataPage()),
    ),
    theme: theme,
  );

  testWidgets('says where everything comes from and what it is good for', (
    tester,
  ) async {
    await pump(tester);
    for (final text in [
      'For information only',
      'Wikipedia, Dec 14, 2026. License: CC BY-SA 4.0',
      'creativecommons.org/licenses/by-sa/4.0',
      'Natural Earth, public domain',
      'Apple Maps',
      'take no position on disputes',
    ]) {
      expect(
        find.textContaining(text, skipOffstage: false),
        findsOneWidget,
        reason: text,
      );
    }
  });

  testWidgets('opens the source of the rules for a passport', (tester) async {
    final links = MockUrlService();
    final url = data.catalog.passports[placeOf('IND')]!.source.url;
    when(() => links.openWebLink(url)).thenAnswer((_) async => right(unit));
    await pump(tester, links: links);
    await tester.ensureVisible(find.text('Passport from India'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Passport from India'));
    await tester.pumpAndSettle();
    verify(() => links.openWebLink(url)).called(1);
  });

  testWidgets('opens the article on multiple citizenship', (tester) async {
    final links = MockUrlService();
    final url = multipleCitizenship.toNullable()!;
    when(() => links.openWebLink(url)).thenAnswer((_) async => right(unit));
    await pump(tester, links: links);
    await tester.scrollUntilVisible(find.text('Multiple citizenship'), 200);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Multiple citizenship'));
    await tester.pumpAndSettle();
    verify(() => links.openWebLink(url)).called(1);
  });

  testWidgets('names the source of the map while there are no rules', (
    tester,
  ) async {
    final map = MockVisaMapBloc();
    whenListen(
      map,
      const Stream<VisaMapState>.empty(),
      initialState: const VisaMapState.loading(),
    );
    await tester.pumpApp(
      BlocProvider<VisaMapBloc>.value(
        value: map,
        child: const Scaffold(body: AboutDataPage()),
      ),
    );
    expect(find.text('Visa rules'), findsNothing);
    expect(find.textContaining('Natural Earth'), findsOneWidget);
  });

  for (final (name, theme) in [
    ('standard', AppTheme.standard()),
    ('more contrast', AppTheme.highContrast()),
  ]) {
    testWidgets('meets accessibility guidelines ($name)', (tester) async {
      final semantics = tester.ensureSemantics();
      await pump(tester, theme: theme);
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      await expectLater(tester, meetsGuideline(textContrastGuideline));
      semantics.dispose();
    });
  }
}
