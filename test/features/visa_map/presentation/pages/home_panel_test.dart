import 'package:app_core/app_core.dart';
import 'package:app_core/testing.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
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
import 'package:visa_world_map/features/visa_map/presentation/pages/search_page.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/access_bar.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/document_icon.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/documents_tab.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/flap_number.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/more_tab.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/plan_tab.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/status_filter.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/timeline_tab.dart';
import 'package:visa_world_map/theme/app_theme.dart';
import 'package:visa_world_map/theme/map_colors.dart';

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
    bool reduceMotion = false,
  }) async {
    final app = MapApp(right(data), documents: documents, today: today);
    await app.pump(
      tester,
      size: size,
      locale: locale,
      reduceMotion: reduceMotion,
    );
    if (tab != null) {
      await tester.openSection(tab);
    }
    return app;
  }

  /// What screen readers say in place of numbers and arrows.
  Finder labelled(String label) => find.byWidgetPredicate(
    (widget) => widget is Semantics && widget.properties.label == label,
  );

  /// Scrolls [finder] to the middle, clear of what floats at the edges.
  MapView viewOf(MapApp app) => switch (app.map.state) {
    VisaMapReady(:final view) => view,
    final other => fail('$other'),
  };

  group('headline', () {
    testWidgets('invites, then counts', (tester) async {
      final app = await open(tester, []);
      expect(find.text('See where your passport takes you'), findsOneWidget);
      expect(viewOf(app).reachableShare, 0);

      app.map.add(VisaMapEvent.documentsChanged([india].lock));
      await tester.pumpAndSettle();
      expect(
        find.byWidgetPredicate(
          (widget) =>
              widget is FlapNumber && widget.text == '${viewOf(app).reachable}',
        ),
        findsOneWidget,
      );
      expect(viewOf(app).reachableShare, inExclusiveRange(0.49, 0.5));
      expect(find.text('of ${viewOf(app).total} places (50%)'), findsOneWidget);
      expect(find.text('visa-free, on arrival or online'), findsOneWidget);
    });

    testWidgets('counts what the filter shows', (tester) async {
      final semantics = tester.ensureSemantics();
      final app = await open(tester, [india]);
      final count = viewOf(app).countOf(AccessStatus.restricted);
      final total = viewOf(app).total;
      tester.semantics.tap(find.semantics.byLabel('Restricted, $count'));
      await tester.pump();
      // The words fade into the new ones; the number flips.
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.text('visa-free, on arrival or online'), findsOneWidget);
      expect(find.text('in your filter'), findsOneWidget);
      await tester.pumpAndSettle();
      expect(viewOf(app).shownCount, count);
      expect(
        find.byWidgetPredicate(
          (widget) =>
              widget is FlapNumber && widget.text == '$count'.padLeft(3, '0'),
        ),
        findsOneWidget,
      );
      // Three tiles, also for a small number.
      expect(count, lessThan(100));
      expect(find.text('visa-free, on arrival or online'), findsNothing);
      expect(find.text('in your filter'), findsOneWidget);
      final share = (count / total * 100).round();
      expect(find.text('of $total places ($share%)'), findsOneWidget);
      expect(
        find.bySemanticsLabel(
          '$count of $total places, $share%, are in your filter',
        ),
        findsOneWidget,
      );
      semantics.dispose();
    });

    testWidgets('says when the last passport has expired', (tester) async {
      await open(tester, [passportOf('IND', expiry: '2027-01-01')]);
      expect(
        find.text('Your India passport is no longer valid'),
        findsOneWidget,
      );
      expect(find.text('Edit document'), findsOneWidget);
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
      final app = await open(tester, [india]);
      await tester.openSection('Timeline');
      await tester.tap(find.byIcon(Icons.search));
      await tester.pumpAndSettle();
      expect(app.router.state.uri.path, '/search');
      Finder found(String text) => find.descendant(
        of: find.byType(SearchPage),
        matching: find.textContaining(text),
      );
      await tester.enterText(find.byType(TextField), 'thai');
      await tester.pumpAndSettle();
      expect(found('Thailand'), findsOneWidget);
      expect(found('Afghanistan'), findsNothing);
      expect(found('Up to 30 days'), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'atlantis');
      await tester.pumpAndSettle();
      expect(found('No country matches'), findsOneWidget);

      await tester.tap(find.byTooltip('Clear search'));
      await tester.pumpAndSettle();
      expect(found('Afghanistan'), findsOneWidget);

      // The bar below is as it was.
      await tester.tap(find.byTooltip('Close'));
      await tester.pumpAndSettle();
      expect(app.router.state.uri.path, '/');
      expect(find.byType(TimelineTab), findsOneWidget);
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
        of: find.byType(StatusFilter),
        matching: find.text('Restricted'),
      );
      await tester.ensureVisible(restricted);
      await tester.pumpAndSettle();
      await tester.tap(restricted);
      await tester.pumpAndSettle();
      expect(find.text('Albania'), findsOneWidget);

      // One button takes every filter off.
      await tester.tap(restricted);
      await tester.pumpAndSettle();
      expect(find.text('Albania'), findsNothing);
      await tester.ensureVisible(find.bySemanticsLabel('Show all places'));
      await tester.pumpAndSettle();
      await tester.tap(find.bySemanticsLabel('Show all places'));
      await tester.pumpAndSettle();
      expect(viewOf(app).filter, isEmpty);
      expect(find.bySemanticsLabel('Show all places'), findsNothing);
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
        passportOf('NPL', expiry: '2020-05-01'),
        permanentPermitOf('CAN'),
      ], tab: 'Documents');
      // One in front of each stack.
      expect(find.byType(DocumentCard), findsNWidgets(2));
      for (final text in [
        'Valid',
        'Expired',
        // The country on the front. The picture says what it is.
        'INDIA',
        'Valid until Dec 31, 2099',
        'BRAZIL',
        '43 days left',
        'Last day',
        'NEPAL',
        'Expired\nMay 1, 2020',
        'Expired\nJan 1, 2027',
        // Only permanent residence does not end.
        'No expiry date',
      ]) {
        expect(find.text(text), findsOneWidget, reason: text);
      }
      expect(find.text('Passport'), findsNothing);
      expect(find.bySemanticsLabel(RegExp('India, Passport')), findsOne);
      expect(find.bySemanticsLabel(RegExp('United States, Visa')), findsOne);
      // Every card shows what it is, also those behind.
      expect(find.byType(DocumentIcon), findsNWidgets(7));
    });

    testWidgets('say only when an expired one ended', (tester) async {
      await open(tester, [
        india,
        permitOf('DEU', expiry: '2026-11-30'),
      ], tab: 'Documents');
      expect(find.text('GERMANY'), findsOneWidget);
      expect(find.text('Expired\nNov 30, 2026'), findsOneWidget);
      expect(
        find.bySemanticsLabel(RegExp('Germany, Residence permit')),
        findsOne,
      );
      expect(find.text('Temporary'), findsNothing);
      expect(find.textContaining('Opened '), findsNothing);
    });

    for (final document in [
      visaOf('USA'),
      permitOf('DEU'),
      permanentPermitOf('CAN'),
    ]) {
      testWidgets('show ${document.issuer.value} in front without a passport', (
        tester,
      ) async {
        await open(tester, [document], tab: 'Documents');
        expect(find.byType(DocumentCard), findsOneWidget);
        expect(find.byType(DocumentIcon), findsOneWidget);
        expect(find.text('Add your passport'), findsOneWidget);
      });
    }

    testWidgets('say when a passport has no rules', (tester) async {
      await open(tester, [passportOf('BRA')], tab: 'Documents');
      expect(find.text('No visa rules yet'), findsOneWidget);
    });

    testWidgets('count months and years when there are many', (tester) async {
      await open(tester, [
        passportOf('IND', expiry: '2031-12-10'),
        visaOf('USA', expiry: '2028-03-05'),
        visaOf('GBR', expiry: '2030-01-02'),
      ], tab: 'Documents');
      expect(find.text('4 yr 11 mo left'), findsOneWidget);
      expect(find.text('1 yr 2 mo left'), findsOneWidget);
      expect(find.text('3 years left'), findsOneWidget);
      expect(
        find.bySemanticsLabel(RegExp('4 years and 11 months left')),
        findsOneWidget,
      );
    });

    testWidgets('come with passports first, then the longest', (tester) async {
      await open(tester, [
        permanentPermitOf('GBR'),
        visaOf('USA', expiry: '2027-02-14'),
        permitOf('DEU', expiry: '2026-11-30'),
        passportOf('BRA', expiry: '2028-01-01'),
        permitOf('CAN', expiry: '2030-01-01'),
        permanentPermitOf('JPN'),
        passportOf('IND', expiry: '2031-12-27'),
      ], tab: 'Documents');
      final tops = [
        for (final name in [
          'BRAZIL',
          'CANADA',
          'UNITED STATES',
          'UNITED KINGDOM',
          'JAPAN',
          // In front of the stack.
          'INDIA',
          // Expired, in a stack of its own.
          'GERMANY',
        ])
          tester.getTopLeft(find.text(name, skipOffstage: false)).dy,
      ];
      expect(tops, [...tops]..sort());
    });

    testWidgets('show what is left', (tester) async {
      await open(tester, [
        passportOf('IND', issued: '2026-01-01', expiry: '2028-01-01'),
        visaOf('USA', issued: '2026-01-01', expiry: '2027-04-01'),
        visaOf('GBR', issued: '2026-01-01', expiry: '2027-01-20'),
        // It does not run out.
        permanentPermitOf('JPN'),
      ], tab: 'Documents');
      // As a bar on every valid card, from the front one to those behind.
      final bars = tester.widgetList<LinearProgressIndicator>(
        find.byType(LinearProgressIndicator),
      );
      expect(bars, hasLength(4));
      final colors = AppTheme.standard().colorScheme;
      final front = bars.singleWhere(
        (bar) => ((bar.value ?? 0) - 0.5).abs() < 0.01,
      );
      expect(front.color, colors.primary);
      // Red for the one that ends soon, and full for the one that never does.
      expect(
        bars.where((bar) => bar.color == MapColors.almostExpired),
        hasLength(1),
      );
      expect(bars.where((bar) => bar.value == 1), hasLength(1));
      // Behind it, in words, and red when little is left.
      final left = tester.widget<Text>(find.textContaining('days left'));
      expect(left.style?.color, AppTheme.standard().colorScheme.error);
    });

    testWidgets('open what they do; new ones start as a visa', (tester) async {
      final visa = visaOf('USA');
      final app = await open(tester, [india, visa], tab: 'Documents');
      await tester.tap(find.text('UNITED STATES'));
      await tester.pumpAndSettle();
      expect(app.router.state.uri.path, '/documents/${visa.id.value}');
      app.router.pop();
      await tester.pumpAndSettle();
      await tester.tap(find.text('INDIA'));
      await tester.pumpAndSettle();
      expect(app.router.state.uri.path, '/documents/${india.id.value}');

      app.router.pop();
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Add document'));
      await tester.pumpAndSettle();
      expect(app.router.state.uri.path, '/documents/new');
    });
  });

  testWidgets('without documents, the words stay below the title', (
    tester,
  ) async {
    await open(tester, [], tab: 'Documents');
    final words = tester.getRect(find.textContaining('Add your passports'));
    // The first is the title, before the bar.
    final title = tester.getRect(find.text('Documents').first);
    final add = tester.getRect(find.byTooltip('Add document'));
    expect(words.left, greaterThanOrEqualTo(title.left));
    expect(words.right, lessThanOrEqualTo(add.right));
  });

  group('timeline', () {
    testWidgets('can be empty', (tester) async {
      // A visa counts for nothing without a passport.
      await open(tester, [visaOf('USA')], tab: 'Timeline');
      expect(find.textContaining('Nothing changes from here'), findsOneWidget);
    });

    testWidgets('counts what changes, and opens the day', (tester) async {
      final app = await open(tester, [
        india,
        visaOf('USA', expiry: '2027-02-14'),
      ], tab: 'Timeline');
      expect(find.text('Feb 15, 2027'), findsOneWidget);
      expect(find.text('In 44 days'), findsOneWidget);
      expect(find.text('Today, Jan 2, 2027'), findsOneWidget);
      expect(
        find.text('Your United States visa is no longer valid'),
        findsOneWidget,
      );
      expect(find.textContaining('countries get harder'), findsOneWidget);
      // The countries are on the page of the day.
      expect(find.text('Mexico'), findsNothing);

      await tester.tap(find.text('Feb 15, 2027'));
      await tester.pumpAndSettle();
      expect(app.router.state.uri.path, '/timeline/2027-02-15');
    });

    testWidgets('of an expired passport asks for a new one', (tester) async {
      await open(tester, [
        passportOf('IND', expiry: '2027-01-01'),
      ], tab: 'Timeline');
      expect(find.textContaining('You need a valid passport'), findsOneWidget);
    });

    testWidgets('says when another document makes up for it', (tester) async {
      await open(tester, [
        india,
        visaOf('USA', expiry: '2027-02-14'),
        visaOf('USA'),
      ], tab: 'Timeline');
      expect(find.textContaining('make up for it'), findsWidgets);
    });

    testWidgets('ends with the last passport', (tester) async {
      await open(tester, [
        passportOf('IND', expiry: '2031-12-10'),
        visaOf('USA', expiry: '2035-01-01'),
      ], tab: 'Timeline');
      expect(find.text('In 4 years and 11 months'), findsOneWidget);
      expect(
        find.text('Your India passport is no longer valid'),
        findsOneWidget,
      );
      expect(
        find.textContaining('You need a valid passport from this day'),
        findsOneWidget,
      );
      // It is not about any place, or about other documents.
      expect(find.textContaining('get harder'), findsNothing);
      expect(find.textContaining('make up for it'), findsNothing);
      expect(find.textContaining('Add a passport'), findsNothing);
      expect(find.textContaining('See map on'), findsNothing);
    });

    testWidgets('names a shorter stay', (tester) async {
      // With a British visa Indians may stay in some places for longer.
      await open(tester, [
        india,
        visaOf('GBR', expiry: '2027-02-14'),
      ], tab: 'Timeline');
      expect(find.textContaining('stay less long'), findsWidgets);
    });

    testWidgets('goes back to the very first day at once', (tester) async {
      await open(tester, [
        passportOf('IND', issued: '2010-03-01', expiry: '2035-01-01'),
        for (final (issuer, year) in [
          ...[('USA', 2012), ('GBR', 2014), ('CAN', 2016)],
          ...[('FRA', 2018), ('AUS', 2020), ('JPN', 2022)],
        ])
          visaOf(issuer, issued: '$year-05-01', expiry: '${year + 1}-04-30'),
      ], tab: 'Timeline');
      final first = find.text('Mar 1, 2010');
      expect(first.hitTestable(), findsNothing);

      await tester.tap(find.textContaining('earlier events'));
      await tester.pumpAndSettle();
      expect(first.hitTestable(), findsOneWidget);
      // The list begins below the scrubber.
      final top = tester.getTopLeft(find.byType(CustomScrollView)).dy;
      expect(tester.getTopLeft(first).dy - top, lessThan(40));
    });

    for (final reduceMotion in [false, true]) {
      testWidgets('has the past above today '
          '(reduced motion: $reduceMotion)', (tester) async {
        final app = await open(
          tester,
          [india, visaOf('USA', issued: '2024-05-01', expiry: '2026-04-30')],
          tab: 'Timeline',
          reduceMotion: reduceMotion,
        );
        final today = find.text('Today, Jan 2, 2027');
        final start = tester.getTopLeft(today).dy;
        expect(find.text('May 1, 2026').hitTestable(), findsNothing);

        await tester.tap(find.textContaining('earlier events'));
        await tester.pumpAndSettle();
        expect(tester.getTopLeft(today).dy, greaterThan(start));

        expect(find.text('2 years and 8 months ago'), findsOneWidget);
        expect(find.text('Your United States visa was issued'), findsOneWidget);
        await tester.tap(find.text('May 1, 2024'));
        await tester.pumpAndSettle();
        expect(app.router.state.uri.path, '/timeline/2024-05-01');
        expect(find.textContaining('countries got easier'), findsWidgets);
      });
    }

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

  group('more', () {
    testWidgets('leads to the timeline and the plan, and back', (tester) async {
      final semantics = tester.ensureSemantics();
      await open(tester, [india], tab: 'More');
      expect(find.text('What has changed, and what will'), findsOneWidget);
      expect(
        tester.getSemantics(find.text('Your next passport, visa or permit')),
        isSemantics(isButton: true, hasTapAction: true),
      );
      expect(find.byTooltip('Back to More'), findsNothing);

      await tester.openSection('Timeline');
      expect(find.byType(TimelineTab), findsOneWidget);
      expect(find.byType(MoreTab), findsNothing);
      await tester.tap(find.byTooltip('Back to More'));
      await tester.pumpAndSettle();
      expect(find.byType(MoreTab), findsOneWidget);

      await tester.openSection('Plan');
      expect(find.byType(PlanTab), findsOneWidget);
      expect(find.text('Plan'), findsOneWidget);
      // The tab that shows leads back to its start.
      await tester.tap(tabNamed('More'));
      await tester.pumpAndSettle();
      expect(find.byType(MoreTab), findsOneWidget);
      semantics.dispose();
    });

    for (final (name, direction, from) in [
      ('right', TextDirection.ltr, 1),
      ('left where text runs that way', TextDirection.rtl, -1),
    ]) {
      testWidgets('slides its pages in from the $name', (tester) async {
        final app = MapApp(right(data), documents: [india]);
        await app.pump(tester, textDirection: direction);
        await tester.openSection('More');
        final list = find.text('What has changed, and what will');
        final back = find.byTooltip('Back to More');
        final still = tester.getCenter(list).dx;
        await tester.tap(find.text('Plan'));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 100));
        // Both are in sight.
        final coming = tester.getCenter(back).dx;
        expect((tester.getCenter(list).dx - still) * from, lessThan(0));
        await tester.pumpAndSettle();
        expect((coming - tester.getCenter(back).dx) * from, greaterThan(0));
        expect(find.byType(MoreTab), findsNothing);
      });
    }

    testWidgets('does not slide with reduced motion', (tester) async {
      await open(tester, [india], tab: 'More', reduceMotion: true);
      await tester.tap(find.text('Plan'));
      await tester.pump();
      await tester.pump();
      expect(find.byType(PlanTab), findsOneWidget);
      expect(find.byType(MoreTab), findsNothing);
    });

    testWidgets('goes back with a swipe from the very edge, and the drawer '
        'still follows a finger', (tester) async {
      final app = MapApp(right(data), documents: [india]);
      await app.pump(tester);
      await tester.openSection('More');
      Future<void> drag(Offset from, Offset by) async {
        await tester.timedDragFrom(from, by, const Duration(milliseconds: 300));
        await tester.pumpAndSettle();
      }

      // Full, where the drawer is wider than what lies on it, and scrolled.
      await drag(const Offset(195, 844 / 2 + 8), const Offset(0, -300));
      await tester.tap(find.text('Plan'));
      await tester.pumpAndSettle();
      await drag(const Offset(195, 500), const Offset(0, -200));
      await drag(const Offset(1, 400), const Offset(300, 0));
      expect(find.byType(PlanTab), findsNothing);
      expect(find.byType(MoreTab), findsOneWidget);

      final list = find.text('What has changed, and what will');
      final top = tester.getTopLeft(list).dy;
      await drag(tester.getCenter(list), const Offset(0, 250));
      expect(tester.getTopLeft(list).dy, greaterThan(top + 100));
    });

    testWidgets("goes back with the system's way, too", (tester) async {
      final app = await open(tester, [india], tab: 'Plan');
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(find.byType(MoreTab), findsOneWidget);
      expect(app.router.state.uri.path, '/');
    });
  });

  group('plan', () {
    testWidgets('puts the visa that opens the most first', (tester) async {
      await open(tester, [india], tab: 'Plan');

      final schengen = tester.getTopLeft(find.text('Schengen area visa')).dy;
      expect(
        schengen,
        lessThan(tester.getTopLeft(find.text('United States visa')).dy),
      );
      expect(labelled('60 new places'), findsOneWidget);
      expect(find.text('You apply online'), findsWidgets);
      // The visa and the residence permit of the Schengen area.
      expect(
        find.textContaining('Also gets you into: Andorra'),
        findsNWidgets(2),
      );
      expect(find.text('Germany'), findsNothing);
    });

    testWidgets('cuts the places off after two lines', (tester) async {
      await open(tester, [india], tab: 'Plan');
      final texts = tester.widgetList<Text>(
        find.textContaining('Also gets you into'),
      );
      expect(texts, isNotEmpty);
      for (final text in texts) {
        expect((text.maxLines, text.overflow), (2, TextOverflow.ellipsis));
      }
    });

    testWidgets('opens the page of a visa', (tester) async {
      final app = await open(tester, [india], tab: 'Plan');
      await tester.tap(find.text('Schengen area visa'));
      await tester.pumpAndSettle();
      expect(app.router.state.uri.path, '/plan/schengen');

      app.router.pop();
      await tester.pumpAndSettle();
      await tester.tap(find.text('United States visa'));
      await tester.pumpAndSettle();
      expect(app.router.state.uri.path, '/plan/USA');
    });

    testWidgets('has residence permits among the visas', (tester) async {
      final app = await open(tester, [india], tab: 'Plan');
      final permit = find.text('Schengen area permit');
      expect(
        tester.getTopLeft(permit).dy,
        inExclusiveRange(
          tester.getTopLeft(find.text('Schengen area visa')).dy,
          tester.getTopLeft(find.text('United States visa')).dy,
        ),
      );
      await tester.tap(permit);
      await tester.pumpAndSettle();
      expect(app.router.state.uri.path, '/plan/schengen/permit');
    });

    testWidgets('says when no visa opens more', (tester) async {
      await open(tester, [
        india,
        for (final issuer in [
          ...['USA', 'FRA', 'GBR', 'CAN', 'AUS', 'JPN', 'NZL', 'IRL', 'CYP'],
          ...['KOR', 'SGP', 'RUS', 'ARE', 'ISR', 'SAU', 'QAT', 'KWT', 'OMN'],
          'BHR',
        ]) ...[
          visaOf(issuer),
          PermanentResidence(
            id: idOf('$issuer residence'),
            issuer: placeOf(issuer),
            since: dateOf('2020-01-01'),
          ),
        ],
      ], tab: 'Plan');
      expect(
        find.textContaining('No other visa or residence permit opens more'),
        findsOneWidget,
      );
      expect(find.textContaining('what they cost'), findsOneWidget);
    });

    testWidgets('needs a passport, with rules', (tester) async {
      await open(tester, [], tab: 'Plan');
      expect(find.textContaining('Add your passport to see'), findsOneWidget);
      expect(find.text('Add your passport'), findsOneWidget);
    });

    testWidgets('needs a passport that is still valid', (tester) async {
      final passport = passportOf('IND', expiry: '2027-01-01');
      final app = await open(tester, [passport], tab: 'Plan');
      expect(find.textContaining('You need a valid passport'), findsOneWidget);
      await tester.tap(find.text('Edit document'));
      await tester.pumpAndSettle();
      expect(app.router.state.uri.path, '/documents/edit/${passport.id.value}');
    });

    testWidgets('needs rules for the passport', (tester) async {
      await open(tester, [passportOf('CHN')], tab: 'Plan');
      expect(find.text('No visa rules for your passport yet'), findsOneWidget);
    });

    testWidgets('meets accessibility guidelines', (tester) async {
      final semantics = tester.ensureSemantics();
      await open(tester, [india], tab: 'Plan');
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      await expectLater(tester, meetsGuideline(textContrastGuideline));
      semantics.dispose();
    });
  });

  for (final (name, theme) in [
    ('standard', AppTheme.standard()),
    ('more contrast', AppTheme.highContrast()),
  ]) {
    for (final tab in ['Countries', 'Documents', 'More', 'Timeline']) {
      testWidgets('$tab meets accessibility guidelines, $name', (tester) async {
        final semantics = tester.ensureSemantics();
        final app = MapApp(
          right(data),
          documents: [
            india,
            visaOf('USA', expiry: '2027-02-14'),
            visaOf('DEU', issued: '2026-06-01', expiry: '2026-07-15'),
          ],
        );
        await app.pump(tester, size: size, theme: theme);
        await tester.openSection(tab);
        await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
        await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
        await expectLater(tester, meetsGuideline(textContrastGuideline));
        semantics.dispose();
      });
    }
  }

  testWidgets('is translated, countries included', (tester) async {
    await open(tester, [
      india,
      visaOf('USA', expiry: '2027-02-14'),
    ], locale: const Locale('es'));
    expect(tabNamed('Países'), findsOneWidget);
    expect(find.text('Alemania'), findsOneWidget);
    await tester.tap(tabNamed('Documentos'));
    await tester.pumpAndSettle();
    expect(find.text('ESTADOS UNIDOS'), findsOneWidget);
    expect(find.text('INDIA'), findsOneWidget);
    expect(find.bySemanticsLabel(RegExp('India, Pasaporte')), findsOne);
    expect(find.textContaining('2099'), findsOneWidget);
  });
}
