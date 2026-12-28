import 'package:flutter/widgets.dart';
import 'package:visa_world_map/design_system/drawer_route.dart';

/// Asks the user for something on a drawer over the page of [context].
/// `null` when they close it without an answer.
///
/// For questions only, whose answer goes back to the page that asks. A page
/// that has an address is opened with its route.
Future<T?> showDrawer<T>(BuildContext context, {required Widget child}) =>
    Navigator.of(
      context,
    ).push(DrawerRoute<T>(DrawerPage<T>(kind: DrawerKind.page, child: child)));
