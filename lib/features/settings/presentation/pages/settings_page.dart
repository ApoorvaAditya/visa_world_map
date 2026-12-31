import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/adaptive_pop_up_button.dart';
import 'package:visa_world_map/design_system/app_icon.dart';
import 'package:visa_world_map/design_system/grouped_list.dart';
import 'package:visa_world_map/features/settings/domain/failures/settings_failure.dart';
import 'package:visa_world_map/features/settings/domain/value_objects/app_language.dart';
import 'package:visa_world_map/features/settings/domain/value_objects/haptics_preference.dart';
import 'package:visa_world_map/features/settings/domain/value_objects/locale_preference.dart';
import 'package:visa_world_map/features/settings/domain/value_objects/map_palette.dart';
import 'package:visa_world_map/features/settings/domain/value_objects/reminders_preference.dart';
import 'package:visa_world_map/features/settings/presentation/bloc/settings_bloc.dart';
import 'package:visa_world_map/features/settings/presentation/l10n/settings_presentation.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/access_status.dart';
import 'package:visa_world_map/features/visa_map/presentation/l10n/visa_map_presentation.dart';
import 'package:visa_world_map/features/visa_map/presentation/routes/map_route.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/map_colors.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// Map colours, language, vibration, reminders and the way to where the data
/// comes from. Uses the app-wide [SettingsBloc] provided above `MaterialApp`.
class SettingsPage extends StatelessWidget {
  /// Creates the settings page.
  const new({super.key});

  @override
  Widget build(BuildContext context) =>
      BlocConsumer<SettingsBloc, SettingsState>(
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
        builder: (context, state) => GroupedPage(
          title: context.l10n.settingsTitle,
          children: switch (state) {
            SettingsInitial() => const [],
            SettingsReady(:final settings) => [
              _Colors(chosen: settings.palette),
              _Language(chosen: settings.locale),
              if (_isPhone(context)) _Haptics(chosen: settings.haptics),
              if (_canRemind(context)) _Reminders(chosen: settings.reminders),
              const _About(),
            ],
          },
        ),
      );
}

bool _isPhone(BuildContext context) =>
    !kIsWeb &&
    const {
      TargetPlatform.iOS,
      TargetPlatform.android,
    }.contains(Theme.of(context).platform);

/// Where the system shows a notification on a later day.
bool _canRemind(BuildContext context) =>
    _isPhone(context) ||
    (!kIsWeb && Theme.of(context).platform == TargetPlatform.macOS);

/// The failure of the last operation, if the state carries one.
Option<SettingsFailure> _failureOf(SettingsState state) => switch (state) {
  SettingsReady(:final failure) => failure,
  SettingsInitial() => const None(),
};

class _Colors extends StatelessWidget {
  const new({required this.chosen});

  final MapPalette chosen;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return GroupedSection(
      header: l10n.settingsColorsSection,
      footer: l10n.settingsColorsHint,
      children: [
        for (final palette in MapPalette.values)
          GroupedRow.choice(
            title: Text(palette.label(l10n)),
            subtitle: _PaletteSample(palette.colors),
            isChosen: palette == chosen,
            onTap: () => context.read<SettingsBloc>().add(
              SettingsEvent.paletteChanged(palette),
            ),
          ),
      ],
    );
  }
}

class _Language extends StatelessWidget {
  const new({required this.chosen});

  final LocalePreference chosen;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return GroupedSection(
      children: [
        _PopUpRow<LocalePreference>(
          title: l10n.settingsLanguageSection,
          selected: chosen,
          options: [
            (
              value: const LocalePreference.system(),
              label: l10n.settingsLanguageSystem,
              locale: null,
            ),
            // One per shipped translation, named in itself.
            for (final language in AppLanguage.values)
              (
                value: LocalePreference.language(language),
                label: lookupAppLocalizations(language.locale).languageName,
                locale: language.locale,
              ),
          ],
          onChanged: (locale) => context.read<SettingsBloc>().add(
            SettingsEvent.localeChanged(locale),
          ),
        ),
      ],
    );
  }
}

/// Only on phones: nothing else the app runs on vibrates.
class _Haptics extends StatelessWidget {
  const new({required this.chosen});

  final HapticsPreference chosen;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return GroupedSection(
      children: [
        _PopUpRow<HapticsPreference>(
          title: l10n.settingsHapticsSection,
          selected: chosen,
          options: [
            for (final haptics in HapticsPreference.values)
              (value: haptics, label: haptics.label(l10n), locale: null),
          ],
          onChanged: (haptics) => context.read<SettingsBloc>().add(
            SettingsEvent.hapticsChanged(haptics),
          ),
        ),
      ],
    );
  }
}

class _Reminders extends StatelessWidget {
  const new({required this.chosen});

  final RemindersPreference chosen;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return GroupedSection(
      footer: l10n.settingsRemindersHint,
      children: [
        GroupedRow.toggle(
          title: Text(l10n.settingsReminders),
          isOn: chosen == RemindersPreference.on,
          onChanged: (isOn) => context.read<SettingsBloc>().add(
            SettingsEvent.remindersChanged(
              isOn ? RemindersPreference.on : RemindersPreference.off,
            ),
          ),
        ),
      ],
    );
  }
}

/// A row named [title] with a button that opens the [options].
class _PopUpRow<T> extends StatelessWidget {
  const new({
    required this.title,
    required this.selected,
    required this.options,
    required this.onChanged,
  });

  final String title;
  final T selected;
  final List<PopUpOption<T>> options;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.symmetric(horizontal: context.spacing.md),
    child: ConstrainedBox(
      constraints: BoxConstraints(minHeight: context.sizes.row),
      // Large text puts the choice below its name.
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        runAlignment: WrapAlignment.center,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: context.spacing.md,
        children: [
          // The button says it too.
          ExcludeSemantics(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: context.spacing.smPlus),
              child: Text(title, style: context.textTheme.bodyLarge),
            ),
          ),
          AdaptivePopUpButton<T>(
            semanticLabel: title,
            selected: selected,
            options: options,
            onChanged: onChanged,
          ),
        ],
      ),
    ),
  );
}

/// Leads to where the data comes from.
class _About extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => GroupedSection(
    children: [
      GroupedRow(
        title: Text(context.l10n.aboutSection),
        trailing: Icon(AppIcons.forward.of(context)),
        onTap: () => const AboutDataRoute().push<void>(context),
      ),
    ],
  );
}

/// The colours from easy to hard, as they follow each other on the home
/// screen.
class _PaletteSample extends StatelessWidget {
  const new(this.colors);

  final MapColors colors;

  @override
  Widget build(BuildContext context) {
    final tokens = context.mapTokens;
    return Padding(
      padding: EdgeInsets.only(
        top: tokens.aboveCapitals,
        // The bar has no empty space of its own above its capitals, so it gets
        // as much below to look evenly placed in the row.
        bottom: MediaQuery.textScalerOf(context).scale(tokens.aboveCapitals),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(tokens.paletteBarHeight / 2),
        child: SizedBox(
          height: tokens.paletteBarHeight,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: context.spacing.xxs,
            children: [
              for (final status in AccessStatus.shown)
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
}
