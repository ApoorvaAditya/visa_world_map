import 'package:flutter/rendering.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/app_icon.dart';
import 'package:visa_world_map/design_system/glass.dart';
import 'package:visa_world_map/features/places/presentation/l10n/place_names.dart';
import 'package:visa_world_map/features/places/presentation/widgets/place_flag.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_date.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/map_view.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_catalog.dart';
import 'package:visa_world_map/features/visa_map/domain/services/document_impact.dart';
import 'package:visa_world_map/features/visa_map/presentation/l10n/visa_map_presentation.dart';
import 'package:visa_world_map/features/visa_map/presentation/routes/map_route.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/document_icon.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/passport_button.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/map_colors.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// The user's passports, visas and permits, in two stacks like cards in a
/// wallet: those that count, and below them those that have expired. The
/// most important card of each stack lies in front. A sliver.
class DocumentsTab extends StatelessWidget {
  /// Creates the tab.
  const new({required this.view, super.key});

  /// What the map shows.
  final MapView view;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final hasPassport = view.documents.any((d) => d is Passport);
    final ordered = view.documents.inOrder;
    final expired = [
      for (final document in ordered)
        if (document.hasExpiredOn(view.today)) document,
    ];
    final valid = [
      for (final document in ordered)
        if (!document.hasExpiredOn(view.today)) document,
    ];
    return SliverPadding(
      padding: EdgeInsets.symmetric(horizontal: context.spacing.md),
      sliver: SliverList.list(
        children: [
          if (view.documents.isEmpty)
            Padding(
              padding: EdgeInsets.only(bottom: context.spacing.md),
              child: Text(l10n.documentsEmpty, textAlign: TextAlign.center),
            ),
          if (valid.isNotEmpty)
            _Stack(title: l10n.documentsValid, documents: valid, view: view),
          if (expired.isNotEmpty)
            _Stack(
              title: l10n.documentsExpired,
              documents: expired,
              view: view,
            ),
          if (!hasPassport) PassportButton(view: view),
        ],
      ),
    );
  }
}

/// A title, and the [documents] stacked: the first in front, the others
/// peeking out above it.
class _Stack extends StatelessWidget {
  const new({required this.title, required this.documents, required this.view});

  final String title;

  /// Not empty.
  final List<TravelDocument> documents;
  final MapView view;

  @override
  Widget build(BuildContext context) {
    final caption = context.textTheme.titleMedium?.copyWith(
      color: context.colorScheme.onSurfaceVariant,
    );
    return Padding(
      padding: EdgeInsets.only(bottom: context.spacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(
              context.spacing.sm,
              0,
              context.spacing.sm,
              context.spacing.sm,
            ),
            child: Semantics(
              header: true,
              child: Row(
                children: [
                  Expanded(child: Text(title, style: caption)),
                  Text(context.l10n.number(documents.length), style: caption),
                ],
              ),
            ),
          ),
          for (final document in documents.skip(1))
            _Tucked(
              by: context.mapTokens.tuckedCard,
              child: _Peek(
                document: document,
                catalog: view.catalog,
                today: view.today,
                room: context.mapTokens.tuckedCard,
              ),
            ),
          DocumentCard(
            document: documents.first,
            catalog: view.catalog,
            today: view.today,
            opened: _openedBy(documents.first),
          ),
        ],
      ),
    );
  }

  /// How many places an expired [document] opened on its last day.
  Option<int> _openedBy(TravelDocument document) =>
      documentImpact(view, document.id).flatMap(
        (impact) => switch (impact) {
          ImpactInPast(:final changes) => Some(
            changes.where((change) => change.isOpening).length,
          ),
          ImpactOnEverything() || ImpactOnPlaces() => const None(),
        },
      );
}

/// Lays [child] out [by] pixels shorter than it is, so that what comes next
/// covers its bottom.
class _Tucked extends SingleChildRenderObjectWidget {
  const new({required this.by, required super.child});

  /// How much of the card the next one covers.
  final double by;

  @override
  RenderObject createRenderObject(BuildContext context) => _RenderTucked(by);

  @override
  void updateRenderObject(BuildContext context, _RenderTucked renderObject) =>
      renderObject
        ..by = by
        ..markNeedsLayout();
}

class _RenderTucked extends RenderProxyBox {
  new(this.by);

  /// How much of the card the next one covers.
  double by;

