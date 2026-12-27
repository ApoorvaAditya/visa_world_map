import 'package:app_responsive/app_responsive.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/features/settings/domain/entities/app_settings.dart';
import 'package:visa_world_map/features/settings/domain/failures/settings_failure.dart';
import 'package:visa_world_map/features/settings/domain/value_objects/app_language.dart';
import 'package:visa_world_map/features/settings/domain/value_objects/locale_preference.dart';
import 'package:visa_world_map/features/settings/domain/value_objects/map_palette.dart';
import 'package:visa_world_map/features/settings/presentation/bloc/settings_bloc.dart';
import 'package:visa_world_map/features/settings/presentation/l10n/settings_presentation.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/access_status.dart';
import 'package:visa_world_map/features/visa_map/presentation/l10n/visa_map_presentation.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/about_data.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/map_colors.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// Map colours, language and where the data comes from. Uses the app-wide
/// [SettingsBloc] provided above `MaterialApp`.
class SettingsPage extends StatelessWidget {
  /// Creates the settings page.
  const new({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(context.l10n.settingsTitle)),
    body: ConstrainedContent(
      child: BlocConsumer<SettingsBloc, SettingsState>(
        listenWhen: (previous, current) =>
            previous != current && _failureOf(current).isSome(),
        listener: (context, state) {
          final failure = _failureOf(state).toNullable();
          if (failure == null) return;
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(content: Text(failure.message(context.l10n))),
            );
        },
        builder: (context, state) => switch (state) {
          SettingsInitial() => const SizedBox.shrink(),
          SettingsReady(:final settings) => _SettingsList(settings: settings),
        },
      ),
    ),
  );
}

/// The failure of the last operation, if the state carries one.
Option<SettingsFailure> _failureOf(SettingsState state) => switch (state) {
  SettingsReady(:final failure) => failure,
  SettingsInitial() => const None(),
};

class _SettingsList extends StatelessWidget {
  const new({required this.settings});

  final AppSettings settings;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final bloc = context.read<SettingsBloc>();
    return SafeArea(
      child: ListView(
        padding: EdgeInsets.symmetric(vertical: context.spacing.sm),
        children: [
          _SectionHeader(l10n.settingsColorsSection),
          RadioGroup<MapPalette>(
            groupValue: settings.palette,
            onChanged: (palette) => palette == null
                ? null
                : bloc.add(SettingsEvent.paletteChanged(palette)),
            child: Column(
              children: [
                for (final palette in MapPalette.values)
                  RadioListTile<MapPalette>(
                    value: palette,
                    title: Text(palette.label(l10n)),
                    subtitle: _PaletteSample(palette.colors),
                  ),
              ],
            ),
          ),
          const Divider(),
          _SectionHeader(l10n.settingsLanguageSection),
          RadioGroup<LocalePreference>(
            groupValue: settings.locale,
            onChanged: (locale) => locale == null
                ? null
                : bloc.add(SettingsEvent.localeChanged(locale)),
            child: Column(
              children: [
                RadioListTile<LocalePreference>(
                  value: const LocalePreference.system(),
                  title: Text(l10n.settingsLanguageSystem),
                ),
                // One option per shipped translation, named in itself.
                for (final language in AppLanguage.values)
                  RadioListTile<LocalePreference>(
                    value: LocalePreference.language(language),
                    title: _LanguageName(language.locale),
                  ),
              ],
            ),
          ),
          const Divider(),
          _SectionHeader(l10n.aboutSection),
          const AboutData(),
        ],
      ),
    );
  }
}

/// The colours from easy to hard, as they follow each other on the home
/// screen.
class _PaletteSample extends StatelessWidget {
  const new(this.colors);

  final MapColors colors;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.only(top: context.spacing.xs),
    child: ClipRRect(
      borderRadius: BorderRadius.circular(5),
      child: SizedBox(
        height: 10,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 2,
          children: [
            for (final status in [AccessStatus.covered, ...AccessStatus.groups])
              Expanded(
                child: ColoredBox(
                  color:
                      status.colorIn(colors) ??
                      context.colorScheme.surfaceContainerHighest,
                ),
              ),
          ],
        ),
      ),
    ),
  );
}

/// A language's name written in that language, tagged with its locale so
/// screen readers pronounce it correctly.
class _LanguageName extends StatelessWidget {
  const new(this.locale);

  final Locale locale;

  @override
  Widget build(BuildContext context) =>
      Text(lookupAppLocalizations(locale).languageName, locale: locale);
}

class _SectionHeader extends StatelessWidget {
  const new(this.title);

  final String title;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsetsDirectional.fromSTEB(
      context.spacing.md,
      context.spacing.md,
      context.spacing.md,
      context.spacing.xs,
    ),
    child: Semantics(
      header: true,
      child: Text(
        title,
        style: context.textTheme.titleSmall?.copyWith(
          color: context.colorScheme.primary,
        ),
      ),
    ),
  );
}
