import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/drawer_scaffold.dart';
import 'package:visa_world_map/design_system/grouped_list.dart';
import 'package:visa_world_map/features/friends/domain/entities/friend.dart';
import 'package:visa_world_map/features/friends/domain/failures/exchange_failure.dart';
import 'package:visa_world_map/features/friends/domain/failures/friends_failure.dart';
import 'package:visa_world_map/features/friends/domain/services/compare_access.dart';
import 'package:visa_world_map/features/friends/presentation/pages/compare_page.dart';
import 'package:visa_world_map/features/friends/presentation/pages/friend_form_page.dart';
import 'package:visa_world_map/features/friends/presentation/widgets/comparison_sections.dart';
import 'package:visa_world_map/features/friends/presentation/widgets/group_filter.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/travel_documents/domain/failures/travel_documents_failure.dart';
import 'package:visa_world_map/features/travel_documents/presentation/bloc/travel_documents_bloc.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/access_status.dart';
import 'package:visa_world_map/features/visa_map/presentation/bloc/visa_map_bloc.dart';
import 'package:visa_world_map/features/visa_map/presentation/l10n/visa_map_presentation.dart';
import 'package:visa_world_map/features/visa_map/presentation/pages/country_panel.dart';
import 'package:visa_world_map/features/visa_map/presentation/pages/home_panel.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/access_bar.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/map_banner.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/more_tab.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/places_headline.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/status_filter.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/world_map.dart';
import 'package:visa_world_map/theme/app_theme.dart';
import 'package:visa_world_map/theme/map_colors.dart';

import '../../../helpers/fixtures.dart';
import '../../../helpers/map_app.dart';
import '../../../helpers/visa_data.dart';

final List<TravelDocument> _mine = [
  passportOf('IND', issued: '2023-05-02', expiry: '2033-05-01'),
];

final Friend _amy = friendOf('Amy', [passportOf('USA', expiry: '2031-05-01')]);

Finder _field(String label) => find.widgetWithText(TextField, label);

Finder _button(String label) => find.widgetWithText(FilledButton, label);

bool _isEnabled(WidgetTester tester, String label) =>
    tester.widget<FilledButton>(_button(label)).onPressed != null;

