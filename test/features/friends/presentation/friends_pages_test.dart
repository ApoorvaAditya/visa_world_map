import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/drawer_scaffold.dart';
import 'package:visa_world_map/design_system/grouped_list.dart';
import 'package:visa_world_map/features/friends/domain/entities/friend.dart';
import 'package:visa_world_map/features/friends/domain/failures/exchange_failure.dart';
import 'package:visa_world_map/features/friends/domain/failures/friends_failure.dart';
import 'package:visa_world_map/features/friends/presentation/pages/friend_form_page.dart';
import 'package:visa_world_map/features/friends/presentation/pages/friend_page.dart';
import 'package:visa_world_map/features/friends/presentation/widgets/comparison_sections.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/travel_documents/domain/failures/travel_documents_failure.dart';
import 'package:visa_world_map/features/travel_documents/presentation/bloc/travel_documents_bloc.dart';
import 'package:visa_world_map/features/visa_map/presentation/pages/country_panel.dart';
import 'package:visa_world_map/features/visa_map/presentation/pages/home_panel.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/more_tab.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/world_map.dart';
import 'package:visa_world_map/theme/app_theme.dart';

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
    await tester.openSection('Compare with a friend');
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

    expect(find.byType(FriendPage), findsOneWidget);
    expect(map.friendsStore.friends.all.single.name.value, 'Ben');
    expect(find.text('You and Ben: the harder way in'), findsOneWidget);
    // The same passport: nothing is only one's.
    expect(find.textContaining('Only you'), findsNothing);
    expect(find.textContaining('Both of you, '), findsOneWidget);

    // Back leads to the friends, not to the form.
    await _tap(
      tester,
      find.descendant(
        of: find.byType(DrawerCloseButton),
        matching: find.byType(IconButton),
      ),
    );
    expect(find.byType(FriendFormPage), findsNothing);
    expect(find.widgetWithText(GroupedRow, 'Ben'), findsOneWidget);
  });

  testWidgets('shows who can go where, and opens a country', (tester) async {
    final map = app(hasAmy: true);
    await map.pump(tester);
    final before = _lit(tester);
    await tester.openSection('Compare with a friend');
    await _tap(tester, find.text('Amy'));

    expect(find.byType(FriendPage), findsOneWidget);
    expect(find.byType(ComparisonSections), findsOneWidget);
    expect(find.text('Together'), findsOneWidget);
    expect(find.textContaining('Only you, '), findsOneWidget);
    await tester.scrollUntilVisible(
      find.textContaining('Only Amy, '),
      400,
      scrollable: find
          .descendant(
            of: find.byType(FriendPage),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    await tester.pumpAndSettle();
    // The globe shows the harder way in of the two.
    expect(_lit(tester), isNot(before));
    expect(find.text('You and Amy: the harder way in'), findsOneWidget);

    await _tap(tester, find.byType(ComparedRow).first);
    expect(find.byType(CountryPanel), findsOneWidget);
  });

  testWidgets('builds only the rows in sight', (tester) async {
    final map = app(hasAmy: true);
    await map.pump(tester, location: '/friends/${_amy.id.value}');
    await tester.pumpAndSettle();
    expect(find.byType(ComparedRow).evaluate().length, lessThan(30));
  });

  testWidgets('removes a friend after asking', (tester) async {
    final map = app(hasAmy: true);
    await map.pump(tester);
    await tester.openSection('Compare with a friend');
    await _tap(tester, find.text('Amy'));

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
    expect(find.byType(FriendPage), findsNothing);
    expect(map.friendsStore.friends.all, isEmpty);
    expect(find.text('No friends to compare with yet.'), findsOneWidget);
  });

  testWidgets('knows an address that names nobody', (tester) async {
    final map = app();
    await map.pump(tester, location: '/friends/nobody');
    await tester.pumpAndSettle();
    expect(find.text('This friend is no longer saved.'), findsOneWidget);
  });

  testWidgets('opens a country that is tapped on the globe', (tester) async {
    final map = app(hasAmy: true);
    await map.pump(tester, location: '/friends/${_amy.id.value}');
    await tester.pumpAndSettle();
    tester.widget<WorldMap>(find.byType(WorldMap)).onSelected(placeOf('MEX'));
    await tester.pumpAndSettle();
    expect(find.byType(CountryPanel), findsOneWidget);
  });

  testWidgets('leaves the map as it is for a friend who is not there', (
    tester,
  ) async {
    final map = app();
    await map.pump(tester, location: '/friends/${_amy.id.value}');
    await tester.pumpAndSettle();
    expect(find.text('This friend is no longer saved.'), findsOneWidget);
    expect(_lit(tester), isNotEmpty);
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
    (
      "the friend's passport has ended",
      _mine,
      passportOf('USA', expiry: '2020-01-01'),
      'Amy has no passport that is valid today.',
    ),
    (
      "the friend's passport has no rules",
      _mine,
      passportOf('FRA'),
      "The app has no rules for Amy's passport yet, so it can't compare.",
    ),
  ]) {
    testWidgets('says when $name', (tester) async {
      final amy = friendOf('Amy', [theirs]);
      final map = MapApp(right(data), documents: mine, friends: [amy]);
      await map.pump(tester, location: '/friends/${amy.id.value}');
      await tester.pumpAndSettle();
      expect(find.text(note), findsOneWidget);
      // Nothing that would claim they cannot go.
      expect(find.byType(ComparedRow), findsNothing);
      expect(find.text('Together'), findsNothing);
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
    await tester.enterText(
      _field('Their code'),
      'VISADO1.eyJkIjpbeyJrIjoicCIsImMiOiJJTkQiLCJpIjoiMjAyMy0wNS0wMiIsImUi'
      'OiIyMDMzLTA1LTAxIn1dfQ',
    );
    await tester.pumpAndSettle();
    await _tap(tester, _button('Save'));
    expect(find.byType(FriendFormPage), findsOneWidget);
    expect(
      find.text("Your friends couldn't be saved. Please try again."),
      findsOneWidget,
    );
  });

  testWidgets('does not share without documents, but shows the row', (
    tester,
  ) async {
    final map = app(documents: []);
    await map.pump(tester);
    await tester.openSection('Compare with a friend');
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
    await tester.openSection('Compare with a friend');
    await _tap(tester, find.text('Share my documents'));
    expect(map.sharer.shared, isEmpty);
  });

  testWidgets('says when sharing or saving fails', (tester) async {
    final map = app(hasAmy: true);
    map.sharer.failure = const Some(ExchangeFailure.sharing());
    map.friendsStore.readFailure = const Some(FriendsFailure.corruptedData());
    await map.pump(tester);
    await tester.openSection('Compare with a friend');
    expect(
      find.text(
        "Your saved friends couldn't be read. Adding one replaces them.",
      ),
      findsOneWidget,
    );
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
      tester.getCenter(find.text('Compare with a friend')).dy,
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
      await map.pump(tester, theme: theme);
      for (final step in [
        () => tester.openSection('Compare with a friend'),
        () => _tap(tester, find.text('Add a friend')),
        () async {
          map.router.go('/friends/${_amy.id.value}');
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
        location: '/friends/${_amy.id.value}',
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
        es ? 'Comparar con un amigo' : 'Compare with a friend',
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
