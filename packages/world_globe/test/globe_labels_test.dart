import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:world_globe/world_globe.dart';

void main() {
  final messenger =
      TestWidgetsFlutterBinding.ensureInitialized().defaultBinaryMessenger;
  const channel = MethodChannel('world_globe/labels');
  tearDown(() => messenger.setMockMethodCallHandler(channel, null));

  test('tells the platform the language, or none', () async {
    final told = <MethodCall>[];
    messenger.setMockMethodCallHandler(channel, (call) async {
      told.add(call);
      return null;
    });
    expect(await GlobeLabels.follow('es'), isTrue);
    expect(await GlobeLabels.follow(null), isTrue);
    expect(
      [for (final call in told) (call.method, call.arguments)],
      [('language', 'es'), ('language', null)],
    );
  });

  test('says when the platform did not take it', () async {
    expect(await GlobeLabels.follow('es'), isFalse);
    messenger.setMockMethodCallHandler(
      channel,
      (_) async => throw PlatformException(code: 'broken'),
    );
    expect(await GlobeLabels.follow('es'), isFalse);
  });
}