  @override
  void performLayout() {
    final child = this.child!
      ..layout(constraints.loosen(), parentUsesSize: true);
    size = constraints.constrain(
      Size(
        child.size.width,
        (child.size.height - by).clamp(0, double.infinity),
      ),
    );
  }
}

/// How much of it is left.
extension on TravelDocument {
  /// From 1 down to 0 on [today]; `null` when it never ends.
  double? shareLeftOn(CalendarDate today) => switch (this) {
    Passport(:final validity) ||
    Visa(:final validity) ||
    ResidencePermit(:final validity) => validity.shareLeftOn(today),
    PermanentResidence() => null,
  };
}

/// The colour of a ring with [share] left.
Color _ringColor(BuildContext context, double share) => switch (share) {
  <= 0.10 => MapColors.almostExpired,
  < 0.25 => MapColors.expiring,
  _ => context.colorScheme.primary,
};

/// The top edge of a card in the stack, behind the one in front.
class _Peek extends StatelessWidget {
  const new({
    required this.document,
    required this.catalog,
    required this.today,
    required this.room,
  });

  final TravelDocument document;
  final VisaCatalog catalog;
  final CalendarDate today;

  /// What the next card covers at the bottom.
  final double room;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = context.colorScheme;
    final flag = catalog.places[document.issuer];
    final share = document.shareLeftOn(today);
    final style = context.textTheme.bodyMedium?.copyWith(
      color: scheme.onSurfaceVariant,
      fontFeatures: const [FontFeature.tabularFigures()],
    );
    final trailing = switch ((document.expiry, share)) {
      (Some(value: final last), _) when last.isBefore(today) => Text(
        l10n.documentEnded(document.kind(l10n), last.label(l10n)),
        style: style,
        textAlign: TextAlign.end,
      ),
      (Some(value: final last), final share?) => Row(
        mainAxisSize: MainAxisSize.min,
        spacing: context.spacing.sm,
        children: [
          Flexible(
            child: Text(
              today.timeUntil(last).left(l10n),
              semanticsLabel: today.timeUntil(last).leftInWords(l10n),
              style: style?.copyWith(
                fontWeight: FontWeight.w600,
                color: share < 0.25 ? scheme.error : scheme.onSurface,
              ),
              textAlign: TextAlign.end,
            ),
          ),
          _Ring(share: share),
        ],
      ),
      _ => Text(l10n.noExpiry, style: style, textAlign: TextAlign.end),
    };
    return _Face(
      onTap: () => _open(context, document),
      color: scheme.surfaceContainer,
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          context.spacing.md + 4,
          context.spacing.md,
          context.spacing.md + 4,
          context.spacing.md + room,
        ),
        child: Row(
          spacing: context.spacing.md,
          children: [
            if (flag != null)
              PlaceFlag(flag, size: context.mapTokens.flagSmall),
            Expanded(
              child: Text(
                context.placeNames.nameOf(document.issuer).toUpperCase(),
                style: context.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  letterSpacing: context.mapTokens.capsTracking,
                ),
                semanticsLabel:
                    '${context.placeNames.nameOf(document.issuer)}, '
                    '${document.kind(l10n)}',
              ),
            ),
            Flexible(child: trailing),
          ],
        ),
      ),
    );
  }
}

/// The card in front of a stack.
class DocumentCard extends StatelessWidget {
  /// Creates the card.
  const new({
    required this.document,
    required this.catalog,
    required this.today,
    this.opened = const None(),
    super.key,
  });

  /// The document.
  final TravelDocument document;

  /// Knows its country, and whether there are rules for it.
  final VisaCatalog catalog;

  /// The first day that counts.
  final CalendarDate today;

