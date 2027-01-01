// The demo mode as the screens show it. That nothing of it is stored is
// tested with the repository.
import 'dart:async';

import 'package:app_core/app_core.dart';
import 'package:app_core/testing.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:visa_world_map/design_system/adaptive_switch.dart';
import 'package:visa_world_map/di/injection.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/travel_documents/domain/repositories/i_demo_travel_documents_repository.dart';
import 'package:visa_world_map/features/travel_documents/presentation/bloc/travel_documents_bloc.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_map_data.dart';
import 'package:visa_world_map/features/visa_map/presentation/pages/home_panel.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/demo_pill.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/map_banner.dart';
import 'package:visa_world_map/theme/app_theme.dart';

import '../../../../helpers/fixtures.dart';
import '../../../../helpers/map_app.dart';
import '../../../../helpers/visa_data.dart';

void main() {
  late VisaMapData data;
  final india = passportOf('IND');

  setUpAll(() async => data = await shippedData());

  // The form gives a new document its id.
  setUp(() => getIt.registerSingleton<IdGenerator>(SequentialIdGenerator()));
  tearDown(getIt.reset);

  TravelDocumentsState state(
    DocumentsMode mode, [
    List<TravelDocument> documents = const [],
  ]) => TravelDocumentsState.ready(documents.lock, mode: mode);

  /// The app, with the stored documents in [mode].
  MapApp appIn(DocumentsMode mode, {List<TravelDocument>? documents}) =>
      MapApp(right(data), documents: documents ?? [india])..answerDocuments(
        const Stream.empty(),
        initial: state(mode, documents ?? [india]),
      );

  Future<void> openMore(WidgetTester tester) async {
    await tester.tap(tabNamed('More'));
    await tester.pumpAndSettle();
  }

  testWidgets('a tap on the row or its switch starts the demo', (tester) async {
    final semantics = tester.ensureSemantics();
    final app = appIn(DocumentsMode.stored);
    await app.pump(tester);
    await openMore(tester);

    expect(find.byType(DemoPill), findsNothing);
    expect(find.text('Copy my documents'), findsNothing);
    expect(
      tester.getSemantics(find.text('Demo mode')),
      isSemantics(
        label: 'Demo mode\nTry other documents. Yours stay as they are.',
        hasToggledState: true,
        isToggled: false,
        hasTapAction: true,
      ),
    );

    await tester.ensureVisible(find.text('Demo mode'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Demo mode'));
    await tester.tap(find.byType(AdaptiveSwitch), warnIfMissed: false);
    verify(() => app.documents.add(const TravelDocumentsEvent.demoStarted()))
        .called(2);
    semantics.dispose();
  });

  testWidgets('in the demo the row ends it, and the documents can be copied', (
    tester,
  ) async {
    final app = appIn(DocumentsMode.demoCanCopy);
    await app.pump(tester);
    await openMore(tester);

    await tester.ensureVisible(find.text('Copy my documents'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Copy my documents'));
    verify(() => app.documents.add(const TravelDocumentsEvent.demoCopied()))
        .called(1);
    await tester.tap(find.text('Demo mode'));
    verify(() => app.documents.add(const TravelDocumentsEvent.demoEnded()))
        .called(1);
  });

  testWidgets('without anything to copy there is no row for it', (
    tester,
  ) async {
    await appIn(DocumentsMode.demo).pump(tester);
    await openMore(tester);
    expect(find.text('Copy my documents'), findsNothing);
  });

  testWidgets('the row to copy fades in with the demo, and out once used', (
    tester,
  ) async {
    final states = StreamController<TravelDocumentsState>();
    addTearDown(states.close);
    final app = MapApp(right(data))..answerDocuments(states.stream);
    await app.pump(tester);
    await openMore(tester);
    final copy = find.text('Copy my documents');
    double opacity() => tester
        .widget<FadeTransition>(
          find.ancestor(of: copy, matching: find.byType(FadeTransition)).first,
        )
        .opacity
        .value;
    Future<void> halfway() async {
      await tester.pump();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      expect(opacity(), inExclusiveRange(0, 1));
    }

    states.add(state(DocumentsMode.demoCanCopy));
    await halfway();
    await tester.pumpAndSettle();
    expect(opacity(), 1);

    states.add(state(DocumentsMode.demo));
    await halfway();
    await tester.pumpAndSettle();
    expect(copy, findsNothing);

    states.add(state(DocumentsMode.demoCanCopy));
    await tester.pumpAndSettle();
    states.add(state(DocumentsMode.stored));
    await halfway();
    await tester.pumpAndSettle();
    expect(copy, findsNothing);
  });

  testWidgets('the drawer makes room for the row to copy, and takes it back', (
    tester,
  ) async {
    final states = StreamController<TravelDocumentsState>();
    addTearDown(states.close);
    final app = MapApp(right(data))..answerDocuments(states.stream);
    // High, for the letters of tests are wide and take more lines.
    await app.pump(tester, size: const Size(390, 1300));
    await openMore(tester);
    double top() => tester.getTopLeft(find.byType(HomePanel)).dy;
    await tester.dragFrom(Offset(195, top() + 8), const Offset(0, -700));
    await tester.pumpAndSettle();
    final low = top();
    states.add(state(DocumentsMode.demoCanCopy));
    await tester.pumpAndSettle();
    expect(top(), lessThan(low - 30));
    states.add(state(DocumentsMode.demo));
    await tester.pumpAndSettle();
    expect(top(), closeTo(low, 1));
  });

  testWidgets('the pill on the map ends the demo', (tester) async {
    final app = appIn(DocumentsMode.demo);
    await app.pump(tester);
    expect(find.byType(MapBanner), findsNothing);
    expect(find.byTooltip('End demo'), findsOneWidget);
    await tester.tap(find.text('Demo'));
    verify(() => app.documents.add(const TravelDocumentsEvent.demoEnded()))
        .called(1);
  });

  testWidgets('the demo starts and ends on the page that shows', (
    tester,
  ) async {
    final states = StreamController<TravelDocumentsState>();
    addTearDown(states.close);
    final app = MapApp(right(data))..answerDocuments(states.stream);
    await app.pump(tester);
    expect(find.byType(DemoPill), findsNothing);

    states.add(state(DocumentsMode.demo));
    await tester.pumpAndSettle();
    expect(find.byType(DemoPill), findsOneWidget);

    states.add(state(DocumentsMode.stored));
    await tester.pumpAndSettle();
    expect(find.byType(DemoPill), findsNothing);
  });

  for (final (name, location) in [
    ('a new document', '/documents/new?kind=passport'),
    ('a copied document', '/documents/edit/${india.id.value}'),
  ]) {
    testWidgets('the form of $name starts again when the demo ends', (
      tester,
    ) async {
      final states = StreamController<TravelDocumentsState>();
      addTearDown(states.close);
      final saved = passportOf('IND', expiry: '2031-01-01');
      final app = MapApp(right(data), documents: [india])
        ..answerDocuments(
          states.stream,
          initial: state(DocumentsMode.demo, [india]),
        );
      await app.pump(tester, location: location);
      final form = find.text('Save');
      expect(form, findsOneWidget);
      final before = tester.element(form);

      states.add(state(DocumentsMode.stored, [saved]));
      await tester.pumpAndSettle();
      // A new one: what was typed or copied in the demo is gone.
      expect(before.mounted, isFalse);
    });
  }

  for (final (language, pill, scale) in [
    ('en', 'Demo', 1.0),
    ('en', 'Demo', 2.0),
    ('es', 'Demostración', 2.0),
  ]) {
    testWidgets('the pill and the banner fit above each other '
        '($language, $scale x text)', (tester) async {
      final app = appIn(DocumentsMode.demo);
      await app.pump(tester, locale: Locale(language), textScale: scale);
      app.router.go('/documents/${india.id.value}');
      await tester.pumpAndSettle();

      final shown = tester.getRect(find.byType(DemoPill));
      expect(find.text(pill), findsOneWidget);
      expect(find.byType(MapBanner), findsOneWidget);
      final below = tester.getRect(find.byType(MapBanner));
      expect(below.top, greaterThanOrEqualTo(shown.bottom));
      expect(below.right, lessThanOrEqualTo(tester.view.physicalSize.width));
      expect(tester.takeException(), isNull);
    });
  }

  for (final (name, theme) in [
    ('standard', AppTheme.standard()),
    ('more contrast', AppTheme.highContrast()),
  ]) {
    testWidgets('meets accessibility guidelines ($name)', (tester) async {
      final semantics = tester.ensureSemantics();
      await appIn(DocumentsMode.demoCanCopy).pump(tester, theme: theme);
      await openMore(tester);
      await tester.drag(find.text('Plan'), const Offset(0, -400));
      await tester.pumpAndSettle();
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      await expectLater(tester, meetsGuideline(textContrastGuideline));
      semantics.dispose();
    });
  }
}
