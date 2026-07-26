import 'dart:math' as math;
import 'dart:ui' show Size;

/// The ScreenUtil design frame — and the guard rails around it.
///
/// ScreenUtil scales by `screenSize / designSize`. Handing it the raw Figma
/// frame breaks in two directions:
///
///  * **Landscape.** A 852x393 phone against a 375x812 portrait frame gives a
///    width factor of 2.27 — every font and gutter more than doubles. Turning on
///    `minTextAdapt` doesn't help: that takes `min(scaleWidth, scaleHeight)`,
///    and the height factor is 393/812 = 0.48, so type would go half-size.
///  * **Tablet / desktop.** A 1024pt-wide window gives 2.73. The guide's rule
///    applies: on a bigger screen you change the LAYOUT, you don't scale a phone
///    design up.
///
/// So the frame rotates with the screen, and the resulting factor is capped.
/// Past the cap, [ResponsiveBuilder] and [LayoutBuilder] do the adapting.
abstract class AppDesign {
  /// The Figma frame.
  static const Size portraitFrame = Size(375, 812);

  /// Same frame, rotated — what a landscape window is compared against.
  static const Size landscapeFrame = Size(812, 375);

  /// How far ScreenUtil may stretch the design before layout takes over.
  static const double maxScale = 1.15;

  /// The design size to hand [ScreenUtilInit] for a given screen.
  static Size frameFor(Size screen) {
    final frame =
        screen.width > screen.height ? landscapeFrame : portraitFrame;

    // Inflating the design size is how the scale factor gets capped:
    // scale = screen / design, so design >= screen / maxScale => scale <= max.
    return Size(
      math.max(frame.width, screen.width / maxScale),
      math.max(frame.height, screen.height / maxScale),
    );
  }
}
