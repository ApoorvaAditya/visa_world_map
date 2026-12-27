import 'package:alchemist/alchemist.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/features/settings/domain/entities/app_settings.dart';
import 'package:visa_world_map/features/settings/domain/value_objects/theme_preference.dart';
import 'package:visa_world_map/features/settings/presentation/bloc/settings_bloc.dart';
import 'package:visa_world_map/features/settings/presentation/pages/settings_page.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_map_data.dart';
import 'package:visa_world_map/theme/app_theme.dart';

import '../../../../helpers/golden.dart';
import '../../../../helpers/map_app.dart';
import '../../../../helpers/visa_data.dart';
import '../../helpers.dart';

class _MockSettingsBloc extends MockBloc<SettingsEvent, SettingsState>
    implements SettingsBloc;

Widget _page(
  VisaMapData data,
  AppSettings settings, {
  ThemeData? theme,
  TextDirection textDirection = TextDirection.ltr,
}) {
  final bloc = _MockSettingsBloc();
  whenListen(
    bloc,
    const Stream<SettingsState>.empty(),
    initialState: SettingsState.ready(settings),
  );
  return goldenScreen(
    withMapData(
      data,
      child: BlocProvider<SettingsBloc>.value(
        value: bloc,
        child: const SettingsPage(),
      ),
    ),
    theme: theme,
    textDirection: textDirection,
  );
}

Future<void> main() async {
  final data = await shippedData();
  await goldenTest(
    'SettingsPage',
    fileName: 'settings_page',
    builder: () => GoldenTestGroup(
      columns: 2,
      children: [
        GoldenTestScenario(
          name: 'defaults / light',
          child: _page(data, AppSettings.defaults),
        ),
        GoldenTestScenario.withTextScaleFactor(
          name: 'defaults / 2x text',
          textScaler: const TextScaler.linear(2),
          child: _page(data, AppSettings.defaults),
        ),
        GoldenTestScenario(
          name: 'defaults / right to left',
          child: _page(
            data,
            AppSettings.defaults,
            textDirection: TextDirection.rtl,
          ),
        ),
        GoldenTestScenario(
          name: 'dark + Español / dark',
          child: _page(
            data,
            AppSettings(theme: ThemePreference.dark, locale: languageOf('es')),
            theme: AppTheme.dark(),
          ),
        ),
      ],
    ),
  );
}
