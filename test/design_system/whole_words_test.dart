import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/whole_words.dart';

void main() {
  const style = TextStyle(fontSize: 10, height: 1);

  Future<Size> sizeOf(
    WidgetTester tester,
    String text, {
    double width = 100,
    double scale = 1,
  }) async {
    await tester.pumpWidget(
      MaterialApp(
        home: MediaQuery(
          data: MediaQueryData(textScaler: TextScaler.linear(scale)),
          child: Center(
            child: SizedBox(
              width: width,
              child: WholeWords(text, style: style),
            ),
          ),
        ),
      ),
    );
    return tester.getRect(find.text(text)).size;
  }

  // Every letter of the font in tests is as wide as it is high.
  testWidgets('keeps its size while its words fit', (tester) async {
    expect((await sizeOf(tester, 'ALGERIA')).height, 10);
    expect((await sizeOf(tester, 'UNITED KINGDOM')).height, 20);
  });

  testWidgets('gets smaller for a word that does not fit', (tester) async {
    final size = await sizeOf(tester, 'SWITZERLAND');
    expect(size.width, moreOrLessEquals(100));
    // Still one line.
    expect(size.height, lessThan(10));
  });

  testWidgets('goes by the size the user reads at', (tester) async {
    expect((await sizeOf(tester, 'ALGERIA', scale: 2)).height, lessThan(20));
  });
}
