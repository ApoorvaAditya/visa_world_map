import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:visa_world_map/app/haptics_gate.dart';

class _MockMessenger extends Mock implements BinaryMessenger;

void main() {
  late _MockMessenger system;
  late HapticsGate gate;

  ByteData call(String method) =>
      SystemChannels.platform.codec.encodeMethodCall(MethodCall(method));

  setUpAll(() => registerFallbackValue(ByteData(0)));

  setUp(() {
    system = _MockMessenger();
    gate = HapticsGate(system);
    when(() => system.send(any(), any())).thenAnswer((_) async => null);
  });

  tearDown(() => HapticsGate.isOpen = false);

  test('is in the app from the start, and closed', () {
    AppBinding();
    expect(ServicesBinding.instance.defaultBinaryMessenger, isA<HapticsGate>());
    expect(HapticsGate.isOpen, isFalse);
  });

  test('holds back vibrations while it is closed', () async {
    final vibration = call('HapticFeedback.vibrate');
    expect(await gate.send('flutter/platform', vibration), isNull);
    verifyNever(() => system.send(any(), any()));

    HapticsGate.isOpen = true;
    await gate.send('flutter/platform', vibration);
    verify(() => system.send('flutter/platform', vibration)).called(1);
  });

  test('lets everything else pass', () async {
    final sound = call('SystemSound.play');
    await gate.send('flutter/platform', sound);
    verify(() => system.send('flutter/platform', sound)).called(1);

    final other = ByteData(1);
    await gate.send('other', other);
    verify(() => system.send('other', other)).called(1);

    Future<ByteData?>? handler(ByteData? message) => null;
    gate.setMessageHandler('other', handler);
    verify(() => system.setMessageHandler('other', handler)).called(1);

    // Still part of the interface.
    // ignore: deprecated_member_use
    final handle = system.handlePlatformMessage;
    when(() => handle('other', other, null)).thenAnswer((_) async {});
    await gate.handlePlatformMessage('other', other, null);
    verify(() => handle('other', other, null)).called(1);
  });
}
