import 'package:app_url/app_url.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/open_link.dart';

import '../../../../helpers/fixtures.dart';
import '../../../../helpers/map_app.dart';
import '../../../../helpers/pump_app.dart';

void main() {
  final url = httpUrlOf('https://example.com/rules');

  Future<void> tapLink(
    WidgetTester tester,
    Either<LaunchFailure, Unit> result,
  ) async {
    final links = MockUrlService();
    when(() => links.openWebLink(url)).thenAnswer((_) async => result);
    await tester.pumpApp(
      RepositoryProvider<UrlService>.value(
        value: links,
        child: Scaffold(
          body: Builder(
            builder: (context) => TextButton(
              onPressed: () => openLink(context, url),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    verify(() => links.openWebLink(url)).called(1);
  }

  testWidgets('is silent when it works', (tester) async {
    await tapLink(tester, right(unit));
    expect(find.byType(SnackBar), findsNothing);
  });

  testWidgets('says when it does not', (tester) async {
    await tapLink(tester, left(const LaunchFailure.cannotOpen()));
    expect(find.text("The link couldn't be opened."), findsOneWidget);
  });
}
