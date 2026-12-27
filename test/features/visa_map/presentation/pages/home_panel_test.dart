import 'package:app_core/app_core.dart';
import 'package:app_core/testing.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:visa_world_map/di/injection.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/travel_documents/domain/failures/travel_documents_failure.dart';
import 'package:visa_world_map/features/travel_documents/presentation/bloc/travel_documents_bloc.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/map_view.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_map_data.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/access_status.dart';
import 'package:visa_world_map/features/visa_map/presentation/bloc/visa_map_bloc.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/access_bar.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/documents_tab.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/preview_banner.dart';

import '../../../../helpers/fixtures.dart';
import '../../../../helpers/map_app.dart';
import '../../../../helpers/visa_data.dart';

void main() {
  late VisaMapData data;
  setUpAll(() async => data = await shippedData());

  setUp(() => getIt.registerSingleton<IdGenerator>(SequentialIdGenerator()));
  tearDown(getIt.reset);

  final india = passportOf('IND');
  // Tall, so that long lists are built.
  const size = Size(1000, 2400);

  Future<MapApp> open(
    WidgetTester tester,
    List<TravelDocument> documents, {
    String? tab,
    DateTime? today,
    Locale locale = const Locale('en'),
  }) async {
    final app = MapApp(right(data), documents: documents, today: today);
    await app.pump(tester, size: size, locale: locale);
    if (tab != null) {
      await tester.tap(tabNamed(tab));
      await tester.pumpAndSettle();
    }
    return app;
  }

  /// What screen readers say in place of numbers and arrows.
  Finder labelled(String label) => find.byWidgetPredicate(
    (widget) => widget is Semantics && widget.properties.label == label,
  );

  /// Scrolls [finder] to the middle, clear of what floats at the edges.
  Future<void> show(WidgetTester tester, Finder finder) async {
    await Scrollable.ensureVisible(tester.element(finder), alignment: 0.5);
    await tester.pumpAndSettle();
  }

  MapView viewOf(MapApp app) => switch (app.map.state) {
    VisaMapReady(:final view) => view,
    final other => fail('$other'),
  };

  group('headline', () {
    testWidgets('invites, then counts', (tester) async {
      final app = await open(tester, []);
      expect(find.text('See where your passport takes you'), findsOneWidget);

      app.map.add(VisaMapEvent.documentsChanged([india]));
      await tester.pumpAndSettle();
      expect(find.text('${viewOf(app).reachable}'), findsOneWidget);
      expect(find.text('places without an embassy visit'), findsOneWidget);
    });

    testWidgets('says when there are no rules for a passport', (tester) async {
      await open(tester, [passportOf('BRA')]);
      expect(find.text('No visa rules for your passport yet'), findsOneWidget);
    });
  });

  group('countries', () {
    testWidgets('show how to get in, and open', (tester) async {
      final app = await open(tester, [india]);
      expect(find.text('Afghanistan'), findsOneWidget);
      await tester.tap(find.text('Albania'));
      await tester.pumpAndSettle();
      expect(app.router.state.uri.path, '/country/ALB');
    });

    testWidgets('have no status without a passport', (tester) async {
      final app = await open(tester, []);
      expect(find.byType(AccessBar), findsNothing);
      await tester.tap(find.text('Add your passport'));
      await tester.pumpAndSettle();
      expect(app.router.state.uri.toString(), '/documents/new?kind=passport');
    });

    testWidgets('can be searched', (tester) async {
      await open(tester, [india]);
      await tester.tap(find.byIcon(Icons.search));
      await tester.pumpAndSettle();
      expect(find.byType(AccessBar), findsNothing);
      await tester.enterText(find.byType(TextField), 'thai');
      await tester.pumpAndSettle();
      expect(find.text('Thailand'), findsOneWidget);
      expect(find.text('Afghanistan'), findsNothing);
      expect(find.text('Up to 30 days'), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'atlantis');
      await tester.pumpAndSettle();
      expect(find.textContaining('No country matches'), findsOneWidget);

      await tester.tap(find.byTooltip('Clear search'));
      await tester.pumpAndSettle();
      expect(find.text('Afghanistan'), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'thai');
      await tester.pumpAndSettle();
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(find.byType(AccessBar), findsOneWidget);
      expect(find.text('Afghanistan'), findsOneWidget);
    });

    testWidgets('are all there again after another tab', (tester) async {
      await open(tester, [india]);
      await tester.tap(find.byIcon(Icons.search));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), 'thai');
      await tester.pumpAndSettle();
      expect(find.text('Afghanistan'), findsNothing);
      await tester.tap(tabNamed('Documents'));
      await tester.pumpAndSettle();
      await tester.tap(tabNamed('Countries'));
      await tester.pumpAndSettle();
      expect(find.text('Afghanistan'), findsOneWidget);
    });

    testWidgets('can be filtered, with a finger or a screen reader', (
      tester,
    ) async {
      final semantics = tester.ensureSemantics();
      final app = await open(tester, [india]);
      final count = viewOf(app).countOf(AccessStatus.restricted);
      final chip = find.semantics.byLabel('Restricted, $count');
      tester.semantics.tap(chip);
      await tester.pumpAndSettle();
      expect(find.text('Pakistan'), findsOneWidget);
      expect(find.text('Albania'), findsNothing);

      final restricted = find.descendant(
        of: find.byType(AccessBar),
        matching: find.text('$count Restricted', findRichText: true),
      );
      await show(tester, restricted);
      await tester.tap(restricted);
      await tester.pumpAndSettle();
      expect(find.text('Albania'), findsOneWidget);
      semantics.dispose();
    });
  });

  group('documents that cannot be read', () {
    testWidgets('are not the same as none', (tester) async {
      final app = MapApp(right(data))
        ..answerDocuments(
          const Stream.empty(),
          initial: const TravelDocumentsState.unavailable(
            TravelDocumentsFailure.storage(),
          ),
        );
      await app.pump(tester);
      expect(
        find.text("Your saved documents couldn't be read. Please try again."),
        findsOneWidget,
      );
      await tester.tap(find.text('Try again'));
      verify(() => app.documents.add(const TravelDocumentsEvent.started()))
          .called(1);
    });

    testWidgets('have to be added again when they are damaged', (tester) async {
      final app = MapApp(right(data))
        ..answerDocuments(
          const Stream.empty(),
          initial: const TravelDocumentsState.unavailable(
            TravelDocumentsFailure.corruptedData(),
          ),
        );
      await app.pump(tester);
      expect(find.textContaining('Please add them again'), findsOneWidget);
      expect(find.text('Try again'), findsNothing);
    });
  });

  group('documents', () {
    testWidgets('start with an explanation', (tester) async {
      await open(tester, [], tab: 'Documents');
      expect(find.textContaining('They stay on this device'), findsOneWidget);
      expect(find.text('Add your passport'), findsOneWidget);
    });

    testWidgets('say what they are and how long they last', (tester) async {
      await open(tester, [
        india,
        passportOf('BRA', expiry: '2030-01-01'),
        visaOf('USA', expiry: '2027-02-14'),
        visaOf('GBR', expiry: '2027-01-02', entries: VisaEntries.single),
        permitOf('DEU', expiry: '2027-01-01'),
        permitOf('CAN', duration: PermitDuration.permanent),
      ], tab: 'Documents');
      expect(find.byType(DocumentCard), findsNWidgets(6));
      for (final text in [
        'Passport',
        'Passport, No visa rules yet',
        'Visa, Multiple entries',
        'Visa, Single entry',
        'Residence permit, Temporary',
        'Residence permit, Permanent',
        'Valid until Feb 14, 2027',
        '43 days left',
        'Last day',
        'Expired on Jan 1, 2027',
      ]) {
        expect(find.text(text), findsOneWidget, reason: text);
      }
      // Only permanent residence needs no date.
      expect(find.text('No expiry date'), findsOneWidget);
      expect(find.text('Add expiry date'), findsOneWidget);
    });

    testWidgets('open for changes; new ones start as a visa', (tester) async {
      final visa = visaOf('USA');
      final app = await open(tester, [india, visa], tab: 'Documents');
      await tester.tap(find.text('Visa, Multiple entries'));
      await tester.pumpAndSettle();
      expect(app.router.state.uri.path, '/documents/edit/${visa.id.value}');

      app.router.pop();
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Add document'));
      await tester.pumpAndSettle();
      expect(app.router.state.uri.path, '/documents/new');
    });
  });

  group('timeline', () {
    testWidgets('can be empty', (tester) async {
      await open(tester, [india], tab: 'Timeline');
      expect(find.textContaining('Nothing changes from here'), findsOneWidget);
    });

    testWidgets('lists what changes, and shows the map of that day', (
      tester,
    ) async {
      final app = await open(tester, [
        india,
        visaOf('USA', expiry: '2027-02-14'),
      ], tab: 'Timeline');
      expect(find.text('Feb 15, 2027'), findsOneWidget);
      expect(find.text('44'), findsOneWidget);
      expect(
        find.text('Your United States visa is no longer valid'),
        findsOneWidget,
      );
      expect(find.text('Mexico'), findsNothing);

      final showAll = find.textContaining('Show all').last;
      await show(tester, showAll);
      await tester.tap(showAll);
      await tester.pumpAndSettle();
      expect(find.text('Mexico'), findsOneWidget);
      expect(labelled('No visa, then Embassy'), findsWidgets);
      await show(tester, find.text('Show less'));
      await tester.tap(find.text('Show less'));
      await tester.pumpAndSettle();
      expect(find.text('Mexico'), findsNothing);

      final showMap = find.text('See map on Feb 15, 2027');
      await show(tester, showMap);
      await tester.tap(showMap);
      await tester.pumpAndSettle();
      expect(viewOf(app).date, dateOf('2027-02-15'));
      expect(find.text('Map as of Feb 15, 2027'), findsOneWidget);

      await tester.tap(
        find.descendant(
          of: find.byType(PreviewBanner),
          matching: find.text('Back to today'),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byType(PreviewBanner), findsNothing);
      expect(viewOf(app).date, dateOf('2027-01-02'));
    });

    testWidgets('its entry also goes back to today, and rows open', (
      tester,
    ) async {
      final app = await open(
        tester,
        [india],
        tab: 'Timeline',
        today: DateTime(2026, 12, 31),
      );
      expect(labelled('Tomorrow'), findsOneWidget);
      expect(find.text('New rules for your India passport'), findsOneWidget);
      expect(find.text('1 country gets harder'), findsOneWidget);

      await tester.tap(find.text('See map on Jan 1, 2027'));
      await tester.pumpAndSettle();
      expect(viewOf(app).preview, Some(dateOf('2027-01-01')));
      await tester.tap(find.text('Back to today').last);
      await tester.pumpAndSettle();
      expect(viewOf(app).preview, const None());

      await tester.tap(find.text('Malaysia'));
      await tester.pumpAndSettle();
      expect(app.router.state.uri.path, '/country/MYS');
    });

    testWidgets('gives each country its reason when there are several', (
      tester,
    ) async {
      await open(tester, [
        india,
        visaOf('USA', expiry: '2027-02-14'),
        visaOf('GBR', expiry: '2027-02-14'),
      ], tab: 'Timeline');
      expect(
        find
                .text('Your United States visa is no longer valid')
                .evaluate()
                .length +
            find
                .text('Your United Kingdom visa is no longer valid')
                .evaluate()
                .length,
        greaterThan(2),
      );
    });

    testWidgets('says when another document makes up for it', (tester) async {
      await open(tester, [
        india,
        visaOf('USA', expiry: '2027-02-14'),
        visaOf('USA'),
      ], tab: 'Timeline');
      expect(find.textContaining('make up for it'), findsWidgets);
    });

    testWidgets('names a shorter stay', (tester) async {
      // With a British visa Indians may stay in some places for longer.
      await open(tester, [
        india,
        visaOf('GBR', expiry: '2027-02-14'),
      ], tab: 'Timeline');
      expect(find.textContaining('stay less long'), findsWidgets);
    });

    testWidgets('puts changes in order', (tester) async {
      await open(
        tester,
        [india, visaOf('GBR', expiry: '2027-02-14')],
        tab: 'Timeline',
        today: DateTime(2026, 12, 27),
      );
      expect(
        tester.getTopLeft(find.text('Jan 1, 2027')).dy,
        lessThan(tester.getTopLeft(find.text('Feb 15, 2027')).dy),
      );
    });
  });

  testWidgets('is translated, countries included', (tester) async {
    await open(tester, [
      india,
      visaOf('USA', expiry: '2027-02-14'),
    ], locale: const Locale('es'));
    expect(tabNamed('Países'), findsOneWidget);
    expect(find.text('Alemania'), findsOneWidget);
    await tester.tap(tabNamed('Documentos'));
    await tester.pumpAndSettle();
    expect(find.text('Estados Unidos'), findsOneWidget);
    expect(find.textContaining('14 feb 2027'), findsOneWidget);
  });
}
