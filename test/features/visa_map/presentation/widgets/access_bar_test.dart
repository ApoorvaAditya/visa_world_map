import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/map_view.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/place_access.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_map_data.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/access_status.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/access_bar.dart';
import 'package:visa_world_map/theme/app_theme.dart';

import '../../../../helpers/fixtures.dart';
import '../../../../helpers/map_app.dart';
import '../../../../helpers/visa_data.dart';

void main() {
  late VisaMapData data;
  setUpAll(() async => data = await shippedData());

  MapView view() => readyMap(data, [passportOf('IND')]);

  Future<void> show(
    WidgetTester tester,
    MapView view, {
    IMap<PlaceCode, PlaceAccess>? access,
    bool reduceMotion = false,
    TextDirection direction = TextDirection.ltr,
  }) => tester.pumpWidget(
    MaterialApp(
      theme: AppTheme.standard(),
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(disableAnimations: reduceMotion),
        child: child ?? const SizedBox.shrink(),
      ),
      home: Directionality(
        textDirection: direction,
        child: Center(
          child: SizedBox(
            width: 300,
            child: AccessBar(
              countOf: (status) => view.countOf(status, on: access),
              filter: view.filter,
            ),
          ),
        ),
      ),
    ),
  );

  Finder partOf(AccessStatus status) => find.byKey(ValueKey(status));

  /// Where the parts are, in the order of the bar.
  List<Rect> parts(WidgetTester tester) => [
    for (final status in AccessStatus.shown)
      if (partOf(status).evaluate().isNotEmpty) tester.getRect(partOf(status)),
  ];

  /// The places of [view] that are not behind [status].
  IMap<PlaceCode, PlaceAccess> without(MapView view, AccessStatus status) =>
      view.access.removeWhere((_, access) => access.status.group == status);

  for (final direction in TextDirection.values) {
    testWidgets('fills its width, with even gaps (${direction.name})', (
      tester,
    ) async {
      final now = view();
      await show(tester, now, direction: direction);
      final bar = tester.getRect(find.byType(AccessBar));
      final shown = parts(tester)..sort((a, b) => a.left.compareTo(b.left));
      expect(shown.length, greaterThan(2));
      expect(shown.first.left, closeTo(bar.left, 0.01));
      expect(shown.last.right, closeTo(bar.right, 0.01));
      for (var i = 1; i < shown.length; i++) {
        expect(shown[i].left - shown[i - 1].right, closeTo(2, 0.01));
      }
    });
  }

  testWidgets('slides to other amounts, and a part away', (tester) async {
    final now = view();
    await show(tester, now);
    final before = tester.getSize(partOf(AccessStatus.embassy)).width;

    await show(tester, now, access: without(now, AccessStatus.embassy));
    // Nothing jumps.
    expect(
      tester.getSize(partOf(AccessStatus.embassy)).width,
      closeTo(before, 0.01),
    );
    await tester.pump(const Duration(milliseconds: 60));
    final halfway = tester.getSize(partOf(AccessStatus.embassy)).width;
    expect(halfway, inExclusiveRange(0, before));
    await tester.pumpAndSettle();
    expect(partOf(AccessStatus.embassy), findsNothing);
    final bar = tester.getRect(find.byType(AccessBar));
    expect(parts(tester).last.right, closeTo(bar.right, 0.01));
  });

  testWidgets('is there at once with reduced motion', (tester) async {
    final now = view();
    await show(tester, now, reduceMotion: true);
    await show(
      tester,
      now,
      access: without(now, AccessStatus.embassy),
      reduceMotion: true,
    );
    await tester.pump();
    expect(partOf(AccessStatus.embassy), findsNothing);
  });

  testWidgets('shows a part without places when the filter asks for it', (
    tester,
  ) async {
    final now = view();
    final access = without(now, AccessStatus.embassy);
    await show(tester, now.toggling(AccessStatus.embassy), access: access);
    expect(tester.getSize(partOf(AccessStatus.embassy)).width, greaterThan(0));
  });
}
