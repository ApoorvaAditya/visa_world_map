import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/documents_tab.dart';
import 'package:visa_world_map/theme/app_theme.dart';
import 'package:visa_world_map/theme/theme_context.dart';

import '../../../../helpers/fixtures.dart';
import '../../../../helpers/map_app.dart';
import '../../../../helpers/pump_app.dart';
import '../../../../helpers/visa_data.dart';

void main() {
  for (final (locale, kind) in const [
    (Locale('en'), 'Transit visa'),
    (Locale('es'), 'Visado de tránsito'),
  ]) {
    testWidgets('a transit visa says what it is on its card, $locale', (
      tester,
    ) async {
      final data = await tester.runAsync(shippedData);
      final documents = [transitVisaOf('USA')];
      await tester.pumpApp(
        withMapData(
          data!,
          documents: documents,
          child: Scaffold(
            body: CustomScrollView(
              slivers: [DocumentsTab(view: readyMap(data, documents))],
            ),
          ),
        ),
        locale: locale,
      );
      await tester.pumpAndSettle();
      expect(find.text(kind), findsOneWidget);
      // Only a passport can lack rules.
      expect(find.textContaining(RegExp('rules|reglas')), findsNothing);
    });
  }

  testWidgets('the documents behind the front one follow the theme', (
    tester,
  ) async {
    final data = await tester.runAsync(shippedData);
    final documents = [
      passportOf('IND', issued: '2023-05-02', expiry: '2033-05-01'),
      visaOf('USA', issued: '2017-02-15', expiry: '2027-02-14'),
    ];
    final view = readyMap(data!, documents);
    final standard = AppTheme.standard();

    /// How much of the document behind the front one is covered.
    Future<double> covered(AppMapTokens tokens) async {
      await tester.pumpApp(
        withMapData(
          data,
          documents: documents,
          child: Scaffold(
            body: CustomScrollView(slivers: [DocumentsTab(view: view)]),
          ),
        ),
        theme: standard.copyWith(
          extensions: [
            for (final extension in standard.extensions.values)
              if (extension is! AppMapTokens) extension,
            tokens,
          ],
        ),
      );
      // The theme changes in an animation.
      await tester.pumpAndSettle();
      final tucked = tester.renderObject<RenderProxyBox>(
        find.byWidgetPredicate(
          (widget) => widget.runtimeType.toString() == '_Tucked',
        ),
      );
      return tucked.child!.size.height - tucked.size.height;
    }

    // It goes on behind the next card, past that card's round corners.
    const regular = AppMapTokens.regular;
    final behind = regular.tuckedCard + regular.roundedCard;
    expect(await covered(regular), behind);
    // The same tab, now with other tokens.
    expect(
      await covered(regular.copyWith(tuckedCard: regular.tuckedCard + 10)),
      behind + 10,
    );
  });
}
