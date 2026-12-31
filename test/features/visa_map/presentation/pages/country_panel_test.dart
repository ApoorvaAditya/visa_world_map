import 'package:app_core/app_core.dart';
import 'package:app_core/testing.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/di/injection.dart';
import 'package:visa_world_map/features/favorites/domain/failures/favorites_failure.dart';
import 'package:visa_world_map/features/places/presentation/widgets/place_flag.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_map_data.dart';
import 'package:visa_world_map/features/visa_map/presentation/pages/country_panel.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/visa_comparison.dart';

import '../../../../helpers/fixtures.dart';
import '../../../../helpers/map_app.dart';
import '../../../../helpers/visa_data.dart';

void main() {
  late VisaMapData data;
  setUpAll(() async => data = await shippedData());

  setUp(() => getIt.registerSingleton<IdGenerator>(SequentialIdGenerator()));
  tearDown(getIt.reset);

  final india = passportOf('IND');

  Future<MapApp> open(
    WidgetTester tester,
    String code,
    List<TravelDocument> documents, {
    Locale locale = const Locale('en'),
  }) async {
    final app = MapApp(right(data), documents: documents);
    await app.pump(
      tester,
      size: const Size(1000, 2400),
      location: '/country/$code',
      locale: locale,
    );
    await tester.pumpAndSettle();
    return app;
  }

  testWidgets('shows the best way in, the others, and what will change', (
    tester,
  ) async {
    await open(tester, 'mex', [india, visaOf('USA', expiry: '2027-06-30')]);
    for (final text in [
      'Mexico',
      'No visa needed',
      'With your India passport and your United States visa',
      'Other ways in',
      'Visa from an embassy',
      'With your India passport',
      'What will change',
      'Your United States visa expires',
      'From Jul 1, 2027 you need a visa from an embassy',
    ]) {
      expect(find.text(text), findsOneWidget, reason: text);
    }
  });

  testWidgets('shows how you could get in before', (tester) async {
    await open(tester, 'MEX', [
      passportOf('IND', issued: '2020-03-01'),
      visaOf('USA', issued: '2022-05-01', expiry: '2025-04-30'),
    ]);
    for (final text in [
      'Past access',
      'No visa needed',
      'May 1, 2022 to Apr 30, 2025',
      'With your India passport and your United States visa',
      'Mar 1, 2020 to Apr 30, 2022',
    ]) {
      expect(find.text(text), findsOneWidget, reason: text);
    }
  });

  testWidgets('leaves out the past when nothing has changed', (tester) async {
    await open(tester, 'NPL', [india]);
    expect(find.text('Past access'), findsNothing);
  });

  group('compares visas', () {
    /// Every text of the comparison but the flags, in order.
    List<String> comparison(WidgetTester tester) => [
      for (final text in tester.widgetList<Text>(
        find.descendant(
          of: find.byType(VisaComparisonCard),
          matching: find.byWidgetPredicate(
            (widget) =>
                widget is Text &&
                find
                    .byWidget(widget)
                    .evaluate()
                    .every(
                      (element) =>
                          element.findAncestorWidgetOfExactType<Flag>() == null,
                    ),
          ),
        ),
      ))
        ?text.data,
    ];

    testWidgets('with the marked first, and everything about each', (
      tester,
    ) async {
      await open(tester, 'MEX', [india]);
      expect(comparison(tester), [
        'Which visa to get',
        'Schengen area visa',
        'Opens the most',
        'With it: No visa needed',
        'For tourism, transit or business.',
        'You apply at an embassy or consulate',
        'Also opens 59 other places',
        'Mexico visa',
        'With it: Covered',
        'You apply at an embassy or consulate',
        'United States visa',
        'With it: No visa needed',
        'For tourism, transit or business.',
        'You apply at an embassy or consulate',
        'Also opens 30 other places',
        'United Kingdom visa',
        'With it: No visa needed',
        'For tourism, transit or business.',
        'You apply online',
        'Also opens 19 other places',
        'Canada visa',
        'With it: No visa needed',
        'For tourism, transit or business.',
        'You apply at an embassy or consulate',
        'Also opens 19 other places',
        'Japan visa',
        'With it: No visa needed',
        'For tourism, transit or business.',
        'You apply online',
        'Also opens 4 other places',
      ]);
    });

    testWidgets('in Spanish', (tester) async {
      await open(tester, 'IRL', [india], locale: const Locale('es'));
      final texts = comparison(tester);
      expect(texts.first, 'Qué visado pedir');
      expect(texts.skip(1).take(3), [
        'Visado de Reino Unido',
        'El que más abre',
        'Con él: No necesitas visado, Hasta 90 días',
      ]);
      expect(texts, contains('También abre 19 lugares más'));
      expect(texts.skip(texts.length - 4), [
        'Visado de Irlanda',
        'Con él: Cubierto',
        'Se solicita en una embajada o un consulado',
        'También abre 12 lugares más',
      ]);
    });

    testWidgets('with its own first when that is online', (tester) async {
      await open(tester, 'GBR', [india]);
      expect(comparison(tester), [
        'Which visa to get',
        'United Kingdom visa',
        'Easiest',
        'Opens the most',
        'With it: Covered',
        'You apply online',
        'Also opens 20 other places',
        'Ireland visa',
        'With it: No visa needed',
        'Only a biometric visa marked “BC” or “BC BIVS”.',
        'You apply at an embassy or consulate',
        'Also opens 13 other places',
      ]);
    });

    testWidgets('without a mark when there is one', (tester) async {
      await open(tester, 'PRI', [india]);
      expect(comparison(tester), [
        'Which visa to get',
        'United States visa',
        'With it: Covered',
        'You apply at an embassy or consulate',
        'Also opens 30 other places',
      ]);
    });

    testWidgets('in one line when only its own is known', (tester) async {
      await open(tester, 'NOR', [india]);
      expect(comparison(tester), [
        'Which visa to get',
        'The Norway visa also opens 55 other places',
      ]);
    });

    testWidgets('but not when that adds nothing', (tester) async {
      await open(tester, 'BRA', [india]);
      expect(find.text('Visa from an embassy'), findsOneWidget);
      expect(find.byType(VisaComparisonCard), findsNothing);
    });

    testWidgets('and leaves only permits for what else helps', (tester) async {
      await open(tester, 'MEX', [india]);
      expect(find.text('What would make it easier'), findsOneWidget);
      expect(
        find.textContaining('If you have permanent residence from: '),
        findsOneWidget,
      );
      expect(find.textContaining('If you have a visa'), findsNothing);
    });

    testWidgets('and does not say it all twice', (tester) async {
      await open(tester, 'IRL', [india]);
      expect(find.text('United Kingdom visa'), findsOneWidget);
      expect(find.text('What would make it easier'), findsNothing);
    });

    testWidgets('but not where you need none', (tester) async {
      await open(tester, 'NPL', [india]);
      expect(find.text('Which visa to get'), findsNothing);
    });

    for (final textScale in [1.0, 2.0]) {
      testWidgets('accessibly, with text at $textScale', (tester) async {
        final semantics = tester.ensureSemantics();
        final app = MapApp(right(data), documents: [india]);
        await app.pump(tester, location: '/country/MEX', textScale: textScale);
        await tester.pumpAndSettle();
        await expectLater(tester, meetsGuideline(textContrastGuideline));
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
        semantics.dispose();
      });
    }
  });

  group('does not repeat the answer', () {
    for (final (code, old, renewed, shown, hidden) in [
      ('MEX', '2027-06-30', '2030-01-01', 'Jan 1, 2030', 'Jun 30, 2027'),
      // Accepts expired visas too.
      ('TWN', '2026-06-30', '2030-01-01', 'Jan 1, 2030', 'Jun 30, 2026'),
    ]) {
      for (final renewedFirst in [false, true]) {
        testWidgets('for a renewed visa, but names the longer one '
            '($code, renewed first: $renewedFirst)', (tester) async {
          final visas = [
            visaOf('USA', expiry: old),
            Visa(
              id: idOf('renewed visa'),
              issuer: placeOf('USA'),
              validity: validityOf(expiry: renewed),
              entries: VisaEntries.multiple,
            ),
          ];
          await open(tester, code, [
            india,
            ...renewedFirst ? visas.reversed : visas,
          ]);
          expect(
            find.text('Your United States visa is valid until $shown.'),
            findsOneWidget,
          );
          expect(find.textContaining(hidden), findsNothing);
        });
      }
    }

    for (final renewedFirst in [false, true]) {
      testWidgets('for a visa that has been renewed '
          '(listed first: $renewedFirst)', (tester) async {
        final visas = [
          visaOf('USA', expiry: '2027-06-30'),
          Visa(
            id: idOf('renewed visa'),
            issuer: placeOf('USA'),
            validity: validityOf(expiry: '2035-01-01'),
            entries: VisaEntries.multiple,
          ),
        ];
        await open(tester, 'MEX', [
          india,
          ...renewedFirst ? visas.reversed : visas,
        ]);
        expect(find.text('No visa needed'), findsOneWidget);
        expect(find.textContaining('Jun 30, 2027'), findsNothing);
      });
    }

    testWidgets('for a second passport of the same country', (tester) async {
      await open(tester, 'NPL', [
        india,
        Passport(
          id: idOf('renewed passport'),
          issuer: placeOf('IND'),
          validity: validityOf(expiry: '2035-01-01'),
        ),
      ]);
      expect(find.text('With your India passport'), findsOneWidget);
      expect(find.text('Other ways in'), findsNothing);
    });

    testWidgets('nor the only passport it needs', (tester) async {
      final view = readyMap(data, [india]);
      final several = view.access.entries.firstWhere(
        (entry) => entry.value.ways.length > 1,
      );
      await open(tester, several.key.value, [india]);
      expect(find.text('Other ways in'), findsOneWidget);
      expect(find.text('With your India passport'), findsOneWidget);
    });
  });

  group('without a valid passport', () {
    testWidgets('says from when, and why', (tester) async {
      await open(tester, 'MEX', [passportOf('IND', expiry: '2031-12-27')]);
      expect(find.text('Your India passport expires'), findsOneWidget);
      expect(
        find.text('From Dec 28, 2031 you need a new passport'),
        findsOneWidget,
      );
      expect(find.textContaining('Add a passport'), findsNothing);
    });

    testWidgets('says so in Spanish', (tester) async {
      await open(tester, 'MEX', [
        passportOf('IND', expiry: '2031-12-27'),
      ], locale: const Locale('es'));
      expect(find.text('Tu pasaporte de India caduca'), findsOneWidget);
      expect(
        find.text('Desde el 28 dic 2031 necesitas un pasaporte nuevo'),
        findsOneWidget,
      );
    });

    testWidgets('leads to the one that expired last', (tester) async {
      final last = passportOf('BRA', expiry: '2026-12-27');
      final app = await open(tester, 'MEX', [
        passportOf('IND', expiry: '2020-01-01'),
        last,
        passportOf('NPL', expiry: '2019-01-01'),
      ]);
      Finder shown(String text) => find.descendant(
        of: find.byType(CountryPanel),
        matching: find.text(text),
      );
      expect(shown('Your Brazil passport is no longer valid'), findsOneWidget);
      expect(find.text('Expired on Dec 27, 2026'), findsOneWidget);
      expect(find.text('Add a passport to see'), findsNothing);
      expect(find.text('Add your passport'), findsNothing);
      await tester.tap(shown('Edit document'));
      await tester.pumpAndSettle();
      expect(app.router.state.uri.path, '/documents/edit/${last.id.value}');
    });
  });

  testWidgets('says nothing about days that change nothing', (tester) async {
    await open(tester, 'MEX', [
      india,
      visaOf('USA'),
      permitOf('USA', expiry: '2027-03-14'),
    ]);
    expect(find.textContaining('Mar 15, 2027'), findsNothing);
  });

  testWidgets('says how long a document must still last', (tester) async {
    await open(tester, 'PER', [india]);
    expect(
      find.text('It must stay valid for 6 months after you arrive.'),
      findsWidgets,
    );
  });

  testWidgets('says until when your document is good for it', (tester) async {
    await open(tester, 'USA', [india, visaOf('USA', expiry: '2027-02-14')]);
    expect(
      find.text('Your United States visa is valid until Feb 14, 2027.'),
      findsOneWidget,
    );
  });

  testWidgets('says that an expired visa still counts', (tester) async {
    await open(tester, 'TWN', [india, visaOf('USA', expiry: '2026-02-14')]);
    expect(find.textContaining('but still counts here'), findsOneWidget);
    expect(find.textContaining('up to 10 years ago'), findsWidgets);
  });

  testWidgets('says that your visa ends too soon', (tester) async {
    await open(tester, 'PER', [india, visaOf('USA', expiry: '2027-02-14')]);
    expect(
      find.text('Your United States visa ends too soon, on Feb 14, 2027.'),
      findsOneWidget,
    );
  });

  testWidgets('conditions follow the language, notes stay English', (
    tester,
  ) async {
    await open(tester, 'ARG', [
      india,
      visaOf('USA'),
    ], locale: const Locale('es'));
    final conditions = find.textContaining('B1');
    expect(conditions, findsWidgets);
    expect(find.textContaining('Solo'), findsWidgets);
    final notes = tester
        .widgetList<Text>(find.byType(Text))
        .where((text) => text.locale == const Locale('en'));
    expect(notes, isNotEmpty);
    expect(find.text('Notas, en inglés'), findsOneWidget);
  });

  testWidgets('also shows the condition and validity of a perk in use', (
    tester,
  ) async {
    await open(tester, 'PER', [india, visaOf('USA')]);
    expect(find.textContaining('6 months after you arrive'), findsWidgets);
    expect(find.text('No visa needed'), findsWidgets);
  });

  for (final (code, text) in [
    ('IND', 'Passport holder'),
    ('USA', 'Covered'),
    ('UMI', 'No data'),
  ]) {
    testWidgets('$code: $text', (tester) async {
      await open(tester, code, [india, visaOf('USA')]);
      expect(
        find.descendant(
          of: find.byType(CountryPanel),
          matching: find.text(text),
        ),
        findsOneWidget,
      );
    });
  }

  testWidgets('your own country does not name the passport again', (
    tester,
  ) async {
    await open(tester, 'IND', [india]);
    expect(find.text('Passport holder'), findsOneWidget);
    expect(find.textContaining('With your'), findsNothing);
  });

  testWidgets('asks for a passport first', (tester) async {
    final app = await open(tester, 'MEX', []);
    expect(find.text('Add a passport to see'), findsOneWidget);
    await tester.tap(
      find.descendant(
        of: find.byType(CountryPanel),
        matching: find.text('Add your passport'),
      ),
    );
    await tester.pumpAndSettle();
    expect(app.router.state.uri.path, '/documents/new');
  });

  for (final code in ['QQQ', 'nonsense']) {
    testWidgets('an unknown address says so and leads back ($code)', (
      tester,
    ) async {
      final app = await open(tester, code, [india]);
      expect(find.text('This country is not on the map.'), findsOneWidget);
      await tester.tap(find.byTooltip('Close'));
      await tester.pumpAndSettle();
      expect(app.router.state.uri.path, '/');
    });
  }

  testWidgets('leaves the source and the small print to the settings', (
    tester,
  ) async {
    await open(tester, 'MEX', [india]);
    expect(find.text('Notes'), findsOneWidget);
    expect(find.textContaining('Wikipedia'), findsNothing);
    expect(find.textContaining('CC BY-SA'), findsNothing);
    expect(find.textContaining('embassy before you travel'), findsNothing);
  });

  testWidgets('the star adds the country to the favorites and takes it out', (
    tester,
  ) async {
    final app = await open(tester, 'MEX', [india]);
    final add = find.byTooltip('Add to favorites');
    final remove = find.byTooltip('Remove from favorites');
    expect(find.byIcon(Icons.star_outline), findsOneWidget);
    expect(remove, findsNothing);

    await tester.tap(add);
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.star), findsOneWidget);
    expect(app.favoritesStore.favorites, favoritesOf(['MEX']));

    await tester.tap(remove);
    await tester.pumpAndSettle();
    expect(add, findsOneWidget);
    expect(app.favoritesStore.favorites, favoritesOf([]));
    expect(find.byType(SnackBar), findsNothing);
  });

  testWidgets('a favorite that cannot be saved is reported', (tester) async {
    final app = await open(tester, 'MEX', [india]);
    app.favoritesStore.saveFailure = const Some(FavoritesFailure.storage());

    await tester.tap(find.byTooltip('Add to favorites'));
    await tester.pumpAndSettle();

    expect(
      find.text("Couldn't save your favorites. Please try again."),
      findsOneWidget,
    );
    expect(find.byTooltip('Add to favorites'), findsOneWidget);
  });

  testWidgets('unreadable favorites are replaced, and reported if not', (
    tester,
  ) async {
    final app = await open(tester, 'MEX', [india]);
    app.favoritesStore.saveFailure = const Some(
      FavoritesFailure.corruptedData(),
    );

    await tester.tap(find.byTooltip('Add to favorites'));
    await tester.pumpAndSettle();

    expect(find.text("Your saved favorites couldn't be read."), findsOneWidget);
  });

  testWidgets('names the star in Spanish', (tester) async {
    await open(tester, 'MEX', [india], locale: const Locale('es'));
    await tester.tap(find.byTooltip('Añadir a favoritos'));
    await tester.pumpAndSettle();
    expect(find.byTooltip('Quitar de favoritos'), findsOneWidget);
  });

  testWidgets('a place that does not exist has no star', (tester) async {
    await open(tester, 'nowhere', [india]);
    expect(find.byTooltip('Add to favorites'), findsNothing);
  });
}
