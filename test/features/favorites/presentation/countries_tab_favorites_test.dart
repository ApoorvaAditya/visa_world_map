import 'package:app_core/app_core.dart';
import 'package:app_core/testing.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/di/injection.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_map_data.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/access_status.dart';
import 'package:visa_world_map/features/visa_map/presentation/bloc/visa_map_bloc.dart';
import 'package:visa_world_map/theme/app_theme.dart';

import '../../../helpers/fixtures.dart';
import '../../../helpers/map_app.dart';
import '../../../helpers/visa_data.dart';

void main() {
  late VisaMapData data;
  setUpAll(() async => data = await shippedData());

  setUp(() => getIt.registerSingleton<IdGenerator>(SequentialIdGenerator()));
  tearDown(getIt.reset);

  Future<MapApp> open(
    WidgetTester tester, {
    List<String> favorites = const [],
    Locale locale = const Locale('en'),
    ThemeData? theme,
  }) async {
    final app = MapApp(
      right(data),
      documents: [passportOf('IND')],
      favorites: favorites,
    );
    await app.pump(
      tester,
      // Tall enough for the first rows of both parts.
      size: const Size(400, 1600),
      locale: locale,
      theme: theme,
    );
    await tester.pumpAndSettle();
    return app;
  }

  double top(WidgetTester tester, String text) =>
      tester.getTopLeft(find.text(text)).dy;

  testWidgets('has no headings without favorites', (tester) async {
    await open(tester);
    expect(find.text('Favorites'), findsNothing);
    expect(find.text('All countries'), findsNothing);
  });

  testWidgets('shows the favorites first, by name, and only there', (
    tester,
  ) async {
    await open(tester, favorites: ['NPL', 'MEX']);
    final order = [
      top(tester, 'Favorites'),
      top(tester, 'Mexico'),
      top(tester, 'Nepal'),
      top(tester, 'All countries'),
      top(tester, 'Afghanistan'),
    ];
    expect(order, [...order]..sort());
    expect(find.text('Mexico'), findsOneWidget);
    expect(find.text('Nepal'), findsOneWidget);
    expect(
      tester.getSemantics(find.text('Favorites')),
      isSemantics(isHeader: true),
    );
  });

  testWidgets('the filter of the map hides favorites too', (tester) async {
    // With an Indian passport Nepal needs no visa and Ireland needs one.
    final app = await open(tester, favorites: ['NPL', 'IRL']);
    app.map.add(const VisaMapEvent.filterToggled(AccessStatus.noVisa));
    await tester.pumpAndSettle();
    expect(find.text('Favorites'), findsOneWidget);
    expect(find.text('Nepal'), findsOneWidget);
    expect(find.text('Ireland'), findsNothing);
  });

  testWidgets('no headings when the filter hides every favorite', (
    tester,
  ) async {
    final app = await open(tester, favorites: ['IRL']);
    app.map.add(const VisaMapEvent.filterToggled(AccessStatus.noVisa));
    await tester.pumpAndSettle();
    expect(find.text('Favorites'), findsNothing);
    expect(find.text('All countries'), findsNothing);
    expect(find.text('Bhutan'), findsOneWidget);
  });

  testWidgets('no other heading when every country is a favorite', (
    tester,
  ) async {
    await open(
      tester,
      favorites: [for (final code in data.catalog.places.keys) code.value],
    );
    expect(find.text('Favorites'), findsOneWidget);
    expect(find.text('All countries'), findsNothing);
    expect(find.text('No country matches. Try another name.'), findsNothing);
  });

  testWidgets('a country follows the star on its page', (tester) async {
    final app = await open(tester);
    await tester.tap(find.text('Afghanistan'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Add to favorites'));
    await tester.pumpAndSettle();
    app.router.pop();
    await tester.pumpAndSettle();
    expect(find.text('Favorites'), findsOneWidget);
    expect(find.text('Afghanistan'), findsOneWidget);
  });

  testWidgets('is in Spanish', (tester) async {
    await open(tester, favorites: ['MEX'], locale: const Locale('es'));
    expect(find.text('Favoritos'), findsOneWidget);
    expect(find.text('Todos los países'), findsOneWidget);
  });

  for (final (name, theme) in [
    ('standard', AppTheme.standard()),
    ('high contrast', AppTheme.highContrast()),
  ]) {
    testWidgets('meets the accessibility guidelines ($name)', (tester) async {
      final semantics = tester.ensureSemantics();
      await open(tester, favorites: ['MEX'], theme: theme);
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      await expectLater(tester, meetsGuideline(textContrastGuideline));
      semantics.dispose();
    });
  }
}
