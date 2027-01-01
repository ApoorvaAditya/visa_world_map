import 'package:app_core/app_core.dart';
import 'package:app_core/testing.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/drawer_scaffold.dart';
import 'package:visa_world_map/di/injection.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_map_data.dart';
import 'package:visa_world_map/features/visa_map/presentation/pages/trip_page.dart';

import '../../../../helpers/fixtures.dart';
import '../../../../helpers/map_app.dart';
import '../../../../helpers/visa_data.dart';

void main() {
  late VisaMapData data;
  setUpAll(() async => data = await shippedData());

  setUp(() => getIt.registerSingleton<IdGenerator>(SequentialIdGenerator()));
  tearDown(getIt.reset);

  final india = passportOf('IND');

  Future<void> open(
    WidgetTester tester,
    String code,
    List<TravelDocument> documents, {
    Locale locale = const Locale('en'),
    double textScale = 1,
    Size size = const Size(1000, 2400),
  }) async {
    await MapApp(right(data), documents: documents).pump(
      tester,
      size: size,
      location: '/country/$code/trip',
      locale: locale,
      textScale: textScale,
    );
    await tester.pumpAndSettle();
  }

  /// Picks [day] of the month that the calendar of row number [row] opens on.
  Future<void> pick(WidgetTester tester, int row, String day) async {
    final days = find.byIcon(Icons.calendar_today_outlined);
    if (days.evaluate().length <= row) {
      // Large text puts it farther down than the list is built.
      await tester.drag(days.last, const Offset(0, -200));
      await tester.pumpAndSettle();
    }
    final target = row == 0 ? days.first : days.last;
    await tester.ensureVisible(target);
    await tester.pumpAndSettle();
    await tester.tap(target);
    await tester.pumpAndSettle();
    await tester.tap(
      find.descendant(of: find.byType(Dialog), matching: find.text(day)),
    );
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
  }

  // Today is 2 January 2027.
  Future<void> pickDays(
    WidgetTester tester, {
    String arrive = '4',
    String leave = '20',
  }) async {
    await pick(tester, 0, arrive);
    await pick(tester, 1, leave);
  }

  void expectTexts(List<String> texts) {
    for (final text in texts) {
      expect(find.text(text), findsOneWidget, reason: text);
    }
  }

  testWidgets('opens from the page of a country', (tester) async {
    await MapApp(
      right(data),
      documents: [india],
    ).pump(tester, size: const Size(1000, 2400), location: '/country/THA');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Check a trip'));
    await tester.pumpAndSettle();
    expect(find.byType(TripPage), findsOneWidget);
  });

  testWidgets('opens from More, and asks where to', (tester) async {
    await MapApp(right(data), documents: [india]).pump(tester);
    await tester.openSection('Check a trip');
    await pickDays(tester);
    expect(find.text('Your documents are enough'), findsNothing);

    Future<void> choose(String shown, String search, String name) async {
      await tester.tap(find.text(shown));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(EditableText).last, search);
      await tester.pumpAndSettle();
      await tester.tap(find.text(name).last);
      await tester.pumpAndSettle();
    }

    await choose('Choose a country', 'Thai', 'Thailand');
    expectTexts(['Thailand', 'Your documents are enough']);
    // The drawer comes up for it.
    expect(
      find.text('Your documents are enough').hitTestable(),
      findsOneWidget,
    );

    // Closing the list keeps the country.
    await tester.tap(find.text('Thailand'));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(DrawerCloseButton).last);
    await tester.pumpAndSettle();
    expectTexts(['Thailand', 'Your documents are enough']);

    // A place that issues no documents can be gone to as well.
    await choose('Thailand', 'Aruba', 'Aruba');
    expectTexts(['Aruba', '17 days']);
  });

  for (final (code, documents) in [
    ('IND', [india]),
    ('THA', <TravelDocument>[]),
  ]) {
    testWidgets('is not offered for $code with ${documents.length}', (
      tester,
    ) async {
      await MapApp(
        right(data),
        documents: documents,
      ).pump(tester, size: const Size(1000, 2400), location: '/country/$code');
      await tester.pumpAndSettle();
      expect(find.text('Check a trip'), findsNothing);
    });
  }

  testWidgets('answers once both days are known', (tester) async {
    await open(tester, 'THA', [india]);
    expect(find.text('Pick a day'), findsNWidgets(2));
    await pick(tester, 0, '4');
    expect(find.text('Your documents are enough'), findsNothing);
    await pick(tester, 1, '20');
    expectTexts([
      'Your documents are enough',
      '17 days',
      'No visa needed',
      'Does not count days you have already spent there.',
    ]);
  });

  testWidgets('forgets a day of leaving before a new arrival', (tester) async {
    await open(tester, 'THA', [india]);
    await pickDays(tester);
    await pick(tester, 0, '25');
    expectTexts(['Jan 25, 2027', 'Pick a day']);
    expect(find.text('Your documents are enough'), findsNothing);
  });

  testWidgets('says what ends before the trip does', (tester) async {
    final visa = visaOf('USA', expiry: '2027-01-15');
    await open(tester, 'USA', [india, visa]);
    await pickDays(tester);
    expectTexts([
      'Your documents are not enough',
      'Your United States visa ends on Jan 15, 2027, before you leave',
    ]);
  });

  testWidgets('says when a stay is too short', (tester) async {
    // 14 days.
    await open(tester, 'TWN', [india, visaOf('USA', expiry: '2030-01-01')]);
    await pickDays(tester, leave: '31');
    expect(
      find.text('You may stay until Jan 17, 2027, which is before you leave'),
      findsOneWidget,
    );
  });

  testWidgets('warns about a passport that ends soon after', (tester) async {
    await open(tester, 'THA', [passportOf('IND', expiry: '2027-04-01')]);
    await pickDays(tester);
    expect(
      find.textContaining('Your India passport ends on Apr 1, 2027, less than'),
      findsOneWidget,
    );
  });

  for (final (code, verdict) in [
    ('MEX', 'You need a visa first'),
    ('VNM', 'You can go, once you apply online'),
    ('IDN', 'You can go, with a visa on arrival'),
    ('PAK', 'You cannot enter as a visitor'),
    ('IND', 'Your documents are enough'),
    ('UMI', 'There are no rules for your passport yet'),
  ]) {
    testWidgets('says "$verdict" for $code', (tester) async {
      await open(tester, code, [india]);
      await pickDays(tester);
      expect(find.text(verdict), findsOneWidget);
    });
  }

  testWidgets('asks for a passport that is valid then', (tester) async {
    await open(tester, 'THA', [passportOf('IND', expiry: '2027-01-03')]);
    await pickDays(tester);
    expectTexts(['No passport of yours is valid on Jan 4, 2027']);
    expect(find.byType(FilledButton), findsOneWidget);
  });

  testWidgets('names the other ways once', (tester) async {
    await open(tester, 'MEX', [
      india,
      visaOf('USA', expiry: '2027-12-31'),
      TravelDocument.visa(
        id: idOf('renewed'),
        issuer: placeOf('USA'),
        validity: validityOf(expiry: '2030-12-31'),
        entries: VisaEntries.multiple,
      ),
    ]);
    await pickDays(tester);
    expectTexts([
      'Your documents are enough',
      'Other ways in',
      'Visa from an embassy',
    ]);
  });

  testWidgets('has nothing to say about a place that is none', (tester) async {
    await open(tester, 'XYZ', [india]);
    expect(find.text('Pick a day'), findsNothing);
    expect(find.text('Check a trip'), findsOneWidget);
  });

  testWidgets('speaks Spanish', (tester) async {
    await open(tester, 'THA', [india], locale: const Locale('es'));
    expectTexts(['Comprobar un viaje', 'Llegada', 'Salida']);
  });

  for (final textScale in [1.0, 2.0]) {
    testWidgets('accessibly, with text at $textScale', (tester) async {
      final semantics = tester.ensureSemantics();
      await open(
        tester,
        'THA',
        [passportOf('IND', expiry: '2027-04-01')],
        size: const Size(390, 844),
        textScale: textScale,
      );
      await pickDays(tester);
      await expectLater(tester, meetsGuideline(textContrastGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      semantics.dispose();
    });
  }
}
