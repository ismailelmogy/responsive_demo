// The guide's "test five cases before merge" checklist, as real tests:
// smallest supported screen · tablet · rotation · long text · no overflow.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:responsive_demo/main.dart';

/// Pumps the app at a given logical screen size.
Future<void> pumpAt(WidgetTester tester, Size size) async {
  tester.view.devicePixelRatio = 1.0;
  tester.view.physicalSize = size;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  await tester.pumpWidget(const BazarApp());
  await tester.pumpAndSettle();
}

/// Taps a category tab, scrolling the strip to it first if it is off-screen.
Future<void> selectTab(WidgetTester tester, String label) async {
  final tab = find.text(label);
  await tester.ensureVisible(tab);
  await tester.pumpAndSettle();
  await tester.tap(tab);
  await tester.pumpAndSettle();
}

/// The card's title `Text`.
///
/// Scoped by `maxLines == 1` because the offline cover placeholder paints the
/// title too (3 lines, centred), so a plain `find.text` matches twice.
Finder cardTitle(String text) => find.byWidgetPredicate(
      (widget) =>
          widget is Text &&
          (widget.data?.contains(text) ?? false) &&
          widget.maxLines == 1,
    );

/// Number of columns the grid laid out, read from the delegate itself.
int gridColumns(WidgetTester tester) {
  final grid = tester.widget<GridView>(find.byType(GridView));
  final delegate =
      grid.gridDelegate as SliverGridDelegateWithFixedCrossAxisCount;
  return delegate.crossAxisCount;
}

void main() {
  testWidgets('smallest supported phone: 2 columns, bottom nav, no overflow',
      (tester) async {
    await pumpAt(tester, const Size(320, 568)); // iPhone SE (1st gen)

    expect(find.text('Category'), findsWidgets);
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.byType(NavigationRail), findsNothing);
    expect(gridColumns(tester), 2);
    expect(tester.takeException(), isNull);
  });

  testWidgets('design frame 375x812 keeps the designed 2-column grid',
      (tester) async {
    await pumpAt(tester, const Size(375, 812));

    expect(gridColumns(tester), 2);
    expect(tester.takeException(), isNull);
  });

  testWidgets('rotation: a landscape phone crosses the breakpoint',
      (tester) async {
    await pumpAt(tester, const Size(812, 375));

    // 812pt wide is past the 600 breakpoint, so the page shape changes.
    expect(find.byType(NavigationRail), findsOneWidget);
    expect(gridColumns(tester), greaterThan(2));
    expect(tester.takeException(), isNull);
  });

  testWidgets('tablet: side rail replaces the bottom bar and columns grow',
      (tester) async {
    await pumpAt(tester, const Size(1024, 1366));

    expect(find.byType(NavigationRail), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);
    expect(gridColumns(tester), greaterThanOrEqualTo(3));
    expect(tester.takeException(), isNull);
  });

  // Regression: a landscape phone is 852pt wide against a 375pt design frame.
  // Before AppDesign capped it, ScreenUtil scaled every font and gutter by 2.27
  // and the screen rendered comically large.
  testWidgets('scaling stays sane across orientations and sizes',
      (tester) async {
    double titleFontSize(WidgetTester tester) => tester
        .widget<Text>(find.byWidgetPredicate((widget) =>
            widget is Text &&
            widget.data == 'Category' &&
            widget.style?.fontWeight == FontWeight.w700))
        .style!
        .fontSize!;

    for (final size in const [
      Size(320, 568), // small phone
      Size(375, 812), // the design frame itself
      Size(393, 852), // modern phone
      Size(852, 393), // that phone, rotated
      Size(1024, 1366), // tablet
      Size(1920, 1080), // desktop window
    ]) {
      await pumpAt(tester, size);

      // 22.sp on the design frame; allow the intended 0.85x–1.15x band.
      expect(
        titleFontSize(tester),
        allOf(greaterThanOrEqualTo(18.0), lessThanOrEqualTo(26.0)),
        reason: 'title font size went out of band at $size',
      );
      expect(tester.takeException(), isNull, reason: 'exception at $size');
    }
  });

  // Regression: dragging a desktop window narrower than this overflowed the tab
  // strip and wrapped the NavigationBar labels. The runners now clamp to
  // 400x600, so that is the worst case the layout has to survive.
  testWidgets('minimum desktop window size renders without overflow',
      (tester) async {
    await pumpAt(tester, const Size(400, 600));

    expect(find.byType(NavigationBar), findsOneWidget);
    expect(gridColumns(tester), 2);
    expect(tester.takeException(), isNull);
  });

  testWidgets('long titles ellipsise instead of overflowing', (tester) async {
    await pumpAt(tester, const Size(320, 568));
    await selectTab(tester, 'Self Love'); // where the very long title lives

    final longTitle = cardTitle('The Subtle Art of Not Giving');
    expect(longTitle, findsOneWidget);
    expect(tester.widget<Text>(longTitle).overflow, TextOverflow.ellipsis);
    expect(tester.widget<Text>(longTitle).maxLines, 1);
    expect(tester.takeException(), isNull);
  });

  testWidgets('category tabs filter the grid', (tester) async {
    await pumpAt(tester, const Size(375, 812));

    await selectTab(tester, 'Science');

    expect(cardTitle('A Brief History of Time'), findsOneWidget);
    expect(cardTitle('The Da vinci Code'), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
