import 'dart:async';
import 'dart:convert';

import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/theme/map_colors.dart';
import 'package:webview_flutter/webview_flutter.dart';

/// Shows `assets/globe/globe.html` and passes messages to and from it.
class GlobeFrame extends HookWidget {
  /// Creates the frame.
  const new({required this.messages, required this.onMessage, super.key});

  /// What to tell the page.
  final Stream<String> messages;

  /// Called with what the page says.
  final ValueChanged<String> onMessage;

  @override
  Widget build(BuildContext context) {
    final listener = useRef(onMessage)..value = onMessage;
    final controller = useMemoized(() {
      final controller = WebViewController();
      unawaited(_open(controller, (text) => listener.value(text)));
      return controller;
    });
    useEffect(
      () => messages
          .listen(
            (text) => unawaited(
              controller.runJavaScript('receive(${jsonEncode(text)})'),
            ),
          )
          .cancel,
      [messages, controller],
    );
    return WebViewWidget(controller: controller);
  }

  static Future<void> _open(
    WebViewController controller,
    ValueChanged<String> onMessage,
  ) async {
    await controller.setJavaScriptMode(JavaScriptMode.unrestricted);
    await controller.setBackgroundColor(MapColors.space);
    await controller.addJavaScriptChannel(
      'Host',
      onMessageReceived: (message) => onMessage(message.message),
    );
    await controller.loadFlutterAsset('assets/globe/globe.html');
  }
}
