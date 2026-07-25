import 'dart:ui' show clampDouble;

import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Structural spacing.
///
/// ScreenUtil is great for phone-accurate details, but it is NOT a substitute
/// for layout: on a 1440pt window `24.w` becomes ~92pt of gutter. So anything
/// structural scales with the design frame *and* gets clamped.
abstract class AppSpacing {
  /// Page side margin.
  static double get gutter => clampDouble(24.w, 20, 40);

  /// Space between grid cells.
  static double get gridGap => clampDouble(12.w, 12, 20);

  /// The width one grid column wants, in raw logical pixels.
  ///
  /// Raw on purpose: a breakpoint-ish threshold must not be scaled, or the
  /// column count would come out the same on every device.
  static const double bookColumnTarget = 168.0;
}
