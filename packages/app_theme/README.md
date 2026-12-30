# app_theme

The design tokens of the app and of every package that draws widgets: gaps,
radii, icon and control sizes, line widths, opacities, durations and layout
widths, as `ThemeExtension`s (ADR 0028).

Not optional: the app and `app_responsive` depend on it. 100% test
coverage is enforced by `tool/check_packages.dart`.

## Use

```dart
import 'package:app_theme/app_theme.dart';

Padding(
  padding: EdgeInsets.all(context.spacing.md),
  child: Icon(icon, size: context.sizes.iconMd),
);
```

| Read with | Type | Tokens |
|-----------|------|--------|
| `context.spacing` | `AppSpacing` | `xxs` 2, `xs` 4, `sm` 8, `smPlus` 12, `md` 16, `lg` 24, `xl` 32 |
| `context.radii` | `AppRadii` | `xs` 4, `sm` 8, `card` 26, `sheet` 28 |
| `context.sizes` | `AppSizes` | `iconSm` 18, `iconMd` 20, `iconLg` 22, `iconXl` 48, `control` 48, `row` 52, `avatar` 40, `textLine` 14, `titleLine` 16, `wheel` 216, `sheetGrip` 20, `sheetHandleWidth` 36, `sheetHandleThickness` 5, `sheetPeek` 188 |
| `context.strokes` | `AppStrokes` | `hairline` 0.5, `divider` 1 |
| `context.opacities` | `AppOpacities` | `scrim` 0.5, `hover` 0.1, `placeholder` 0.1, `placeholderShine` 0.04 |
| `context.motion` | `AppMotion` | `sheet` 420 ms, `shimmer` 1500 ms |
| `context.layout` | `AppLayout` | `readableWidth` 720, `minPaneWidth` 280, `sheetAsideWidth` 432 |
| `context.mapTokens` | `AppMapTokens` | Visado's own: the tab bar, flags, rows of places, the document stack, the timeline, fades and scrolls |

The app registers them all in its `ThemeData`:

```dart
ThemeData(extensions: appDesignTokens);
// or with a value of its own:
ThemeData(extensions: [
  ...appDesignTokens,
  AppSpacing.regular.copyWith(md: 20),
]);
```

A theme without a token set falls back to its `regular` values, so a widget
can always read one (and package tests need no theme).

## Guarantees

- The spacing scale is non-negative and grows from `xxs` to `xl`; radii are
  non-negative; strokes are visible (asserted in debug builds).
- `lerp` clamps overshooting curves, so an animated theme change never
  produces a negative gap; durations switch at the midpoint.
- `test/architecture/design_tokens_test.dart` (in the app) fails when a
  widget in the app or a package writes a number instead of a token.
