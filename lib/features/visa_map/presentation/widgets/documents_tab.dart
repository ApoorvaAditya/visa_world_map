import 'package:fpdart/fpdart.dart' hide State;
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/ticket_border.dart';
import 'package:visa_world_map/features/places/domain/entities/place.dart';
import 'package:visa_world_map/features/places/presentation/l10n/place_names.dart';
import 'package:visa_world_map/features/places/presentation/widgets/place_flag.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_date.dart';
import 'package:visa_world_map/features/visa_map/presentation/bloc/visa_map_bloc.dart';
import 'package:visa_world_map/features/visa_map/presentation/l10n/visa_map_presentation.dart';
import 'package:visa_world_map/features/visa_map/presentation/pages/home_panel.dart';
import 'package:visa_world_map/features/visa_map/presentation/routes/map_route.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/map_colors.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// The user's passports, visas and permits. A sliver.
class DocumentsTab extends StatelessWidget {
  /// Creates the tab.
  const new({required this.state, super.key});

  /// What the map shows.
  final VisaMapReady state;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final hasPassport = state.documents.any((d) => d is Passport);
    return SliverPadding(
      padding: EdgeInsets.symmetric(horizontal: context.spacing.md),
      sliver: SliverList.list(
        children: [
          if (state.documents.isEmpty)
            Padding(
              padding: EdgeInsets.only(bottom: context.spacing.md),
              child: Text(l10n.documentsEmpty, textAlign: TextAlign.center),
            ),
          for (final document in state.documents)
            Padding(
              padding: EdgeInsets.only(bottom: context.spacing.md),
              child: DocumentCard(
                document: document,
                issuer: state.catalog.places[document.issuer],
                today: state.today,
                hasRules: switch (document) {
                  Passport() => state.catalog.passports.containsKey(
                    document.issuer,
                  ),
                  Visa() || ResidencePermit() => true,
                },
              ),
            ),
          if (!hasPassport) const Center(child: AddPassportButton()),
        ],
      ),
    );
  }
}

/// A document that looks like a boarding pass. The stub says how much time
/// is left.
class DocumentCard extends StatelessWidget {
  /// Creates the card.
  const new({
    required this.document,
    required this.issuer,
    required this.today,
    required this.hasRules,
    super.key,
  });

  /// With this many days left, a document needs attention.
  static const int soon = 90;

  static const double _stubHeight = 44;

  /// The document.
  final TravelDocument document;

  /// The country it is from, when known.
  final Place? issuer;

  /// The first day that counts.
  final CalendarDate today;

  /// Whether the app has visa rules for it. Only a passport can lack them.
  final bool hasRules;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = context.colorScheme;
    final expired = !document.isValidOn(today);
    // The stub grows with the text, so the notches stay on its edge.
    // Large text takes a line more.
    final stubHeight = MediaQuery.textScalerOf(context)
        .scale(context.hasLargeText ? _stubHeight * 1.5 : _stubHeight);
    final flag = issuer;
    return Material(
      color: scheme.surfaceContainerHigh,
      shape: TicketBorder(stubHeight: stubHeight),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () =>
            EditDocumentRoute(id: document.id.value).push<void>(context),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: EdgeInsets.all(context.spacing.md),
              child: Row(
                spacing: context.spacing.md,
                children: [
                  if (flag != null) PlaceFlag(flag, size: 36),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          context.placeNames.nameOf(document.issuer),
                          style: context.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          [
                            document.kind(l10n),
                            ?document.detail(l10n),
                            if (!hasRules) l10n.passportNoData,
                          ].join(', '),
                          style: context.textTheme.bodyMedium?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    document.icon.of(context),
                    color: scheme.onSurfaceVariant,
                  ),
                ],
              ),
            ),
            ColoredBox(
              color: scheme.surfaceContainerHighest,
              child: SizedBox(
                height: stubHeight,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: context.spacing.md),
                  child: _TimeLeft(
                    document: document,
                    today: today,
                    expired: expired,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TimeLeft extends StatelessWidget {
  const new({
    required this.document,
    required this.today,
    required this.expired,
  });

  final TravelDocument document;
  final CalendarDate today;
  final bool expired;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final style = context.textTheme.bodyMedium?.copyWith(
      fontFeatures: const [FontFeature.tabularFigures()],
    );
    switch (document.expiry) {
      case None():
        return Align(
          alignment: AlignmentDirectional.centerStart,
          child: Text(switch (document) {
            ResidencePermit(duration: PermitDuration.permanent) =>
              l10n.noExpiry,
            Passport() || Visa() || ResidencePermit() => l10n.addExpiry,
          }, style: style),
        );
      case Some(value: final expiry):
        final date = expiry.label(l10n);
        final days = today.daysUntil(expiry);
        if (expired) {
          return Align(
            alignment: AlignmentDirectional.centerStart,
            child: Text(
              l10n.expiredOn(date),
              style: style?.copyWith(
                color: context.colorScheme.error,
                fontWeight: FontWeight.w600,
              ),
            ),
          );
        }
        final until = Text(
          l10n.validUntil(date),
          style: style,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        );
        final left = Text(
          l10n.daysLeft(days),
          style: style?.copyWith(fontWeight: FontWeight.w600),
          maxLines: 1,
        );
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: context.spacing.xs,
          children: [
            if (context.hasLargeText) ...[
              Flexible(child: until),
              Flexible(child: left),
            ] else
              Row(
                spacing: context.spacing.sm,
                children: [
                  Expanded(child: until),
                  left,
                ],
              ),
            // Full with a year or more to go.
            ExcludeSemantics(
              child: LinearProgressIndicator(
                value: (days / 365).clamp(0, 1),
                borderRadius: BorderRadius.circular(2),
                backgroundColor: context.colorScheme.outlineVariant,
                color: days < DocumentCard.soon
                    ? MapColors.expiring
                    : context.colorScheme.primary,
              ),
            ),
          ],
        );
    }
  }
}
