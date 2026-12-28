import 'package:fpdart/fpdart.dart' hide State;
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/features/places/domain/entities/place.dart';
import 'package:visa_world_map/features/places/presentation/l10n/place_names.dart';
import 'package:visa_world_map/features/places/presentation/widgets/place_flag.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_date.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/timeline_entry.dart';
import 'package:visa_world_map/features/visa_map/presentation/l10n/visa_map_presentation.dart';
import 'package:visa_world_map/features/visa_map/presentation/routes/map_route.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/status_mark.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// A number that is large enough to read down a list, with what it counts
/// below it.
class LeadingNumber extends StatelessWidget {
  /// Creates the number.
  const new(
    this.value, {
    required this.caption,
    required this.semanticLabel,
    super.key,
  });

  /// The number.
  final int value;

  /// What it counts.
  final String caption;

  /// Both in one phrase, for screen readers.
  final String semanticLabel;

  @override
  Widget build(BuildContext context) => Semantics(
    label: semanticLabel,
    excludeSemantics: true,
    child: ConstrainedBox(
      constraints: const BoxConstraints(minWidth: 56),
      child: Column(
        crossAxisAlignment: context.hasLargeText
            ? CrossAxisAlignment.start
            : CrossAxisAlignment.center,
        children: [
          Text(
            context.l10n.number(value),
            style: context.textTheme.headlineMedium?.copyWith(
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
          Text(
            caption,
            style: context.textTheme.bodySmall?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    ),
  );
}

/// How long it is until something happens, as a [LeadingNumber] in the unit
/// that suits it.
class LeadingTime extends StatelessWidget {
  /// Creates the number.
  const new(this.time, {super.key});

  /// The time until then.
  final TimeLeft time;

  @override
  Widget build(BuildContext context) {
    final (:number, :unit, :label) = time.countdown(context.l10n);
    return LeadingNumber(number, caption: unit, semanticLabel: label);
  }
}

/// Shows the rest of a list, and hides it again.
class ShowAllButton extends StatelessWidget {
  /// Creates the button.
  const new({required this.count, required this.showAll, super.key});

  /// How many there are in all.
  final int count;

  /// Whether all of them are shown.
  final ValueNotifier<bool> showAll;

  @override
  Widget build(BuildContext context) => Align(
    alignment: AlignmentDirectional.centerStart,
    child: TextButton(
      // In line with the text above it.
      style: TextButton.styleFrom(
        padding: const EdgeInsetsDirectional.only(end: 12),
      ),
      onPressed: () => showAll.value = !showAll.value,
      child: Text(
        showAll.value ? context.l10n.showLess : context.l10n.showAll(count),
      ),
    ),
  );
}

/// Puts changes in the order of the names in the user's language.
extension SortedChanges on PlaceNames {
  /// [changes] by name.
  List<PlaceChange> sortedChanges(Iterable<PlaceChange> changes) {
    final byPlace = {for (final change in changes) change.place: change};
    return [for (final code in sorted(byPlace.keys)) ?byPlace[code]];
  }
}

/// A place whose access changes. Opens the place.
class PlaceChangeRow extends StatelessWidget {
  /// Creates the row.
  const new({
    required this.place,
    required this.change,
    this.reason = const None(),
    super.key,
  });

  /// Which place.
  final Place place;

  /// What changes.
  final PlaceChange change;

  /// Why, when that is worth saying.
  final Option<TimelineCause> reason;

  @override
  Widget build(BuildContext context) => MergeSemantics(
    child: InkWell(
      onTap: () => CountryRoute(code: place.code.value).go(context),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 52),
        child: Row(
          spacing: context.spacing.md,
          children: [
            PlaceFlag(place, size: 22),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.placeNames.nameOf(place.code),
                    style: context.textTheme.titleMedium,
                  ),
                  StatusChange(before: change.before, after: change.after),
                  if (reason case Some(value: final reason))
                    Text(
                      reason.label(context.l10n, context.placeNames),
                      style: context.textTheme.bodySmall?.copyWith(
                        color: context.colorScheme.onSurfaceVariant,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