  /// How many places it opened on its last day, once it has expired.
  final Option<int> opened;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = context.colorScheme;
    final flag = catalog.places[document.issuer];
    final share = document.shareLeftOn(today);
    final hasExpired = document.hasExpiredOn(today);
    // Only a passport can lack rules.
    final hasRules = switch (document) {
      Passport() => catalog.passports.containsKey(document.issuer),
      Visa() || ResidencePermit() || PermanentResidence() => true,
    };
    final small = context.textTheme.bodyMedium?.copyWith(
      fontFeatures: const [FontFeature.tabularFigures()],
    );
    return _Face(
      onTap: () => _open(context, document),
      color: hasExpired ? scheme.surfaceContainer : scheme.surfaceContainerHigh,
      gradient: hasExpired
          ? null
          : LinearGradient(
              begin: AlignmentDirectional.topStart,
              end: AlignmentDirectional.bottomEnd,
              colors: [
                scheme.surfaceContainerHighest,
                scheme.surfaceContainerHigh,
              ],
            ),
      child: Padding(
        padding: EdgeInsets.all(context.spacing.md + 4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (flag != null)
                  PlaceFlag(flag, size: context.mapTokens.flagHero),
                const Spacer(),
                switch ((hasExpired, share)) {
                  (true, _) => _Ring(
                    share: 0,
                    isLarge: true,
                    child: Icon(
                      AppIcons.close.of(context),
                      size: context.sizes.iconSm,
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                  (false, final share?) => _Ring(
                    share: share,
                    isLarge: true,
                    child: DocumentIcon(document),
                  ),
                  (false, null) => DocumentIcon(document),
                },
              ],
            ),
            SizedBox(height: context.spacing.sm),
            Text(
              context.placeNames.nameOf(document.issuer),
              style: context.textTheme.bodyLarge?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
            Text(
              document.kind(l10n).toUpperCase(),
              semanticsLabel: document.kind(l10n),
              style: context.textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.w800,
                letterSpacing: context.mapTokens.headlineCapsTracking,
              ),
            ),
            if ([?document.detail(l10n), if (!hasRules) l10n.passportNoData]
                case final details when details.isNotEmpty)
              Text(
                details.join(', '),
                style: context.textTheme.bodyMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
            SizedBox(height: context.spacing.sm),
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              spacing: context.spacing.sm,
              runSpacing: context.spacing.xs,
              children: switch (document.expiry) {
                None() => [Text(l10n.noExpiry, style: small)],
                Some(value: final last) when hasExpired => [
                  Text(
                    l10n.expiredOn(last.label(l10n)),
                    style: small?.copyWith(
                      color: scheme.error,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (opened case Some(value: final count) when count > 0)
                    Text(
                      l10n.impactOpened(count),
                      style: small?.copyWith(color: scheme.onSurfaceVariant),
                    ),
                ],
                Some(value: final last) => [
                  Text(l10n.validUntil(last.label(l10n)), style: small),
                  Text(
                    today.timeUntil(last).left(l10n),
                    semanticsLabel: today.timeUntil(last).leftInWords(l10n),
                    style: small?.copyWith(fontWeight: FontWeight.w700),
                  ),
                ],
              },
            ),
          ],
        ),
      ),
    );
  }
}

/// Opens the page of [document], with the globe in sight.
void _open(BuildContext context, TravelDocument document) {
  uncoverGlobe(context);
  DocumentRoute(id: document.id.value).push<void>(context).ignore();
}

/// The face of a card, which opens its page.
class _Face extends StatelessWidget {
  const new({
    required this.onTap,
    required this.color,
    required this.child,
    this.gradient,
  });

  final VoidCallback onTap;
  final Color color;
  final Gradient? gradient;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final shape = RoundedSuperellipseBorder(
      borderRadius: BorderRadius.circular(context.mapTokens.roundedCard),
      side: BorderSide(color: context.colorScheme.outlineVariant),
    );
    return MergeSemantics(
      child: Semantics(
        button: true,
        child: Material(
          color: color,
          shape: shape,
          elevation: context.mapTokens.documentElevation,
          shadowColor: context.colorScheme.shadow,
          clipBehavior: Clip.antiAlias,
          child: Ink(
            decoration: ShapeDecoration(gradient: gradient, shape: shape),
            child: InkWell(onTap: onTap, child: child),
          ),
        ),
      ),
    );
  }
}

/// How much of a document is left, as a ring.
class _Ring extends StatelessWidget {
  const new({required this.share, this.isLarge = false, this.child});

  final double share;

  /// Around a picture on the front card, rather than next to a date.
  final bool isLarge;

  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final tokens = context.mapTokens;
    final size = isLarge ? tokens.ringLarge : tokens.ringSmall;
    return ExcludeSemantics(
      child: SizedBox.square(
        dimension: size,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Positioned.fill(
              child: CircularProgressIndicator(
                // The last days stay visible, not a dot.
                value: share == 0 ? 0 : share.clamp(0.04, 1),
                strokeWidth: isLarge
                    ? tokens.ringStrokeLarge
                    : tokens.ringStroke,
                backgroundColor: context.colorScheme.onSurface.withValues(
                  alpha: tokens.ringTrackOpacity,
                ),
                color: _ringColor(context, share),
              ),
            ),
            ?child,
          ],
        ),
      ),
    );
  }
}
