import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:webview_flutter_platform_interface/webview_flutter_platform_interface.dart';

/// Stands in for the web view with the globe, which tests cannot show. It
/// answers like `assets/globe/globe.js` and keeps what it was told.
class FakeGlobe extends WebViewPlatform {
  /// Replaces the web view of every widget from now on.
  factory install() {
    final globe = FakeGlobe._();
    WebViewPlatform.instance = globe;
    return current = globe;
  }

  new _();

  /// The one that is installed.
  static FakeGlobe current = FakeGlobe.install();

  /// Whether shapes appear once it gets them.
  bool canDraw = true;

  /// Everything it was told, oldest first.
  final List<Map<String, dynamic>> told = [];

  void Function(JavaScriptMessage message) _onMessage = (_) {};

  /// The last command of a [type].
  Map<String, dynamic> last(String type) =>
      told.lastWhere((command) => command['type'] == type);

  /// How many commands of a [type] there were.
  int count(String type) =>
      told.where((command) => command['type'] == type).length;

  /// The fill of a place; `null` when it is dark.
  String? fillOf(String code) => switch (last('colors')) {
    {'lit': final Map<String, dynamic> lit} => switch (lit[code]) {
      {'fill': final String fill} => fill,
      _ => null,
    },
    _ => null,
  };

  /// Someone taps on the globe, with a finger that covers [reach] degrees.
  void tap(double lat, double lng, {double reach = 0.5}) =>
      say({'type': 'tap', 'lat': lat, 'lng': lng, 'reach': reach});

  /// The page says [message].
  void say(Object message) =>
      _onMessage(JavaScriptMessage(message: jsonEncode(message)));

  @override
  PlatformWebViewController createPlatformWebViewController(
    PlatformWebViewControllerCreationParams params,
  ) => _FakeController(this, params);

  @override
  PlatformWebViewWidget createPlatformWebViewWidget(
    PlatformWebViewWidgetCreationParams params,
  ) => _FakeWidget(params);
}

class _FakeController extends PlatformWebViewController {
  new(this._globe, super.params) : super.implementation();

  final FakeGlobe _globe;

  @override
  Future<void> setJavaScriptMode(JavaScriptMode javaScriptMode) async {}

  @override
  Future<void> setBackgroundColor(Color color) async {}

  @override
  Future<void> addJavaScriptChannel(JavaScriptChannelParams params) async =>
      _globe._onMessage = params.onMessageReceived;

  @override
  Future<void> loadFlutterAsset(String key) async =>
      _globe.say({'type': 'ready'});

  @override
  Future<void> runJavaScript(String javaScript) async {
    final argument = RegExp(r'^receive\((.*)\)$').firstMatch(javaScript)![1]!;
    final command =
        jsonDecode(jsonDecode(argument) as String) as Map<String, dynamic>;
    _globe.told.add(command);
    if (command['type'] == 'shapes' && _globe.canDraw) {
      _globe.say({'type': 'shown'});
    }
  }
}

class _FakeWidget extends PlatformWebViewWidget {
  new(super.params) : super.implementation();

  @override
  Widget build(BuildContext context) => const SizedBox.expand();
}
