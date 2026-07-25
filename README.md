# responsive_demo — Bazar Category screen

A single screen (the Bazar **Category** page) implemented as a worked example of
the internship session's responsive-design guide. Design frame: **375 × 812**.

```bash
flutter pub get
flutter run           # try it, then resize / rotate
flutter test          # the "five cases before merge" checklist
flutter test --update-goldens test/golden_test.dart   # re-record the screenshots
```

Rendered at five sizes in [test/goldens/](test/goldens/) — phone portrait and
landscape, small phone, tablet, desktop.

## Where each rule from the guide lives

| Guide step | Rule | File |
| --- | --- | --- |
| 0 | Unified breakpoints, one file | [app_breakpoints.dart](lib/src/core/app_breakpoints.dart) |
| 0 | `ScreenUtilInit` with the Figma frame size | [main.dart](lib/main.dart) |
| 1 | Big decision (page shape) → `MediaQuery` | [responsive_builder.dart](lib/src/core/responsive_builder.dart), [category_view.dart](lib/src/features/category/category_view.dart) |
| 3 | `Scaffold` + `SafeArea` first, always | [category_view.dart](lib/src/features/category/category_view.dart) |
| 4 | No fixed widths; `Expanded` / ratios instead | [mobile_category.dart](lib/src/features/category/mobile_category.dart), [tablet_category.dart](lib/src/features/category/tablet_category.dart) |
| 4 | `AspectRatio` for covers | [book_grid_card.dart](lib/src/features/category/widgets/book_grid_card.dart) |
| 5 | Long text → `maxLines` + `ellipsis` | [book_grid_card.dart](lib/src/features/category/widgets/book_grid_card.dart) |
| 5 | Variable-count row → `Wrap`, not `Row` | [category_tabs.dart](lib/src/features/category/widgets/category_tabs.dart) |
| 6 | Small decision (column count) → `LayoutBuilder` | [book_grid.dart](lib/src/features/category/widgets/book_grid.dart) |
| 7 | The five cases, as tests | [widget_test.dart](test/widget_test.dart) |
| — | `MediaQuery` vs `LayoutBuilder` padding experiment, live | [responsive_lab_sheet.dart](lib/src/features/category/widgets/responsive_lab_sheet.dart) |

## What actually changes as the window grows

| Width | Nav | Tabs | Grid |
| --- | --- | --- | --- |
| < 600 (phone) | bottom `NavigationBar` | horizontal scrolling strip | 2 columns |
| ≥ 600 (tablet) | side `NavigationRail` | `Wrap` — nothing hidden | 3–4 columns |
| ≥ 1224 (desktop) | extended rail with labels | `Wrap` | up to 6, content capped at 1100pt |

The column count is **never** hardcoded: it is
`(availableWidth / 168).floor().clamp(2, 6)`, read from the parent's
`BoxConstraints`. That is why rotation works with no extra code.

## The ScreenUtil landscape trap (worth a slide on its own)

ScreenUtil scales by `screenSize / designSize`. Rotate a phone and it is 852pt
wide against a **375pt portrait frame** — so every font and gutter is multiplied
by 2.27 and the screen renders comically large. `minTextAdapt: true` is not the
fix: it uses `min(scaleWidth, scaleHeight)`, and the height ratio is
`393/812 = 0.48`, so type would come out *half* size instead.

[app_design.dart](lib/src/core/app_design.dart) fixes it in two moves:

1. **The frame rotates with the screen** — a landscape window is compared against
   a landscape frame (812×375), so the factor lands at ~1.05 instead of 2.27.
2. **The factor is capped at 1.15** by inflating the design size
   (`scale = screen / design`, so `design ≥ screen / 1.15` ⟹ `scale ≤ 1.15`).
   Past that, `ResponsiveBuilder` and `LayoutBuilder` do the adapting — which is
   the guide's point: on a bigger screen you change the layout, you don't scale a
   phone design up.

The same rule applies to chrome: `NavigationBar(height: 64.h)` collapsed to 45pt
on a 568pt-tall phone and clipped the labels. Structural sizes stay raw.

## Two things worth reading the comments for

- **Cell height is calculated, not guessed.** `BookGridCard.textBlockHeight`
  derives the text block from the actual font sizes *and* the user's font scale,
  so `mainAxisExtent = tileWidth + textBlock`. An early version used a
  `.h`-scaled constant and overflowed by 22px in landscape — vertical scale
  shrinks on rotation while text does not. The test suite caught it.
- **ScreenUtil is not a substitute for layout.** Gutters go through
  [app_spacing.dart](lib/src/core/app_spacing.dart), which clamps `24.w` so a
  1440pt window doesn't get ~92pt margins. `minTextAdapt: true` does the same
  job for text.

## Placeholders to swap

The Figma file is **view-only** for the connected account, so the real cover
exports could not be pulled through the Figma MCP. `coverUrl` in
[demo_data.dart](lib/src/data/demo_data.dart) points at deterministic
placeholder photos, with an offline fallback that paints the title. Swapping in
the real assets changes nothing else — every cover box is sized by
`AspectRatio`, never by the image's intrinsic size.

The 🔧 (`Icons.straighten`) button in the top bar opens the **Responsive Lab**
sheet — a demo affordance. Delete that `IconButton` and
`responsive_lab_sheet.dart` for production.
