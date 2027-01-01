import 'dart:io';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/app/not_found_page.dart';
import 'package:visa_world_map/features/friends/domain/entities/friend.dart';
import 'package:visa_world_map/features/places/presentation/l10n/place_names.dart';
import 'package:visa_world_map/features/settings/domain/entities/app_settings.dart';
import 'package:visa_world_map/features/settings/presentation/bloc/settings_bloc.dart';
import 'package:visa_world_map/features/settings/presentation/pages/settings_page.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_map_data.dart';
import 'package:visa_world_map/features/visa_map/presentation/pages/home_panel.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/app_theme.dart';

// The generator lives in tool/, outside this package's lib.
import '../../tool/pseudo_localizations.dart';
import '../helpers/fixtures.dart';
import '../helpers/map_app.dart';
import '../helpers/pseudo.dart';
import '../helpers/visa_data.dart';

class _MockSettingsBloc extends MockBloc<SettingsEvent, SettingsState>
    implements SettingsBloc;

String _squash(String source) => source.replaceAll(RegExp(r'\s+'), '');

final TravelDocument _visa = visaOf('USA', expiry: '2027-02-14');

final Friend _friend = friendOf('Amy', [passportOf('USA')]);

/// Pumps [screen] at phone size, with pseudo-localized strings, [scale] times
/// the text size and the given [direction].
Future<void> _pump(
  WidgetTester tester,
  Widget screen, {
  double scale = 1,
  TextDirection direction = TextDirection.ltr,
}) async {
  tester.view
    ..devicePixelRatio = 3
    ..physicalSize = const Size(390 * 3, 720 * 3);
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      theme: AppTheme.standard(),
      locale: const Locale('en'),
      localizationsDelegates: pseudoLocalizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context)
            .copyWith(textScaler: TextScaler.linear(scale)),
        child: Directionality(textDirection: direction, child: child!),
      ),
      home: screen,
    ),
  );
  await tester.pump();
}

/// Every text on screen that is not pseudo-localized, except texts written in
/// their own language on purpose (language names carry a `locale`).
List<String> _unlocalized(WidgetTester tester) => [
  for (final text in tester.widgetList<Text>(find.byType(Text)))
    if (text.locale == null && !isPseudoLocalized(text.data ?? ''))
      text.data ?? '',
];

void main() {
  late VisaMapData data;
  setUpAll(() async => data = await shippedData());

  group('pseudoLocalize', () {
    test('accents, lengthens and brackets', () {
      expect(pseudoLocalize('Retry'), '[Ŕéţŕý ƒîļļ]');
      expect(pseudoLocalize('A b, 1!').startsWith('[À ƀ, 1!'), isTrue);
      expect(
        pseudoLocalize('Hello world').length,
        greaterThanOrEqualTo('Hello world'.length * 1.4),
      );
    });

    test('keeps the empty string empty, and knows what is localized', () {
      expect(pseudoLocalize(''), '');
      expect(isPseudoLocalized(pseudoLocalize('Hi')), isTrue);
      expect(isPseudoLocalized('42'), isTrue);
      expect(isPseudoLocalized('Hi'), isFalse);
    });
  });

  test('the committed pseudo localizations are up to date', () {
    final source = File('lib/l10n/gen/app_localizations.dart')
        .readAsStringSync();
    final committed = File('test/helpers/pseudo_localizations.dart')
        .readAsStringSync();
    expect(
      _squash(committed),
      _squash(generatePseudoLocalizations(source)),
      reason: 'Run: fvm dart run tool/pseudo_localizations.dart',
    );
  });

  group('screens at twice the text size, with longer strings', () {
    for (final direction in TextDirection.values) {
      group(direction.name, () {
        testWidgets('NotFoundPage', (tester) async {
          await _pump(
            tester,
            NotFoundPage(key: ValueKey(direction)),
            scale: 2,
            direction: direction,
          );
          expect(tester.takeException(), isNull, reason: 'no overflow');
          expect(_unlocalized(tester), isEmpty);
        });

        testWidgets('SettingsPage', (tester) async {
          final settings = _MockSettingsBloc();
          whenListen(
            settings,
            const Stream<SettingsState>.empty(),
            initialState: const SettingsState.ready(AppSettings.defaults),
          );
          await _pump(
            tester,
            withMapData(
              data,
              child: BlocProvider<SettingsBloc>.value(
                value: settings,
                child: const SettingsPage(),
              ),
            ),
            scale: 2,
            direction: direction,
          );
          expect(tester.takeException(), isNull, reason: 'no overflow');
          expect(_unlocalized(tester), isEmpty);
        });

        for (final (name, location, tab) in [
          ('countries', '/', null),
          ('countries with favorites', '/', null),
          ('documents', '/', (AppLocalizations l10n) => l10n.tabDocuments),
          ('more', '/', (AppLocalizations l10n) => l10n.tabMore),
          ('timeline', '/', (AppLocalizations l10n) => l10n.tabTimeline),
          ('plan', '/', (AppLocalizations l10n) => l10n.planTitle),
          ('country', '/country/MEX', null),
          ('country to visit', '/country/IRL', null),
          ('trip', '/country/MEX/trip', null),
          ('trip anywhere', '/trip', null),
          ('friends', '/', (AppLocalizations l10n) => l10n.friendsTitle),
          ('new friend', '/friends/new', null),
          ('friend', '/friends/compare?with=${_friend.id.value}', null),
          ('about the data', '/settings/about', null),
          ('document form', '/documents/edit/${_visa.id.value}', null),
        ]) {
          testWidgets(name, (tester) async {
            await MapApp(
              right(data),
              documents: [passportOf('IND'), _visa],
              favorites: [if (name.endsWith('favorites')) 'MEX'],
              friends: [_friend],
            ).pump(
              tester,
              location: location,
              // Tall, so that the tabs are built below a long headline.
              size: const Size(390, 1600),
              textScale: 2,
              textDirection: direction,
              localizations: pseudoLocalizationsDelegates,
            );
            if (tab != null) {
              final l10n = AppLocalizations.of(
                tester.element(find.byType(HomePanel)),
              );
              await tester.openSection(tab(l10n), more: l10n.tabMore);
            }
            await tester.pumpAndSettle();
            expect(tester.takeException(), isNull, reason: 'no overflow');
            // Names of places, dates and conditions of perks are data, not
            // the app's own strings.
            final names = PlaceNames(const Locale('en'));
            final known = {
              // What the user calls somebody.
              _friend.name.value,
              ...data.catalog.places.keys.map(names.nameOf),
              // The edge of a card in the wallet.
              ...data.catalog.places.keys.map(
                (code) => names.nameOf(code).toUpperCase(),
              ),
              for (final rules in data.catalog.passports.values)
                for (final option in [
                  for (final perk in rules.perks.values.expand((p) => p))
                    perk.option,
                  for (final all in rules.requirements.values)
                    for (final rule in all.items) ...rule.options.items,
                ])
                  ?option.condition.toNullable()?.inLanguage('en'),
            };
            expect(
              _unlocalized(tester).where(
                (text) =>
                    !known.contains(text) &&
                    !RegExp(r'^\w{3} \d{1,2}, \d{4}$').hasMatch(text) &&
                    RegExp('[a-zA-Z]').hasMatch(text),
              ),
              isEmpty,
            );
          });
        }
      });
    }
  });
}
