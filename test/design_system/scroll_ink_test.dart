import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/scroll_ink.dart';

import '../helpers/pump_app.dart';

void main() {
  testWidgets('rows light up only inside their list', (tester) async {
    await tester.pumpApp(
      Column(
        children: [
          const SizedBox(height: 100),
          Expanded(
            child: ScrollInk(
              child: ListView(
                children: [
                  InkWell(onTap: () {}, child: const SizedBox(height: 300)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
    final paintedOn = find
        .ancestor(of: find.byType(InkWell), matching: find.byType(Material))
        .first;
    expect(tester.getRect(paintedOn), tester.getRect(find.byType(ListView)));
  });
}
