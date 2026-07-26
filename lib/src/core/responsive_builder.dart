import 'package:flutter/widgets.dart';

import 'app_breakpoints.dart';

/// The BIG decision (page shape) — driven by [MediaQuery], the device metrics.
///
/// One reusable widget for the whole project. Falls back down the chain, so a
/// screen only has to provide the layouts it actually has:
/// desktop -> tablet -> mobile.
class ResponsiveBuilder extends StatelessWidget {
  const ResponsiveBuilder({
    super.key,
    required this.mobile,
    this.tablet,
    this.desktop,
  });

  final Widget mobile;
  final Widget? tablet;
  final Widget? desktop;

  @override
  Widget build(BuildContext context) {
    // sizeOf (not MediaQuery.of) — rebuilds only when the size itself changes,
    // not on every keyboard/padding change.
    final width = MediaQuery.sizeOf(context).width;

    if (width >= AppBreakpoints.tablet) return desktop ?? tablet ?? mobile;
    if (width >= AppBreakpoints.mobile) return tablet ?? mobile;
    return mobile;
  }
}
