import 'package:app_core/app_core.dart';
import 'package:app_core/testing.dart';
import 'package:app_url/app_url.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:visa_world_map/di/injection.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_map_data.dart';

import '../../../../helpers/fixtures.dart';
import '../../../../helpers/map_app.dart';
import '../../../../helpers/visa_data.dart';

void main() {
  late VisaMapData data;
  setUpAll(() async {
    data = await shippedData();
    registerFallbackValue(httpUrlOf('https://example.com'));
  });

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
      'From Jul 1, 2027: Embassy',
    ]) {
      expect(find.text(text), findsOneWidget, reason: text);
    }
  });

  testWidgets('shows what would make it easier', (tester) async {
    await open(tester, 'MEX', [india]);
    expect(find.text('Easier with'), findsOneWidget);
    expect(find.textContaining('With a visa or '), findsWidgets);
    expect(find.text('Other ways in'), findsNothing);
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
  });

  testWidgets('also shows the condition and validity of a perk in use', (
    tester,
  ) async {
    await open(tester, 'PER', [india, visaOf('USA')]);
    expect(find.textContaining('6 months after you arrive'), findsWidgets);
    expect(find.text('No visa needed'), findsWidgets);
  });

  for (final (code, text) in [
    ('IND', 'Your country'),
    ('USA', 'Covered'),
    ('UMI', 'No data'),
  ]) {
    testWidgets('$code: $text', (tester) async {
      await open(tester, code, [india, visaOf('USA')]);
      expect(find.text(text), findsOneWidget);
    });
  }

  testWidgets('asks for a passport first', (tester) async {
    final app = await open(tester, 'MEX', []);
    expect(find.text('Add a passport to see'), findsOneWidget);
    await tester.tap(find.text('Add your passport'));
    await tester.pumpAndSettle();
    expect(app.router.state.uri.path, '/documents/new');
  });

  for (final code in ['QQQ', 'nonsense']) {
    testWidgets('an unknown address says so and leads back ($code)', (
      tester,
    ) async {
      final app = await open(tester, code, [india]);
      expect(find.text('This country is not on the map.'), findsOneWidget);
      await tester.tap(find.byTooltip('All countries'));
      await tester.pumpAndSettle();
      expect(app.router.state.uri.path, '/');
    });
  }

  testWidgets('links to the source', (tester) async {
    final app = await open(tester, 'MEX', [india]);
    final link = find.textContaining('CC BY-SA');
    when(() => app.links.openWebLink(any()))
        .thenAnswer((_) async => right(unit));
    await tester.tap(link);
    await tester.pumpAndSettle();
    final url = verify(() => app.links.openWebLink(captureAny()))
        .captured
        .single;
    expect('$url', contains('wikipedia.org'));
    expect(find.byType(SnackBar), findsNothing);

    when(() => app.links.openWebLink(any()))
        .thenAnswer((_) async => left(const LaunchFailure.cannotOpen()));
    await tester.tap(link);
    await tester.pumpAndSettle();
    expect(find.text("The link couldn't be opened."), findsOneWidget);
  });
}