Future<void> _tap(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

Map<Object, Color> _lit(WidgetTester tester) =>
    tester.widget<WorldMap>(find.byType(WorldMap)).lit;

final Friend _ana = friendOf('Ana', [passportOf('IND')]);

/// The comparison with Amy only.
final String _alone = '/friends/compare?with=${_amy.id.value}';

const _code =
    'VISADO1.eyJkIjpbeyJrIjoicCIsImMiOiJJTkQiLCJpIjoiMjAyMy0wNS0wMiIsImUi'
    'OiIyMDMzLTA1LTAxIn1dfQ';

/// The button over the globe for one way in of the group.
Finder _pill(String label) =>
    find.descendant(of: find.byType(GroupFilter), matching: find.text(label));

/// Presses the cross of the drawer on top.
Future<void> _close(WidgetTester tester) => _tap(
  tester,
  find
      .descendant(
        of: find.byType(DrawerCloseButton),
        matching: find.byType(IconButton),
      )
      .last,
);

Future<void> main() async {
  final data = await shippedData();

  MapApp app({List<TravelDocument>? documents, bool hasAmy = false}) => MapApp(
    right(data),
    documents: documents ?? _mine,
    friends: [if (hasAmy) _amy],
  );

  testWidgets('share, paste and compare', (tester) async {
    final map = app();
    await map.pump(tester);
    await tester.openSection('Compare with friends');
    expect(find.text('No friends to compare with yet.'), findsOneWidget);
    expect(find.textContaining('No numbers and no name.'), findsOneWidget);

    await _tap(tester, find.text('Share my documents'));
    final shared = map.sharer.shared.single;
    expect(shared, contains('\nVISADO1.'));
    expect(map.sharer.origin.isSome(), isTrue);

    await _tap(tester, find.text('Add a friend'));
    expect(find.byType(FriendFormPage), findsOneWidget);
    expect(_isEnabled(tester, 'Save'), isFalse);
    await tester.enterText(_field('Name'), 'Ben');
    map.pasteboard.content = right(Some(shared));
    await _tap(tester, _button('Paste'));
    expect(_isEnabled(tester, 'Save'), isTrue);
    await _tap(tester, _button('Save'));

    expect(find.byType(ComparePage), findsOneWidget);
    expect(map.friendsStore.friends.all.single.name.value, 'Ben');
    expect(find.text('You and Ben'), findsOneWidget);
    // The same passport: nobody has it harder.
    expect(find.textContaining(': Ben'), findsNothing);

    // Back leads to the friends, not to the form.
    await _close(tester);
    expect(find.byType(FriendFormPage), findsNothing);
    expect(find.widgetWithText(GroupedRow, 'Ben'), findsOneWidget);
  });

  testWidgets('compares those who are ticked', (tester) async {
    final map = MapApp(right(data), documents: _mine, friends: [_amy, _ana]);
    await map.pump(tester);
    await tester.openSection('Compare with friends');

    await _tap(tester, _button('Compare with 2 friends'));
    expect(find.text('Where we can all go'), findsOneWidget);
    expect(find.text('You, Amy, and Ana'), findsOneWidget);
    expect(find.byTooltip('Remove friend'), findsNothing);
    await _close(tester);

    await _tap(tester, find.text('Amy'));
    expect(_button('Compare with 1 friend'), findsOneWidget);
    await _tap(tester, find.text('Ana'));
    expect(_isEnabled(tester, 'Compare'), isFalse);
    await _tap(tester, find.text('Ana'));
    await _tap(tester, _button('Compare with 1 friend'));
    expect(find.text('You and Ana'), findsOneWidget);
  });

  testWidgets('shows where all can go, then who has it harder', (tester) async {
    final map = app(hasAmy: true);
    await map.pump(tester);
    final before = _lit(tester);
    await tester.openSection('Compare with friends');
    await _tap(tester, find.byTooltip('See Amy alone'));

    expect(find.byType(ComparisonSections), findsOneWidget);
    // Like the headline of your own map.
    final group = AccessComparer().compare(
      readyMap(data, _mine),
      NonEmptyList.of(_amy),
    );
    final headline = tester.widget<PlacesHeadline>(
      find.descendant(
        of: find.byType(ComparisonSections),
        matching: find.byType(PlacesHeadline),
      ),
    );
    expect(headline.count, group.reachableByAll);
    expect(headline.total, group.total);
    expect(headline.isFiltered, isFalse);
    expect(find.textContaining('Nobody needs to get a visa ('), findsOneWidget);
    expect(_lit(tester), isNot(before));

    await _tap(tester, find.byType(ComparedRow).first);
    expect(find.byType(CountryPanel), findsOneWidget);
  });

  testWidgets('colours the globe by the hardest way', (tester) async {
    final map = app(hasAmy: true);
    await map.pump(tester, location: _alone);
    await tester.pumpAndSettle();
    final view = readyMap(data, _mine);
    final comparison = AccessComparer().compare(view, NonEmptyList.of(_amy));
    final colors = AppTheme.standard().extension<MapColors>()!;
    expect(_lit(tester), {
      for (final MapEntry(key: code, value: way) in comparison.together.entries)
        code: ?way.colorIn(colors),
    });
    // Mexico asks an Indian for more than an American.
    final mexico = comparison.places[placeOf('MEX')]!;
    expect(mexico.harderFor, [0]);
  });

  group('the filters over the globe', () {
    final colors = AppTheme.standard().extension<MapColors>()!;
    final comparison = AccessComparer().compare(
      readyMap(data, _mine),
      NonEmptyList.of(_amy),
    );
    Map<Object, Color> only(Set<AccessStatus> ways) => {
      for (final MapEntry(key: code, value: way) in comparison.together.entries)
        if (ways.contains(way)) code: ?way.colorIn(colors),
    };

    Future<MapApp> open(WidgetTester tester) async {
      final map = app(hasAmy: true);
      await map.pump(tester);
      // The way people take: the home drawer below wants no filter there.
      await tester.openSection('Compare with friends');
      await _tap(tester, find.byTooltip('See Amy alone'));
      return map;
    }

    testWidgets('leave their places on the globe and in the list', (
      tester,
    ) async {
      final map = await open(tester);
      final shown = tester.widget<AnimatedOpacity>(
        find.ancestor(
          of: find.byType(GroupFilter),
          matching: find.byType(AnimatedOpacity),
        ),
      );
      expect(shown.opacity, 1);
      final all = _lit(tester);
      final count = comparison.of(AccessStatus.onArrival).length;
      expect(_pill('$count'), findsWidgets);

      PlacesHeadline headline() => tester.widget(
        find.descendant(
          of: find.byType(ComparisonSections),
          matching: find.byType(PlacesHeadline),
        ),
      );
      expect(headline().count, comparison.reachableByAll);

      await _tap(tester, _pill('On arrival'));
      expect(headline().count, count);
      expect(headline().isFiltered, isTrue);
      expect(_lit(tester), only({AccessStatus.onArrival}));
      expect(find.textContaining('Nobody needs to get a visa ('), findsNothing);
      expect(find.byType(ComparedRow), findsWidgets);
      // Your own map keeps its own filter.
      expect(
        map.map.state,
        isA<VisaMapReady>().having((s) => s.view.filter, 'filter', isEmpty),
      );

      await _tap(tester, _pill('No visa'));
      expect(_lit(tester), only({AccessStatus.onArrival, AccessStatus.noVisa}));
      await _tap(tester, _pill('On arrival'));
      expect(_lit(tester), only({AccessStatus.noVisa}));
      await _tap(
        tester,
        find.descendant(
          of: find.byType(GroupFilter),
          matching: find.bySemanticsLabel('Show all places'),
        ),
      );
      expect(_lit(tester), all);
      expect(headline().count, comparison.reachableByAll);
    });

    testWidgets('stay while a country is open, and start anew', (tester) async {
      await open(tester);
      await _tap(tester, _pill('On arrival'));
      await _tap(tester, find.byType(ComparedRow).first);
      expect(find.byType(CountryPanel), findsOneWidget);
      expect(find.byType(GroupFilter), findsNothing);
      await _close(tester);
      expect(_lit(tester), only({AccessStatus.onArrival}));

      final cross = find.byType(DrawerCloseButton).last;
      await tester.tap(cross);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 20));
      // Your own numbers do not show for a moment.
      final own = find.ancestor(
        of: find.byType(StatusFilter),
        matching: find.byType(FadeTransition),
      );
      expect(tester.widget<FadeTransition>(own.first).opacity.value, 0);
      await tester.pumpAndSettle();
      expect(find.byType(GroupFilter), findsNothing);
      await _tap(tester, find.byTooltip('See Amy alone'));
      expect(_lit(tester), only(AccessStatus.values.toSet()));
    });

    testWidgets('fade in with the names, and out again', (tester) async {
      final map = app(hasAmy: true);
      await map.pump(tester);
      await tester.openSection('Compare with friends');
      final names = find.widgetWithText(MapBanner, 'You and Amy');
      double opacityOf(Finder finder) => tester
          .widget<FadeTransition>(
            find
                .ancestor(of: finder, matching: find.byType(FadeTransition))
                .first,
          )
          .opacity
          .value;

      await tester.tap(find.byTooltip('See Amy alone'));
      await tester.pump();
      await tester.pump();
      for (final part in [names, find.byType(GroupFilter)]) {
        expect(opacityOf(part), lessThan(0.1));
      }
      await tester.pump(const Duration(milliseconds: 200));
      for (final part in [names, find.byType(GroupFilter)]) {
        expect(opacityOf(part), inExclusiveRange(0.1, 1));
      }
      await tester.pumpAndSettle();
      for (final part in [names, find.byType(GroupFilter)]) {
        expect(opacityOf(part), 1);
      }

      await tester.tap(find.byType(DrawerCloseButton).last);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      for (final part in [names, find.byType(GroupFilter)]) {
        expect(opacityOf(part), inExclusiveRange(0, 1));
      }
      await tester.pumpAndSettle();
      expect(names, findsNothing);
      expect(find.byType(GroupFilter), findsNothing);
    });

    testWidgets('do not follow the filter of your own map', (tester) async {
      final map = app(hasAmy: true);
      await map.pump(tester);
      map.map.add(const VisaMapEvent.filterToggled(AccessStatus.embassy));
      await tester.pumpAndSettle();
      map.router.go(_alone);
      await tester.pumpAndSettle();
      expect(_lit(tester), only(AccessStatus.values.toSet()));
      final bar = tester.widget<AccessBar>(
        find.descendant(
          of: find.byType(ComparisonSections),
          matching: find.byType(AccessBar),
        ),
      );
      expect(bar.filter, isEmpty);
      expect(
        bar.countOf(AccessStatus.embassy),
        comparison.of(AccessStatus.embassy).length,
      );
    });

    testWidgets('are not over the settings', (tester) async {
      final map = app(hasAmy: true);
      await map.pump(tester, location: _alone);
      expect(find.byType(GroupFilter), findsOneWidget);
      map.router.push<void>('/settings').ignore();
      await tester.pumpAndSettle();
      expect(find.byType(GroupFilter), findsNothing);
    });

    testWidgets('are not there when nothing can be compared', (tester) async {
      final eva = friendOf('Eva', [passportOf('FRA')]);
      final map = MapApp(right(data), documents: _mine, friends: [eva]);
      await map.pump(tester, location: '/friends/compare?with=${eva.id.value}');
      await tester.pumpAndSettle();
      expect(find.byType(FilterRow), findsNothing);
    });
  });

  testWidgets('takes five and ten friends', (tester) async {
    for (final count in [5, 10]) {
      final friends = [
        for (var i = 1; i <= count; i++)
          friendOf('F$i', [passportOf(i.isEven ? 'USA' : 'IND')]),
      ];
      final map = MapApp(
        right(data),
        documents: [passportOf('USA')],
        friends: friends,
      );
      await map.pump(tester);
      await tester.openSection('Compare with friends');
      await _tap(tester, _button('Compare with $count friends'));
      expect(find.text('You, F1, and ${count - 1} others'), findsOneWidget);
      // Only those in sight are built.
      expect(find.byType(ComparedRow).evaluate().length, lessThan(30));
      await tester.pumpWidget(const SizedBox.shrink());
    }
  });

  testWidgets('names who has it harder in a few words', (tester) async {
    final indians = [
      for (final name in ['Ana', 'Ben', 'Cy'])
        friendOf(name, [passportOf('IND')]),
    ];
    for (final (friends, words) in [
      (indians.take(1), 'Ana'),
      (indians.take(2), 'Ana and Ben'),
      (indians, 'Ana and 2 others'),
    ]) {
      final map = MapApp(
        right(data),
        documents: [passportOf('USA')],
        friends: friends.toList(),
      );
      final ids = friends.map((f) => f.id.value).join(',');
      await map.pump(tester, location: '/friends/compare?with=$ids');
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(
        find.textContaining(': $words'),
        300,
        scrollable: find
            .descendant(
              of: find.byType(ComparePage),
              matching: find.byType(Scrollable),
            )
            .first,
        maxScrolls: 100,
      );
      expect(find.textContaining(': $words'), findsWidgets);
      await tester.pumpWidget(const SizedBox.shrink());
    }
  });

  testWidgets('says when both or all need the same', (tester) async {
    final indians = [
      for (final name in ['Ana', 'Ben']) friendOf(name, [passportOf('IND')]),
    ];
    for (final (friends, word) in [
      (indians.take(1), 'both'),
      (indians, 'all'),
    ]) {
      final map = MapApp(
        right(data),
        documents: [passportOf('IND')],
        friends: friends.toList(),
      );
      final ids = friends.map((f) => f.id.value).join(',');
      await map.pump(tester, location: '/friends/compare?with=$ids');
      await tester.pumpAndSettle();
      Finder inPage(Finder finder) =>
          find.descendant(of: find.byType(ComparedRow), matching: finder);
      // Nobody has anything to do for these.
      expect(inPage(find.textContaining('No visa')), findsWidgets);
      expect(inPage(find.textContaining('No visa: ')), findsNothing);
      await _tap(tester, _pill('Embassy'));
      expect(inPage(find.text('Embassy: $word')), findsWidgets);
      expect(inPage(find.text('Embassy')), findsNothing);
      await tester.pumpWidget(const SizedBox.shrink());
    }
  });

  testWidgets('says that conditions apply', (tester) async {
    final map = MapApp(
      right(data),
      documents: [passportOf('IND')],
      friends: [_ana],
    );
    await map.pump(tester, location: '/friends/compare?with=${_ana.id.value}');
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.textContaining('conditions apply'),
      300,
      scrollable: find
          .descendant(
            of: find.byType(ComparePage),
            matching: find.byType(Scrollable),
          )
          .first,
      maxScrolls: 100,
    );
    expect(find.textContaining('conditions apply'), findsWidgets);
  });

  testWidgets('draws its buttons itself on an iPhone', (tester) async {
    final eva = friendOf('Eva', [passportOf('FRA')]);
    for (final location in [
      null,
      '/friends/compare?with=${_amy.id.value},${eva.id.value}',
    ]) {
      final map = MapApp(right(data), documents: _mine, friends: [_amy, eva]);
      await map.pump(
        tester,
        location: location ?? '/',
        theme: AppTheme.standard().copyWith(platform: TargetPlatform.iOS),
      );
      // Not settling: native views never report that they are done.
      await tester.pump(const Duration(seconds: 1));
      if (location == null) {
        await tester.openSection('Compare with friends');
        expect(_button('Compare with 2 friends'), findsOneWidget);
      } else {
        expect(
          find.widgetWithText(TextButton, 'Compare without Eva'),
          findsOneWidget,
        );
      }
      await tester.pumpWidget(const SizedBox.shrink());
    }
  });

  testWidgets('ticks friends one by one for screen readers', (tester) async {
    final map = app(hasAmy: true);
    await map.pump(tester);
    await tester.openSection('Compare with friends');
    expect(
      tester.getSemantics(find.text('Amy')),
      isSemantics(
        label: 'Amy',
        isChecked: true,
        hasCheckedState: true,
        isInMutuallyExclusiveGroup: false,
      ),
    );
  });

  testWidgets('leaves a friend out who cannot be compared', (tester) async {
    final eva = friendOf('Eva', [passportOf('FRA')]);
    final old = friendOf('Old', [passportOf('USA', expiry: '2020-01-01')]);
    final map = MapApp(
      right(data),
      documents: _mine,
      friends: [_amy, eva, old],
    );
    await map.pump(
      tester,
      location:
          '/friends/compare?with=${_amy.id.value},${eva.id.value},'
          '${old.id.value},nonsense',
    );
    await tester.pumpAndSettle();
    expect(
      find.text(
        "The app has no rules for Eva's passport yet, so it can't "
        'compare.',
      ),
      findsOneWidget,
    );
    expect(
      find.text('Old has no passport that is valid today.'),
      findsOneWidget,
    );
    expect(find.byType(ComparedRow), findsNothing);

    await _tap(tester, find.text('Compare without Eva'));
    expect(find.text('You, Amy, and Old'), findsOneWidget);
    await _tap(tester, find.text('Compare without Old'));
    expect(find.text('You and Amy'), findsOneWidget);
    expect(find.byType(ComparedRow), findsWidgets);
  });

  testWidgets('removes a friend after asking', (tester) async {
    final map = app(hasAmy: true);
    await map.pump(tester);
    await tester.openSection('Compare with friends');
    await _tap(tester, find.byTooltip('See Amy alone'));

    await _tap(tester, find.byTooltip('Remove friend'));
    expect(find.text('Remove Amy?'), findsOneWidget);
    await _tap(tester, find.text('Cancel'));
    expect(map.friendsStore.friends.all, hasLength(1));

    await _tap(tester, find.byTooltip('Remove friend'));
    await tester.tap(find.text('Delete'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));
    // Not while the drawer closes.
    expect(find.text('This friend is no longer saved.'), findsNothing);
    await tester.pumpAndSettle();
    expect(find.byType(ComparePage), findsNothing);
    expect(map.friendsStore.friends.all, isEmpty);
    expect(find.text('No friends to compare with yet.'), findsOneWidget);
  });

  testWidgets('knows an address that names nobody', (tester) async {
    for (final location in ['/friends/compare', _alone]) {
      final map = app();
      await map.pump(tester, location: location);
      await tester.pumpAndSettle();
      expect(find.text('This friend is no longer saved.'), findsOneWidget);
      expect(_lit(tester), isNotEmpty);
      await tester.pumpWidget(const SizedBox.shrink());
    }
  });

  testWidgets('opens a country that is tapped on the globe', (tester) async {
    final map = app(hasAmy: true);
    await map.pump(tester, location: _alone);
    await tester.pumpAndSettle();
    tester.widget<WorldMap>(find.byType(WorldMap)).onSelected(placeOf('MEX'));
    await tester.pumpAndSettle();
    expect(find.byType(CountryPanel), findsOneWidget);
  });

  for (final (name, mine, theirs, note) in [
    (
      'you have no passport',
      <TravelDocument>[],
      passportOf('USA'),
      'Add your passport to compare.',
    ),
    (
      'your passport has ended',
      [passportOf('IND', expiry: '2020-01-01')],
      passportOf('USA'),
      'You have no passport that is valid today.',
    ),
    (
      'your passport has no rules',
      [passportOf('FRA')],
      passportOf('USA'),
      "The app has no rules for your passport yet, so it can't compare.",
    ),
    (
      'the friend has no passport',
      _mine,
      visaOf('USA'),
      'Amy shared no passport.',
    ),
  ]) {
    testWidgets('says when $name', (tester) async {
      final amy = friendOf('Amy', [theirs]);
      final map = MapApp(right(data), documents: mine, friends: [amy]);
      await map.pump(tester, location: '/friends/compare?with=${amy.id.value}');
      await tester.pumpAndSettle();
      expect(find.text(note), findsOneWidget);
      // Nothing that would claim they cannot go.
      expect(find.byType(ComparedRow), findsNothing);
      // There is nobody else to compare with.
      expect(find.textContaining('Compare without'), findsNothing);
    });
  }

  for (final scale in [1.0, 2.0]) {
    testWidgets('keeps Save above the keyboard at $scale times the text', (
      tester,
    ) async {
      final map = app();
      await map.pump(tester, location: '/friends/new', textScale: scale);
      tester.view.viewInsets = const FakeViewPadding(bottom: 336);
      await tester.pumpAndSettle();
      await tester.enterText(_field('Name'), 'Ben');
      map.pasteboard.content = right(const Some(_code));
      await _tap(tester, _button('Paste'));
      await tester.ensureVisible(_button('Save'));
      await tester.pumpAndSettle();
      expect(
        tester.getRect(_button('Save')).bottom,
        lessThanOrEqualTo(844 - 336),
      );
      await tester.tap(_button('Save'));
      await tester.pumpAndSettle();
      expect(map.friendsStore.friends.all, hasLength(1));
    });
  }

  testWidgets('explains a code that cannot be read', (tester) async {
    final map = app();
    await map.pump(tester, location: '/friends/new');
    for (final (text, message) in [
      ('hello', 'There is no code in this text.'),
      ('VISADO1.abc', 'The code is incomplete or damaged. Ask for it again.'),
      (
        'VISADO2.abc',
        'This code is from a newer version. Update the app to read it.',
      ),
      // {"d":[]}
      ('VISADO1.eyJkIjpbXX0', 'This code has no documents in it.'),
    ]) {
      await tester.enterText(_field('Their code'), text);
      await tester.pumpAndSettle();
      expect(find.text(message), findsOneWidget);
    }
    await tester.enterText(_field('Name'), 'a' * 41);
    await tester.pumpAndSettle();
    expect(find.text('Use at most 40 characters.'), findsOneWidget);
    expect(_isEnabled(tester, 'Save'), isFalse);
  });

  testWidgets('explains a clipboard that gives nothing', (tester) async {
    final map = app();
    await map.pump(tester, location: '/friends/new');
    await _tap(tester, _button('Paste'));
    expect(find.text('There is nothing to paste.'), findsOneWidget);
    map.pasteboard.content = left(const ExchangeFailure.clipboard());
    await _tap(tester, _button('Paste'));
    expect(find.text("The clipboard couldn't be read."), findsOneWidget);
    // Typing clears it.
    await tester.enterText(_field('Their code'), 'x');
    await tester.pumpAndSettle();
    expect(find.text("The clipboard couldn't be read."), findsNothing);
  });

  testWidgets('stays on the form when the friend cannot be saved', (
    tester,
  ) async {
    final map = app();
    await map.pump(tester, location: '/friends/new');
    map.friendsStore.saveFailure = const Some(FriendsFailure.storage());
    await tester.enterText(_field('Name'), 'Ben');
    await tester.enterText(_field('Their code'), _code);
    await tester.pumpAndSettle();
    await _tap(tester, _button('Save'));
    expect(find.byType(FriendFormPage), findsOneWidget);
    expect(
      find.text("Your friends couldn't be read or saved. Please try again."),
      findsOneWidget,
    );
  });

  testWidgets('does not share without documents, but shows the row', (
    tester,
  ) async {
    final map = app(documents: []);
    await map.pump(tester);
    await tester.openSection('Compare with friends');
    await _tap(tester, find.text('Share my documents'));
    expect(map.sharer.shared, isEmpty);
    expect(
      tester.getSemantics(find.text('Share my documents')),
      isSemantics(isButton: true, hasEnabledState: true, isEnabled: false),
    );
  });

  testWidgets('does not share documents that cannot be read', (tester) async {
    final map = app()
      ..answerDocuments(
        const Stream.empty(),
        initial: const TravelDocumentsState.unavailable(
          TravelDocumentsFailure.storage(),
        ),
      );
    await map.pump(tester);
    await tester.openSection('Compare with friends');
    await _tap(tester, find.text('Share my documents'));
    expect(map.sharer.shared, isEmpty);
  });

  testWidgets('says when sharing or saving fails', (tester) async {
    final map = app(hasAmy: true);
    map.sharer.failure = const Some(ExchangeFailure.sharing());
    map.friendsStore.readFailure = const Some(FriendsFailure.corruptedData());
    await map.pump(tester);
    await tester.openSection('Compare with friends');
    expect(
      find.text(
        "Your saved friends couldn't be read. Adding one replaces them.",
      ),
      findsOneWidget,
    );
    // Not the same as having none.
    expect(find.text('No friends to compare with yet.'), findsNothing);
    await _tap(tester, find.text('Share my documents'));
    expect(find.text("Your documents couldn't be shared."), findsOneWidget);
  });

  testWidgets('More has the row below Plan', (tester) async {
    final map = app();
    await map.pump(tester);
    await tester.tap(tabNamed('More'));
    await tester.pumpAndSettle();
    final plan = tester.getCenter(
      find.descendant(of: find.byType(MoreTab), matching: find.text('Plan')),
    );
    expect(
      tester.getCenter(find.text('Compare with friends')).dy,
      greaterThan(plan.dy),
    );
  });

  for (final (name, theme) in [
    ('standard', AppTheme.standard()),
    ('high contrast', AppTheme.highContrast()),
  ]) {
    testWidgets('is accessible in the $name theme', (tester) async {
      final handle = tester.ensureSemantics();
      final map = app(hasAmy: true);
      // Tall, so that no row lies under the bar, where it cannot be read.
      await map.pump(tester, theme: theme, size: const Size(390, 1400));
      for (final step in [
        () => tester.openSection('Compare with friends'),
        () => _tap(tester, find.text('Add a friend')),
        () async {
          map.router.go(_alone);
          await tester.pumpAndSettle();
        },
      ]) {
        await step();
        await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
        await expectLater(tester, meetsGuideline(textContrastGuideline));
      }
      handle.dispose();
    });
  }

  for (final (name, locale, direction) in [
    ('Spanish', const Locale('es'), TextDirection.ltr),
    ('right to left', const Locale('en'), TextDirection.rtl),
  ]) {
    testWidgets('fits twice the text size in $name', (tester) async {
      final map = app(hasAmy: true);
      await map.pump(
        tester,
        locale: locale,
        textScale: 2,
        textDirection: direction,
        location: _alone,
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      map.router.go('/friends/new');
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      map.router.go('/');
      await tester.pumpAndSettle();
      final es = locale.languageCode == 'es';
      await tester.openSection(
        es ? 'Comparar con amigos' : 'Compare with friends',
        more: es ? 'Más' : 'More',
      );
      // The title fills a low drawer: the list comes with a swipe.
      for (var swipe = 0; swipe < 3; swipe++) {
        await tester.drag(find.byType(HomePanel), const Offset(0, -500));
        await tester.pumpAndSettle();
      }
      expect(find.text('Amy'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}
