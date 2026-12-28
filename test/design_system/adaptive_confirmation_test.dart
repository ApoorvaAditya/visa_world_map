import 'package:cupertino_ui/cupertino_ui.dart'
    show CupertinoAlertDialog, CupertinoDialogAction;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/adaptive_confirmation.dart';
import 'package:visa_world_map/design_system/ui_style.dart';

import '../helpers/pump_app.dart';

void main() {
  for (final style in UiStyle.values) {
    testWidgets('only the answer deletes (${style.name})', (tester) async {
      bool? answer;
      await tester.pumpApp(
        UiStyleOverride(
          style: style,
          child: Scaffold(
            body: Builder(
              builder: (context) => TextButton(
                onPressed: () async => answer = await confirmDeletion(
                  context,
                  title: 'Sure?',
                  message: 'It will be gone.',
                  confirmLabel: 'Delete',
                  cancelLabel: 'Keep',
                ),
                child: const Text('ask'),
              ),
            ),
          ),
        ),
      );
      for (final (label, expected) in [('Keep', false), ('Delete', true)]) {
        await tester.tap(find.text('ask'));
        await tester.pumpAndSettle();
        expect(find.text('It will be gone.'), findsOneWidget);
        await tester.tap(find.text(label));
        await tester.pumpAndSettle();
        expect(answer, expected);
      }

      await tester.tap(find.text('ask'));
      await tester.pumpAndSettle();
      switch (style) {
        case UiStyle.apple || UiStyle.appleDrawn:
          expect(find.byType(CupertinoAlertDialog), findsOneWidget);
          final delete = tester.widget<CupertinoDialogAction>(
            find.widgetWithText(CupertinoDialogAction, 'Delete'),
          );
          expect(delete.isDestructiveAction, isTrue);
          // As in Apple's alerts, only an answer closes it.
          await tester.tapAt(const Offset(5, 5));
          await tester.pumpAndSettle();
          expect(find.text('Sure?'), findsOneWidget);
        case UiStyle.material:
          expect(find.byType(AlertDialog), findsOneWidget);
          await tester.tapAt(const Offset(5, 5));
          await tester.pumpAndSettle();
          expect(find.text('Sure?'), findsNothing);
          expect(answer, isFalse);
      }
    });
  }
}
