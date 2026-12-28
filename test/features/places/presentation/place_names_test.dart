import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/features/places/domain/entities/place.dart';
import 'package:visa_world_map/features/places/presentation/l10n/place_names.dart';
import 'package:visa_world_map/features/places/presentation/widgets/place_flag.dart';
import 'package:visa_world_map/features/settings/domain/value_objects/app_language.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_catalog.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/place_search_field.dart';
import 'package:visa_world_map/l10n/l10n.dart';

import '../../../helpers/fixtures.dart';
import '../../../helpers/visa_data.dart';

void main() {
  late VisaCatalog catalog;
  setUpAll(() async => catalog = (await shippedData()).catalog);

  final english = PlaceNames(const Locale('en'));
  final spanish = PlaceNames(const Locale('es'));

  Place place(String code) => catalog.places[placeOf(code)]!;

  test('every place has its own name in every language of the app', () {
    for (final locale in AppLocalizations.supportedLocales) {
      final names = PlaceNames(locale);
      final seen = <String>{};
      for (final code in catalog.places.keys) {
        final name = names.nameOf(code);
        expect(name, isNot(code.value), reason: '$code in $locale');
        expect(seen.add(name), isTrue, reason: '$name twice in $locale');
      }
    }
  });

  test('names are translated', () {
    expect(english.nameOf(placeOf('DEU')), 'Germany');
    expect(spanish.nameOf(placeOf('DEU')), 'Alemania');
    expect(english.nameOf(placeOf('XNC')), 'Northern Cyprus');
    expect(spanish.nameOf(placeOf('XNC')), isNot('Northern Cyprus'));
  });

  test('an unknown code stands for itself', () {
    expect(english.nameOf(placeOf('QQQ')), 'QQQ');
  });

  test('each build compiles in the names of every language it ships', () {
    for (final file in Directory('config').listSync().whereType<File>()) {
      if (!file.path.endsWith('.json')) continue;
      final config =
          jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
      expect(config.keys.where((key) => key.startsWith('l10n-')).toSet(), {
        for (final language in AppLanguage.values) 'l10n-${language.code}',
      }, reason: file.path);
    }
  });

  test('finds places by the start of a word, in both languages', () {
    expect(spanish.matches(place('DEU'), 'alem'), isTrue);
    expect(spanish.matches(place('DEU'), 'Germ'), isTrue);
    expect(english.matches(place('USA'), 'states'), isTrue);
    expect(english.matches(place('ISL'), 'land'), isFalse);
  });

  test('accents and capitals do not matter', () {
    expect(foldForSearch(' PERÚ '), 'peru');
    expect(spanish.matches(place('PER'), 'peru'), isTrue);
    expect(english.matches(place('CIV'), "cote d'ivoire"), isTrue);
  });

  test('sorts by name, not by code', () {
    final codes = ['DEU', 'ESP', 'ALA', 'AUT'].map(placeOf);
    expect(
      [for (final code in english.sorted(codes)) code.value],
      ['ALA', 'AUT', 'DEU', 'ESP'],
    );
    expect(
      [for (final code in spanish.sorted(codes)) code.value],
      ['DEU', 'AUT', 'ESP', 'ALA'],
    );
  });

  group('search', () {
    final l10n = lookupAppLocalizations(const Locale('en'));
    Set<String> found(String query) => {
      for (final place in catalog.search(query, names: english, l10n: l10n))
        place.code.value,
    };

    test('nothing typed finds everything', () {
      expect(found(''), hasLength(catalog.places.length));
    });

    test('the name of a zone finds its members', () {
      expect(
        found('schengen'),
        hasLength(catalog.zones[Zone.schengen]!.length),
      );
      expect(found('gulf'), containsAll(['ARE', 'QAT', 'OMN']));
      expect(found('european union'), contains('IRL'));
    });

    test('two letters only match names', () {
      expect(found('eu'), isNot(contains('IRL')));
    });
  });

  testWidgets('without the delegate the names still follow the locale', (
    tester,
  ) async {
    late String name;
    await tester.pumpWidget(
      Localizations(
        locale: const Locale('es'),
        delegates: const [DefaultWidgetsLocalizations.delegate],
        child: Builder(
          builder: (context) {
            name = context.placeNames.nameOf(placeOf('DEU'));
            return const SizedBox.shrink();
          },
        ),
      ),
    );
    expect(name, 'Alemania');
  });

  testWidgets('a flag is an emoji, a picture, or a globe', (tester) async {
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: Column(
          children: [
            PlaceFlag(place('IND')),
            PlaceFlag(place('XAB')),
            const Flag(None()),
          ],
        ),
      ),
    );
    expect(find.text('🇮🇳'), findsOneWidget);
    expect(
      find.image(const AssetImage('assets/flags/XAB.png')),
      findsOneWidget,
    );
    expect(find.byIcon(Icons.public), findsOneWidget);
  });

  test('every place has a flag, and every picture is there', () {
    final pictures = <String>{};
    for (final place in catalog.places.values) {
      expect(place.flag.isSome(), isTrue, reason: '${place.code}');
      place.flag.map(
        (flag) => flag.show(
          emoji: (_) {},
          picture: (code) => pictures.add(Flag.pictureOf(code)),
        ),
      );
    }
    expect(
      Directory('assets/flags').listSync().map((file) => file.path).toSet(),
      pictures,
    );
  });
}
