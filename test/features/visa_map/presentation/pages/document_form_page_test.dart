import 'package:app_core/app_core.dart';
import 'package:app_core/testing.dart';
import 'package:cupertino_native_better/cupertino_native_better.dart'
    show CNButton;
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:visa_world_map/di/injection.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/travel_documents/domain/failures/travel_documents_failure.dart';
import 'package:visa_world_map/features/travel_documents/presentation/bloc/travel_documents_bloc.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_map_data.dart';
import 'package:visa_world_map/features/visa_map/domain/failures/visa_map_failure.dart';
import 'package:visa_world_map/features/visa_map/presentation/bloc/visa_map_bloc.dart';
import 'package:visa_world_map/features/visa_map/presentation/pages/document_form_page.dart';
import 'package:visa_world_map/theme/app_theme.dart';

import '../../../../helpers/fixtures.dart';
import '../../../../helpers/map_app.dart';
import '../../../../helpers/visa_data.dart';

void main() {
  late VisaMapData data;
  setUpAll(() async {
    data = await shippedData();
    registerFallbackValue(const TravelDocumentsEvent.started());
  });

  setUp(() => getIt.registerSingleton<IdGenerator>(SequentialIdGenerator()));
  tearDown(getIt.reset);

  final india = passportOf('IND');

  Future<MapApp> open(
    WidgetTester tester,
    String location, {
    List<TravelDocument> documents = const [],
    ThemeData? theme,
  }) async {
    final app = MapApp(right(data), documents: documents);
    await app.pump(tester, location: location, theme: theme);
    await tester.pumpAndSettle();
    return app;
  }

  TravelDocument savedBy(MapApp app) {
    final event = verify(() => app.documents.add(captureAny())).captured.single;
    return switch (event) {
      TravelDocumentsSaved(:final document) => document,
      _ => fail('$event'),
    };
  }

  /// Scrolls to [text] and taps it.
  Future<void> tap(WidgetTester tester, String text) async {
    await tester.ensureVisible(find.text(text));
    await tester.pumpAndSettle();
    await tester.tap(find.text(text));
    await tester.pumpAndSettle();
  }

  Future<void> pick(WidgetTester tester, String query, String name) async {
    await tap(tester, 'Choose a country');
    await tester.enterText(find.byType(TextField), query);
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(InkWell, name));
    await tester.pumpAndSettle();
  }

  Future<void> pickIssued(
    WidgetTester tester, {
    String from = 'Add issue date',
  }) async {
    await tap(tester, from);
    // The day in the calendar, not a figure of the count behind it.
    await tester.tap(
      find.descendant(of: find.byType(Dialog), matching: find.text('1')),
    );
    await tap(tester, 'OK');
  }

  /// From 1 to 28 January 2027.
  Future<void> pickDates(WidgetTester tester) async {
    await pickIssued(tester);
    await tap(tester, 'Add expiry date');
    await tester.tap(find.text('28'));
    await tap(tester, 'OK');
  }

  testWidgets('adds a passport', (tester) async {
    final app = await open(tester, '/documents/new?kind=passport');
    await pick(tester, 'indi', 'India');
    expect(find.text('No visa rules yet'), findsNothing);
    await pickDates(tester);
    await tap(tester, 'Save');
    final saved = savedBy(app);
    expect(saved, isA<Passport>());
    expect(saved.issuer, placeOf('IND'));
    expect(saved.issued, dateOf('2027-01-01'));
    expect(saved.expiry, Some(dateOf('2027-01-28')));
    expect(app.router.state.uri.path, '/');
  });

  testWidgets('says what is missing, once you try to save', (tester) async {
    final app = await open(tester, '/documents/new');
    final missing = find.text('This field is required');
    expect(missing, findsNothing);

    await tap(tester, 'Save');
    expect(missing, findsNWidgets(3));
    verifyNever(() => app.documents.add(any()));

    await pick(tester, 'usa', 'United States');
    expect(missing, findsNWidgets(2));
    await tap(tester, 'Save');
    verifyNever(() => app.documents.add(any()));
    await pickDates(tester);
    expect(missing, findsNothing);
    await tap(tester, 'Save');
    expect(savedBy(app), isA<Visa>());
  });

  testWidgets('says which passports have no rules', (tester) async {
    await open(tester, '/documents/new?kind=passport');
    await pick(tester, 'braz', 'Brazil');
    expect(find.text('No visa rules yet'), findsOneWidget);
  });

  testWidgets('adds a visa with an expiry date and one entry', (tester) async {
    final app = await open(tester, '/documents/new');
    await pick(tester, 'usa', 'United States');
    await tester.tap(find.text('Single'));
    await pickDates(tester);
    expect(find.text('Jan 28, 2027'), findsOneWidget);

    await tap(tester, 'Save');
    final saved = savedBy(app);
    expect(
      saved,
      TravelDocument.visa(
        id: saved.id,
        issuer: placeOf('USA'),
        validity: validityOf(issued: '2027-01-01', expiry: '2027-01-28'),
        entries: VisaEntries.single,
      ),
    );
  });

  const hint =
      'For changing planes or passing through. It opens no country on the map.';

  testWidgets('adds a transit visa, and says what it is for', (tester) async {
    final app = await open(tester, '/documents/new');
    await pick(tester, 'usa', 'United States');
    expect(find.text(hint), findsNothing);
    await tap(tester, 'Transit');
    expect(find.text(hint), findsOneWidget);
    await pickDates(tester);
    await tap(tester, 'Save');

    final saved = savedBy(app);
    expect(
      saved,
      TravelDocument.transitVisa(
        id: saved.id,
        issuer: placeOf('USA'),
        validity: validityOf(issued: '2027-01-01', expiry: '2027-01-28'),
      ),
    );
  });

  for (final (choice, matcher) in <(String?, Matcher)>[
    (null, isA<TransitVisa>()),
    ('Single', isA<Visa>()),
    ('Multiple', isA<Visa>()),
  ]) {
    testWidgets('opens a transit visa as one, saved as ${choice ?? 'it is'}', (
      tester,
    ) async {
      final visa = transitVisaOf('CHN', expiry: '2027-03-14');
      final app = await open(
        tester,
        '/documents/edit/${visa.id.value}',
        documents: [visa],
      );
      expect(find.text(hint), findsOneWidget);
      if (choice != null) await tap(tester, choice);
      await tap(tester, 'Save');

      final saved = savedBy(app);
      expect(saved, matcher);
      expect(saved.id, visa.id);
    });
  }

  for (final locale in const [Locale('en'), Locale('es')]) {
    for (final platform in [TargetPlatform.android, TargetPlatform.iOS]) {
      testWidgets(
        'the three choices fit a phone at 2x text, $locale, ${platform.name}',
        (tester) async {
          final visa = transitVisaOf('CHN');
          final app = MapApp(right(data), documents: [visa]);
          await app.pump(
            tester,
            location: '/documents/edit/${visa.id.value}',
            locale: locale,
            textScale: 2,
            theme: AppTheme.standard().copyWith(platform: platform),
          );
          // Native controls start timers.
          await tester.pump(const Duration(seconds: 1));
          await tester.pumpAndSettle();
          expect(
            find.textContaining(
              locale.languageCode == 'en' ? 'changing planes' : 'escala',
            ),
            findsOneWidget,
          );
          expect(tester.takeException(), isNull);
        },
      );
    }
  }

  testWidgets('adds permanent residence', (tester) async {
    final app = await open(tester, '/documents/new');
    await tap(tester, 'Permit');
    expect(find.text('Entries'), findsNothing);
    expect(find.text('Expiry date'), findsOneWidget);
    await tester.tap(find.text('Permanent'));
    await tester.pumpAndSettle();
    // It does not end.
    expect(find.text('Expiry date'), findsNothing);
    await pick(tester, 'canad', 'Canada');
    await pickIssued(tester);
    await tap(tester, 'Save');
    expect(
      savedBy(app),
      isA<PermanentResidence>().having(
        (permit) => permit.issued,
        'issued',
        dateOf('2027-01-01'),
      ),
    );
  });

  testWidgets('adds a permit that ends', (tester) async {
    final app = await open(tester, '/documents/new?kind=permit');
    await pick(tester, 'canad', 'Canada');
    await pickDates(tester);
    await tap(tester, 'Save');
    expect(savedBy(app), isA<ResidencePermit>());
  });

  testWidgets('closing a picker changes nothing', (tester) async {
    await open(tester, '/documents/new');
    await tap(tester, 'Choose a country');
    await tester.enterText(find.byType(TextField), 'atlantis');
    await tester.pumpAndSettle();
    expect(find.textContaining('No country matches'), findsOneWidget);
    await tester.tap(find.byTooltip('Close').last);
    await tester.pumpAndSettle();
    expect(find.text('Choose a country'), findsOneWidget);

    await tap(tester, 'Add expiry date');
    await tap(tester, 'Cancel');
    expect(find.text('Add expiry date'), findsOneWidget);
  });

  testWidgets('the cross closes the list of countries only', (tester) async {
    final app = await open(tester, '/documents/new');
    await tap(tester, 'Choose a country');
    await tester.tap(find.byTooltip('Close').last);
    await tester.pumpAndSettle();
    expect(find.text('Choose a country'), findsOneWidget);
    expect(find.byType(TextField), findsNothing);
    expect(app.router.state.uri.path, '/documents/new');
  });

  testWidgets('takes the day of issue, and no expiry before it', (
    tester,
  ) async {
    final app = await open(tester, '/documents/new?kind=passport');
    await pick(tester, 'indi', 'India');
    await tap(tester, 'Add issue date');
    // Nothing is issued in the future.
    await tester.tap(find.text('15'));
    await tap(tester, 'OK');
    expect(find.text('Jan 2, 2027'), findsOneWidget);

    await tap(tester, 'Add expiry date');
    await tester.tap(find.text('20'));
    await tap(tester, 'OK');
    await tap(tester, 'Save');
    expect(
      savedBy(app),
      isA<Passport>().having(
        (passport) => passport.validity,
        'validity',
        validityOf(issued: '2027-01-02', expiry: '2027-01-20'),
      ),
    );
  });

  testWidgets('an expired document was issued before it expired', (
    tester,
  ) async {
    final visa = visaOf('USA', issued: '2020-05-01', expiry: '2020-05-20');
    final app = await open(
      tester,
      '/documents/edit/${visa.id.value}',
      documents: [visa],
    );
    await tap(tester, 'May 1, 2020');
    // The 25th is after it expired, so it cannot be chosen.
    await tester.tap(find.text('25'));
    await tester.tap(find.text('10'));
    await tap(tester, 'OK');
    await tap(tester, 'Save');
    expect(
      savedBy(app),
      visaOf('USA', issued: '2020-05-10', expiry: '2020-05-20'),
    );
  });

  testWidgets('forgets an expiry that a permanent permit left behind', (
    tester,
  ) async {
    final permit = permitOf('USA', expiry: '2020-05-20');
    await open(
      tester,
      '/documents/edit/${permit.id.value}',
      documents: [permit],
    );
    await tap(tester, 'Permanent');
    await tap(tester, 'Jan 1, 2000');
    await tester.tap(find.byIcon(Icons.edit_outlined));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), '01/01/2027');
    await tap(tester, 'OK');
    await tap(tester, 'Temporary');
    expect(find.text('Add expiry date'), findsOneWidget);
  });

  testWidgets('fades from the entries of a visa to the term of a permit', (
    tester,
  ) async {
    await open(tester, '/documents/new');
    expect(find.text('Entries'), findsOneWidget);
    await tester.tap(find.text('Permit'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    // Halfway, both are there: nothing is ever empty.
    expect(find.text('Entries'), findsOneWidget);
    expect(find.text('Residence'), findsOneWidget);
    await tester.pumpAndSettle();
    expect(find.text('Entries'), findsNothing);
    expect(find.text('Residence'), findsOneWidget);
  });

  testWidgets("takes the day from Apple's wheels", (tester) async {
    final visa = visaOf('USA', issued: '2026-02-14', expiry: '2027-02-14');
    final app = await open(
      tester,
      '/documents/edit/${visa.id.value}',
      documents: [visa],
    );
    await tap(tester, 'Feb 14, 2027');
    await tester.timedDrag(
      find.text('2027'),
      const Offset(0, -50),
      const Duration(seconds: 1),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();
    expect(find.text('Feb 14, 2028'), findsOneWidget);
    // Only the cross is native: more would lag in a drawer that slides.
    expect(
      find.descendant(
        of: find.byType(DocumentFormPage),
        matching: find.byType(CNButton),
      ),
      findsOneWidget,
    );
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(
      savedBy(app),
      visaOf('USA', issued: '2026-02-14', expiry: '2028-02-14'),
    );
  }, variant: TargetPlatformVariant.only(TargetPlatform.iOS));

  testWidgets('changes a document and keeps its identity', (tester) async {
    final visa = visaOf('USA', issued: '2027-01-02', expiry: '2027-02-14');
    final app = await open(
      tester,
      '/documents/edit/${visa.id.value}',
      documents: [india, visa],
    );
    expect(find.text('Edit document'), findsWidgets);
    expect(find.text('United States'), findsOneWidget);
    await pickIssued(tester, from: 'Jan 2, 2027');
    await tap(tester, 'Save');
    expect(
      savedBy(app),
      visaOf('USA', issued: '2027-01-01', expiry: '2027-02-14'),
    );
  });

  testWidgets('shows a permit and a passport as they are', (tester) async {
    final permit = permanentPermitOf('DEU', issued: '2020-01-01');
    final india = passportOf('IND', issued: '2025-12-27', expiry: '2035-12-27');
    final app = await open(
      tester,
      '/documents/edit/${permit.id.value}',
      documents: [india, permit],
    );
    await tap(tester, 'Save');
    expect(savedBy(app), permit);

    app.router.go('/documents/edit/${india.id.value}');
    await tester.pumpAndSettle();
    await tap(tester, 'Save');
    expect(savedBy(app), india);
  });

  testWidgets('deletes only after a yes', (tester) async {
    final app = await open(
      tester,
      '/documents/edit/${india.id.value}',
      documents: [india],
    );
    Future<void> answer(String button) async {
      await tap(tester, 'Delete');
      expect(find.text('Delete this document?'), findsOneWidget);
      await tester.tap(find.widgetWithText(TextButton, button).last);
      await tester.pumpAndSettle();
    }

    await answer('Cancel');
    verifyNever(() => app.documents.add(any()));

    await tap(tester, 'Delete');
    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();
    verifyNever(() => app.documents.add(any()));

    await answer('Delete');
    verify(() => app.documents.add(TravelDocumentsEvent.deleted(india.id)))
        .called(1);
    expect(app.router.state.uri.path, '/');
  });

  testWidgets('waits for the documents when it is opened first', (
    tester,
  ) async {
    final app = MapApp(right(data))
      ..answerDocuments(
        Stream.value(TravelDocumentsState.ready([india].lock)),
        initial: const TravelDocumentsState.initial(),
      );
    await app.pump(tester, location: '/documents/edit/${india.id.value}');
    await tester.pumpAndSettle();
    expect(find.text('India'), findsOneWidget);
  });

  testWidgets('says so when there is no such document', (tester) async {
    await MapApp(
      right(data),
      documents: [india],
    ).pump(tester, location: '/documents/edit/${visaOf('USA').id.value}');
    expect(find.text("This document isn't on this device."), findsOneWidget);
    expect(find.text('Save'), findsNothing);
  });

  testWidgets('a new document needs no old ones', (tester) async {
    final app = MapApp(right(data))
      ..answerDocuments(
        const Stream.empty(),
        initial: const TravelDocumentsState.unavailable(
          TravelDocumentsFailure.corruptedData(),
        ),
      );
    await app.pump(tester, location: '/documents/new');
    expect(find.text('Issued by'), findsOneWidget);
  });

  testWidgets('waits for the rules when it is opened first', (tester) async {
    final app = MapApp(left(const VisaMapFailure.unreadableAsset('x')));
    await app.pump(tester, location: '/documents/new');
    expect(find.text('Issued by'), findsNothing);
    app.repository.result = right(data);
    app.map.add(const VisaMapEvent.started());
    await tester.pumpAndSettle();
    expect(find.text('Issued by'), findsOneWidget);
  });

  for (final (name, theme) in [
    ('standard', AppTheme.standard()),
    ('more contrast', AppTheme.highContrast()),
  ]) {
    testWidgets('meets accessibility guidelines ($name)', (tester) async {
      final semantics = tester.ensureSemantics();
      final visa = visaOf('USA', expiry: '2027-02-14');
      await open(
        tester,
        '/documents/edit/${visa.id.value}',
        documents: [visa],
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
