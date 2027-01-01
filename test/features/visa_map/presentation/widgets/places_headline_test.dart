import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/places_headline.dart';

import '../../../../helpers/pump_app.dart';

void main() {
  for (final (count, total, share) in [
    (0, 0, '0%'),
    (0, 255, '0%'),
    // Would be rounded to none.
    (1, 255, '1%'),
    (127, 255, '50%'),
    // Would be rounded to all.
    (254, 255, '99%'),
    (255, 255, '100%'),
  ]) {
    testWidgets('$count of $total is $share', (tester) async {
      await tester.pumpApp(
        Scaffold(
          body: PlacesHeadline(count: count, total: total, isFiltered: true),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('of $total places ($share)'), findsOneWidget);
    });
  }
}
