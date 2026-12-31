import 'package:flutter/widgets.dart';
import 'package:visa_world_map/design_system/drawer_route.dart';

/// Asks the user for something on a drawer over the page of [context].
/// `null` when they close it without an answer.
///
/// For questions only, whose answer goes back to the page that asks. A page
/// that has an address is opened with its route.
Future<T?> showDrawer<T>(BuildContext context, {required Widget child}) =>
    _navigatorOfDrawers(
      context,
    ).push(DrawerRoute<T>(DrawerPage<T>(kind: DrawerKind.page, child: child)));

/// The outermost navigator within the [DrawerHeights]. A page may have a
/// navigator of its own inside, as the tab with more has. A drawer on that one
/// would open below what lies over it, such as the bar with the tabs.
NavigatorState _navigatorOfDrawers(BuildContext context) {
  var navigator = Navigator.of(context);
  context.visitAncestorElements((element) {
    if (element.widget is DrawerHeights) return false;
    if (element case StatefulElement(:final NavigatorState state)) {
      navigator = state;
    }
    return true;
  });
  return navigator;
}
