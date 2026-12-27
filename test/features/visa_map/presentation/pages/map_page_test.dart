import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/glass.dart';
import 'package:visa_world_map/features/travel_documents/domain/failures/travel_documents_failure.dart';
import 'package:visa_world_map/features/travel_documents/presentation/bloc/travel_documents_bloc.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_map_data.dart';
import 'package:visa_world_map/features/visa_map/domain/failures/visa_map_failure.dart';
import 'package:visa_world_map/features/visa_map/presentation/bloc/visa_map_bloc.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/world_map.dart';
import 'package:visa_world_map/theme/app_theme.dart';
import 'package:visa_world_map/theme/map_colors.dart';

import '../../../../helpers/fake_globe.dart';
import '../../../../helpers/fixtures.dart';
import '../../../../helpers/map_app.dart';
import '../../../../helpers/visa_data.dart';

void main() {
  late VisaMapData data;
  setUpAll(() async => data = await shippedData());

  final india = passportOf('IND');
  const wide = Size(1280, 800);

  /// How the globe gets [color].
  String fill(Color color) {
    int channel(double value) => (value * 255).round();
    return 'rgba(${channel(color.r)}, ${channel(color.g)}, '
        '${channel(color.b)}, ${MapColors.litOpacity})';
  }

  testWidgets('says when the rules cannot be read, and tries again', (
    tester,
  ) async {
    final app = MapApp(left(const VisaMapFailure.unreadableAsset('x')));
    await app.pump(tester);
    expect(find.byType(WorldMap), findsNothing);

    app.repository.result = right(data);
    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();
    expect(find.byType(WorldMap), findsOneWidget);
  });

  for (final (size, hasSheet) in [
    (const Size(390, 844), true),
    (const Size(700, 1000), true),
    (const Size(844, 390), false),
    (wide, false),
    (const Size(1920, 1080), false),
  ]) {
    testWidgets('$size has a ${hasSheet ? 'sheet' : 'side panel'}', (
      tester,
    ) async {
      await MapApp(right(data)).pump(tester, size: size);
      expect(find.byType(GlassSheet), hasSheet ? findsOneWidget : findsNothing);
      expect(find.text('See where your passport takes you'), findsOneWidget);
    });
  }

  testWidgets('searching pulls the sheet up', (tester) async {
    await MapApp(right(data)).pump(tester);
    await tester.tap(find.byIcon(Icons.search));
    await tester.pumpAndSettle();
    expect(tester.getTopLeft(find.byType(TextField)).dy, lessThan(844 / 3));
    expect(tester.testTextInput.isVisible, isTrue);
  });

  testWidgets('the tabs stay on the screen when the sheet is full', (
    tester,
  ) async {
    await MapApp(right(data)).pump(tester);
    final bar = find.byWidgetPredicate((widget) => widget is GlassTabs);
    await tester.dragFrom(
      const Offset(195, 844 / 2 + 8),
      const Offset(0, -300),
    );
    await tester.pumpAndSettle();
    expect(tester.getBottomLeft(bar).dy, closeTo(844, 1));
  });

  testWidgets('colours follow the documents and the filter', (tester) async {
    final app = MapApp(right(data), documents: [india]);
    await app.pump(tester, size: wide);
    final globe = FakeGlobe.current;
    expect(globe.fillOf('IND'), fill(MapColors.home));
    expect(globe.fillOf('MEX'), fill(MapColors.greenToRed.embassy!));

    app.map.add(VisaMapEvent.documentsChanged([india, visaOf('USA')]));
    await tester.pumpAndSettle();
    expect(globe.fillOf('MEX'), fill(MapColors.greenToRed.noVisa));
    expect(globe.fillOf('USA'), fill(MapColors.greenToRed.covered));

    await tester.tap(
      find.textContaining('On arrival', findRichText: true).first,
    );
    await tester.pumpAndSettle();
    expect(globe.fillOf('MEX'), isNull);
    expect(globe.fillOf('LKA'), fill(MapColors.greenToRed.onArrival));
  });

  testWidgets('a tap on a country opens it, a tap on the sea closes it', (
    tester,
  ) async {
    final app = MapApp(right(data), documents: [india]);
    await app.pump(tester, size: wide);
    FakeGlobe.current.tap(22, 78);
    await tester.pumpAndSettle();
    expect(app.router.state.uri.path, '/country/IND');
    expect(FakeGlobe.current.last('select')['code'], 'IND');

    FakeGlobe.current.tap(14, 88);
    await tester.pumpAndSettle();
    expect(app.router.state.uri.path, '/');
    expect(FakeGlobe.current.last('select')['code'], isNull);
  });

  testWidgets('the globe starts with your country and turns to what you open', (
    tester,
  ) async {
    final app = MapApp(right(data), documents: [india]);
    await app.pump(tester, size: wide);
    final globe = FakeGlobe.current;
    expect(globe.last('turn'), containsPair('span', null));
    expect(globe.last('turn')['lng'], closeTo(80, 5));
    expect(globe.last('turn')['animate'], isFalse);

    app.router.go('/country/JPN');
    await tester.pumpAndSettle();
    expect(globe.last('turn')['lng'], closeTo(138, 5));
    expect(globe.last('turn')['span'], greaterThan(8));
    expect(globe.last('turn')['animate'], isTrue);
    // It must come to the middle of what the panel leaves free.
    expect(globe.last('turn')['padding'], {
      'left': 432,
      'right': 0,
      'top': 0,
      'bottom': 0,
    });

    // Closing it leaves the globe where it is.
    final turns = globe.count('turn');
    app.router.go('/');
    await tester.pumpAndSettle();
    expect(globe.count('turn'), turns);
  });

  testWidgets('with reduced motion the globe jumps', (tester) async {
    final app = MapApp(right(data), documents: [india]);
    await app.pump(tester, size: wide, reduceMotion: true);
    app.router.go('/country/JPN');
    await tester.pumpAndSettle();
    expect(FakeGlobe.current.last('turn')['animate'], isFalse);
  });

  testWidgets('a country that is opened again comes back into view', (
    tester,
  ) async {
    final app = MapApp(right(data), documents: [india]);
    await app.pump(tester, size: wide);
    app.router.go('/country/JPN');
    await tester.pumpAndSettle();
    app.router.go('/');
    await tester.pumpAndSettle();
    final turns = FakeGlobe.current.count('turn');
    app.router.go('/country/JPN');
    await tester.pumpAndSettle();
    expect(FakeGlobe.current.count('turn'), turns + 1);
  });

  testWidgets('turning the phone keeps the globe', (tester) async {
    await MapApp(right(data)).pump(tester);
    expect(find.byType(GlassSheet), findsOneWidget);
    final shapes = FakeGlobe.current.count('shapes');
    tester.view.physicalSize = const Size(844, 390);
    await tester.pumpAndSettle();
    expect(find.byType(GlassSheet), findsNothing);
    expect(FakeGlobe.current.count('shapes'), shapes);
  });

  testWidgets('a tap next to the globe closes what is open', (tester) async {
    final app = MapApp(right(data), documents: [india]);
    await app.pump(tester, size: wide, location: '/country/JPN');
    FakeGlobe.current.say({'type': 'space'});
    await tester.pumpAndSettle();
    expect(app.router.state.uri.path, '/');
  });

  testWidgets('says when there can be no globe', (tester) async {
    await MapApp(right(data)).pump(tester);
    final message = find.textContaining("The globe can't be shown");
    // An error behind a globe that is in sight is nobody's concern.
    FakeGlobe.current.say({'type': 'failed'});
    await tester.pumpAndSettle();
    expect(message, findsNothing);

    // The page starts again, but this time it cannot draw.
    FakeGlobe.current
      ..canDraw = false
      ..say({'type': 'ready'});
    await tester.pumpAndSettle();
    expect(FakeGlobe.current.count('shapes'), 2);
    FakeGlobe.current.say({'type': 'failed'});
    await tester.pumpAndSettle();
    expect(message, findsOneWidget);
  });

  testWidgets('a small sheet leaves more room for the globe', (tester) async {
    await MapApp(right(data)).pump(tester);
    expect(FakeGlobe.current.count('pad'), 0);
    await tester.dragFrom(const Offset(195, 844 / 2 + 8), const Offset(0, 400));
    await tester.pumpAndSettle();
    expect(FakeGlobe.current.last('pad')['padding'], {
      'left': 0,
      'right': 0,
      'top': 0,
      'bottom': GlassSheet.peekHeight,
    });
  });

  testWidgets('wide windows have zoom buttons', (tester) async {
    await MapApp(right(data)).pump(tester, size: wide);
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();
    expect(FakeGlobe.current.last('zoom')['times'], 2);
    await tester.tap(find.byIcon(Icons.remove));
    await tester.pumpAndSettle();
    expect(FakeGlobe.current.last('zoom')['times'], 0.5);
  });

  testWidgets('phones have no zoom buttons', (tester) async {
    await MapApp(right(data)).pump(tester);
    expect(find.byIcon(Icons.remove), findsNothing);
  });

  testWidgets('messages that nobody knows change nothing', (tester) async {
    final app = MapApp(right(data));
    await app.pump(tester);
    FakeGlobe.current.say({'type': 'dance'});
    FakeGlobe.current.say('nonsense');
    await tester.pumpAndSettle();
    expect(app.router.state.uri.path, '/');
  });

  testWidgets('the globe knows the names and small places', (tester) async {
    await MapApp(right(data)).pump(tester, locale: const Locale('es'));
    final shapes = jsonEncode(FakeGlobe.current.last('shapes'));
    expect(shapes, contains('"name":"España"'));
    expect(shapes, contains('"code":"MDV"'));
  });

  testWidgets('says so when documents cannot be stored', (tester) async {
    final app = MapApp(right(data))
      ..answerDocuments(
        Stream.fromIterable(const [
          TravelDocumentsState.ready(
            [],
            failure: Some(TravelDocumentsFailure.storage()),
          ),
          TravelDocumentsState.ready(
            [],
            failure: Some(TravelDocumentsFailure.corruptedData()),
          ),
        ]),
      );
    await app.pump(tester);
    await tester.pumpAndSettle();
    expect(
      find.textContaining("Your saved documents couldn't be read"),
      findsOneWidget,
    );
  });

  testWidgets('another day after coming back moves the map along', (
    tester,
  ) async {
    final app = MapApp(right(data), documents: [india]);
    await app.pump(tester);
    app.clock.advance(const Duration(days: 1));
    const [
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
      AppLifecycleState.paused,
      AppLifecycleState.hidden,
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ].forEach(tester.binding.handleAppLifecycleStateChanged);
    await tester.pumpAndSettle();
    final state = app.map.state;
    expect(state, isA<VisaMapReady>());
    expect((state as VisaMapReady).view.today, dateOf('2027-01-03'));
  });

  for (final (name, theme) in [
    ('standard', AppTheme.standard()),
    ('more contrast', AppTheme.highContrast()),
  ]) {
    for (final (window, size) in [
      ('phone', const Size(390, 844)),
      ('desktop', wide),
    ]) {
      for (final location in ['/', '/country/MEX']) {
        testWidgets('meets accessibility guidelines ($name, $window, '
            '$location)', (tester) async {
          final semantics = tester.ensureSemantics();
          await MapApp(
            right(data),
            documents: [
              india,
              visaOf('USA', expiry: '2027-02-14'),
            ],
          ).pump(tester, size: size, theme: theme, location: location);
          await tester.pumpAndSettle();
          await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
          await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
          await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
          await expectLater(tester, meetsGuideline(textContrastGuideline));
          semantics.dispose();
        });
      }
    }
  }
}
