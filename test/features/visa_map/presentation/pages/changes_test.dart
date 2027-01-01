import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_map_data.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/access_status.dart';
import 'package:visa_world_map/features/visa_map/presentation/l10n/visa_map_presentation.dart';
import 'package:visa_world_map/features/visa_map/presentation/pages/day_page.dart';
import 'package:visa_world_map/features/visa_map/presentation/pages/document_page.dart';
import 'package:visa_world_map/features/visa_map/presentation/pages/idea_page.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/map_banner.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/place_changes.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/world_map.dart';
import 'package:visa_world_map/theme/map_colors.dart';

import '../../../../helpers/fake_globe.dart';
import '../../../../helpers/fixtures.dart';
import '../../../../helpers/map_app.dart';
import '../../../../helpers/visa_data.dart';

void main() {
  late VisaMapData data;
  final india = passportOf('IND');

  setUpAll(() async => data = await shippedData());

  Future<MapApp> open(
    WidgetTester tester,
    List<TravelDocument> documents,
    String location, {
    DateTime? today,
    double textScale = 1,
    Locale locale = const Locale('en'),
  }) async {
    final app = MapApp(right(data), documents: documents, today: today);
    await app.pump(
      tester,
      location: location,
      textScale: textScale,
      locale: locale,
    );
    await tester.pumpAndSettle();
    return app;
  }

  Color? colorOf(WidgetTester tester, String code) =>
      tester.widget<WorldMap>(find.byType(WorldMap)).lit[placeOf(code)];

  Color? colorFor(WidgetTester tester, AccessStatus status) => status.colorIn(
    Theme.of(tester.element(find.byType(WorldMap))).extension<MapColors>() ??
        fail('no colors'),
  );

  Finder on(Type page, Finder matching) =>
      find.descendant(of: find.byType(page), matching: matching);

  group('a document', () {
    final visa = visaOf('USA', issued: '2017-02-15', expiry: '2027-02-14');

    testWidgets('lights only what it opens, and leads to its form', (
      tester,
    ) async {
      final app = await open(tester, [
        india,
        visa,
      ], '/documents/${visa.id.value}');
      expect(find.text('Where your United States visa helps'), findsOneWidget);
      expect(find.text('Visa, Multiple entries'), findsWidgets);
      expect(find.text('Issued on Feb 15, 2017'), findsOneWidget);
      expect(on(DocumentPage, find.textContaining('Opens ')), findsOneWidget);
      expect(colorOf(tester, 'MEX'), colorFor(tester, AccessStatus.noVisa));
      // Open without the visa, too.
      expect(colorOf(tester, 'NPL'), isNull);

      await tester.tap(on(DocumentPage, find.byTooltip('Edit document')));
      await tester.pumpAndSettle();
      expect(app.router.state.uri.path, '/documents/edit/${visa.id.value}');
      app.router.pop();
      await tester.pumpAndSettle();

      app.router.pop();
      await tester.pumpAndSettle();
      expect(find.byType(MapBanner), findsNothing);
      expect(colorOf(tester, 'NPL'), colorFor(tester, AccessStatus.noVisa));
    });

    testWidgets('that all depends on lists what it opens by itself', (
      tester,
    ) async {
      await open(tester, [india, visa], '/documents/${india.id.value}');
      expect(find.textContaining('your only valid passport'), findsOneWidget);
      expect(find.text('Where your India passport helps'), findsOneWidget);
      expect(on(DocumentPage, find.textContaining('No visa (')), findsOne);
      expect(colorOf(tester, 'NPL'), colorFor(tester, AccessStatus.noVisa));
      // The visa opens it, not the passport.
      expect(colorOf(tester, 'MEX'), isNull);
      // The globe turns to where it is from.
      final map = tester.widget<WorldMap>(find.byType(WorldMap));
      expect(map.turnTo, {placeOf('IND')});
    });

    testWidgets('says when there are no rules for it', (tester) async {
      final brazil = passportOf('BRA');
      await open(tester, [brazil], '/documents/${brazil.id.value}');
      expect(on(DocumentPage, find.text('No visa rules yet')), findsOne);
      expect(colorOf(tester, 'BRA'), colorFor(tester, AccessStatus.home));
    });

    testWidgets('that has expired shows where it helped', (tester) async {
      final old = visaOf('USA', expiry: '2015-01-01');
      await open(tester, [india, old], '/documents/${old.id.value}');
      expect(on(DocumentPage, find.text('Expired on Jan 1, 2015')), findsOne);
      expect(find.textContaining('its last day, this is'), findsOneWidget);
      expect(find.text('Where your United States visa helped'), findsOne);
      expect(on(DocumentPage, find.textContaining('Opened ')), findsOne);
      expect(colorOf(tester, 'MEX'), colorFor(tester, AccessStatus.noVisa));
    });

    testWidgets('that has expired may have done nothing', (tester) async {
      final old = visaOf('USA', expiry: '2015-01-01');
      final both = [
        india,
        old,
        Visa(
          id: idOf('renewed'),
          issuer: old.issuer,
          validity: validityOf(issued: '2010-01-01'),
          entries: VisaEntries.multiple,
        ),
      ];
      await open(tester, both, '/documents/${old.id.value}');
      expect(find.textContaining('Even on its last day'), findsOneWidget);
      expect(find.byType(MapBanner), findsNothing);
    });

    for (final (locale, kind, text) in const [
      (
        Locale('en'),
        'Transit visa',
        'For changing planes or passing through. It opens no country on the '
            'map.',
      ),
      (
        Locale('es'),
        'Visado de tránsito',
        'Para hacer escala o ir de paso. No te abre ningún país en el mapa.',
      ),
    ]) {
      for (final (name, expiry) in const [
        ('', '2027-02-14'),
        (' that has expired', '2015-01-01'),
      ]) {
        testWidgets('for transit$name says what it is for, $locale', (
          tester,
        ) async {
          final transit = transitVisaOf('USA', expiry: expiry);
          await open(
            tester,
            [india, transit],
            '/documents/${transit.id.value}',
            locale: locale,
          );
          expect(on(DocumentPage, find.text(kind)), findsWidgets);
          expect(on(DocumentPage, find.text(text)), findsOneWidget);
          expect(find.byType(PlaceChangesSection), findsNothing);
          expect(find.byType(MapBanner), findsNothing);
        });
      }
    }

    testWidgets('says when it changes nothing', (tester) async {
      final twin = Visa(
        id: idOf('twin'),
        issuer: visa.issuer,
        validity: validityOf(issued: '2017-02-15', expiry: '2027-02-14'),
        entries: VisaEntries.multiple,
      );
      await open(tester, [india, visa, twin], '/documents/${visa.id.value}');
      expect(find.textContaining('makes no difference'), findsOneWidget);
      expect(find.byType(MapBanner), findsNothing);
    });

    testWidgets('that does not exist is said to be missing', (tester) async {
      for (final id in [visa.id.value, 'nonsense']) {
        await open(tester, [india], '/documents/$id');
        expect(find.text("This document isn't on this device."), findsOne);
        expect(colorOf(tester, 'NPL'), colorFor(tester, AccessStatus.noVisa));
      }
    });
  });

  group('a day', () {
    final visa = visaOf('USA', expiry: '2027-02-14');

    testWidgets('has its own map, until it is closed', (tester) async {
      final app = await open(tester, [india, visa], '/timeline/2027-02-15');
      expect(find.text('Map as of Feb 15, 2027'), findsOneWidget);
      expect(colorOf(tester, 'MEX'), colorFor(tester, AccessStatus.embassy));

      // A country is about today again, and closes to the day.
      await tester.scrollUntilVisible(
        on(DayPage, find.text('Mexico')),
        200,
        scrollable: on(DayPage, find.byType(Scrollable)).first,
      );
      await tester.tap(on(DayPage, find.text('Mexico')));
      await tester.pumpAndSettle();
      expect(app.router.state.uri.path, '/country/MEX');
      expect(find.byType(MapBanner), findsNothing);
      expect(colorOf(tester, 'MEX'), colorFor(tester, AccessStatus.noVisa));
      app.router.pop();
      await tester.pumpAndSettle();
      expect(find.byType(MapBanner), findsOneWidget);

      await tester.tap(find.byTooltip('Close').last);
      await tester.pumpAndSettle();
      expect(app.router.state.uri.path, '/');
      expect(find.byType(MapBanner), findsNothing);
      expect(colorOf(tester, 'MEX'), colorFor(tester, AccessStatus.noVisa));
    });

    testWidgets('groups the places', (tester) async {
      await open(tester, [india, visa], '/timeline/2027-02-15');
      expect(on(DayPage, find.text('In 44 days')), findsOneWidget);
      expect(
        on(DayPage, find.textContaining('countries get harder')),
        findsOneWidget,
      );
    });

    testWidgets('gives each place its reason when there are several', (
      tester,
    ) async {
      await open(tester, [
        india,
        visa,
        visaOf('GBR', expiry: '2027-02-14'),
      ], '/timeline/2027-02-15');
      expect(
        on(DayPage, find.textContaining('visa is no longer valid')).evaluate(),
        hasLength(greaterThan(1)),
      );
    });

    testWidgets('blames the visa for a perk that asks for more time', (
      tester,
    ) async {
      // Bermuda asks for 45 days, and Malaysia changes its rules, on one day.
      await open(
        tester,
        [india, visa],
        '/timeline/2027-01-01',
        today: DateTime(2026, 12, 27),
      );
      Future<void> expectReason(String place, String reason) async {
        final name = on(DayPage, find.text(place));
        await tester.scrollUntilVisible(
          name,
          100,
          scrollable: on(DayPage, find.byType(Scrollable)).first,
        );
        expect(
          find.descendant(
            of: find.ancestor(of: name, matching: find.byType(PlaceChangeRow)),
            matching: find.text(reason),
          ),
          findsOneWidget,
        );
      }

      await expectReason(
        'Bermuda',
        'Your United States visa has too little time left',
      );
      await expectReason('Malaysia', 'New rules for your India passport');
      // Not said twice.
      expect(
        on(DayPage, find.textContaining('for some countries')),
        findsNothing,
      );
    });

    testWidgets('can have nothing to list', (tester) async {
      await open(tester, [
        passportOf('IND', expiry: '2027-02-14'),
      ], '/timeline/2027-02-15');
      expect(
        on(DayPage, find.textContaining('You need a valid passport')),
        findsOneWidget,
      );
      expect(colorOf(tester, 'MEX'), isNull);
    });

    for (final address in ['/timeline/2027-02-16', '/timeline/soon']) {
      testWidgets('$address changes nothing', (tester) async {
        await open(tester, [india, visa], address);
        expect(find.text('Nothing changes on this day.'), findsOneWidget);
      });
    }
  });

  group('a visa', () {
    testWidgets('has a map as if you had it', (tester) async {
      final app = await open(tester, [india], '/plan/USA');
      expect(find.text('With United States visa'), findsOneWidget);
      expect(colorOf(tester, 'MEX'), colorFor(tester, AccessStatus.noVisa));
      app.router.pop();
      await tester.pumpAndSettle();
      expect(colorOf(tester, 'MEX'), colorFor(tester, AccessStatus.embassy));
    });

    testWidgets('turns the globe to where it is from', (tester) async {
      final app = await open(tester, [india], '/');
      final home = FakeGlobe.current.last('turn');
      app.router.push<void>('/plan/schengen').ignore();
      await tester.pumpAndSettle();
      final europe = FakeGlobe.current.last('turn');
      expect(europe['lng'], inInclusiveRange(5, 25));
      expect(europe['lng'], isNot(home['lng']));
    });

    testWidgets('of a zone tells the small print', (tester) async {
      await open(tester, [india], '/plan/schengen');
      expect(find.text('With Schengen area visa'), findsOneWidget);
      expect(on(IdeaPage, find.text('Schengen area visa')), findsOneWidget);
      expect(on(IdeaPage, find.text('60 new places')), findsOneWidget);
      expect(
        find.text('Only 47 new places with a single-entry visa'),
        findsOneWidget,
      );
      expect(
        find.text(
          'Fewer if it comes from Iceland, Liechtenstein, Norway or '
          'Switzerland',
        ),
        findsOneWidget,
      );
      await tester.scrollUntilVisible(
        on(IdeaPage, find.text('10 more places get easier')),
        400,
        scrollable: on(IdeaPage, find.byType(Scrollable)).first,
      );
    });

    testWidgets('may only make places easier', (tester) async {
      await open(tester, [india], '/plan/ISR');
      expect(on(IdeaPage, find.text('2 countries get easier')), findsOneWidget);
      expect(on(IdeaPage, find.textContaining('more places')), findsNothing);
    });

    for (final address in ['/plan/IND', '/plan/nowhere', '/plan/gcc']) {
      testWidgets('$address opens nothing', (tester) async {
        await open(tester, [india], address);
        expect(
          find.text('This visa opens nothing new for you.'),
          findsOneWidget,
        );
      });
    }
  });

  group('a residence permit', () {
    testWidgets('has a map as if you had it', (tester) async {
      await open(tester, [india], '/plan/USA/permit');
      expect(find.text('With United States permit'), findsOneWidget);
      expect(on(IdeaPage, find.text('United States permit')), findsOneWidget);
      expect(on(IdeaPage, find.text('15 new places')), findsOneWidget);
      expect(
        find.text('24 new places with permanent residence'),
        findsOneWidget,
      );
      expect(on(IdeaPage, find.textContaining('You apply')), findsNothing);
      expect(colorOf(tester, 'MEX'), colorFor(tester, AccessStatus.embassy));
      expect(colorOf(tester, 'USA'), colorFor(tester, AccessStatus.covered));
    });

    testWidgets('of a zone is the one of a member', (tester) async {
      await open(tester, [india], '/plan/schengen/permit');
      expect(find.text('With Schengen area permit'), findsOneWidget);
      expect(on(IdeaPage, find.text('Schengen area permit')), findsOneWidget);
      expect(find.textContaining('Fewer if it comes from'), findsOneWidget);
    });

    testWidgets('says no more when a permanent one is no better', (
      tester,
    ) async {
      await open(tester, [india], '/plan/ARE/permit');
      expect(on(IdeaPage, find.text('3 new places')), findsOneWidget);
      expect(find.textContaining('permanent residence'), findsNothing);
    });

    for (final address in ['/plan/IND/permit', '/plan/nowhere/permit']) {
      testWidgets('$address opens nothing', (tester) async {
        await open(tester, [india], address);
        expect(
          find.text('This residence permit opens nothing new for you.'),
          findsOneWidget,
        );
      });
    }
  });

  for (final address in [
    '/timeline/2027-02-15',
    '/plan/schengen',
    '/plan/schengen/permit',
  ]) {
    testWidgets('$address meets accessibility guidelines', (tester) async {
      final semantics = tester.ensureSemantics();
      final documents = [india, visaOf('USA', expiry: '2027-02-14')];
      await open(tester, documents, address);
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      await expectLater(tester, meetsGuideline(textContrastGuideline));
      semantics.dispose();
    });

    testWidgets('$address fits large text, in Spanish', (tester) async {
      final documents = [india, visaOf('USA', expiry: '2027-02-14')];
      await open(
        tester,
        documents,
        address,
        textScale: 2,
        locale: const Locale('es'),
      );
      expect(tester.takeException(), isNull);
      expect(
        find.textContaining(RegExp('Mapa|Con visado|Con permiso')),
        findsOneWidget,
      );
    });
  }
}
