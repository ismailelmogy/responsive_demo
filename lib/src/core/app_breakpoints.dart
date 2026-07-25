/// One place for the project's breakpoints — no screen invents its own numbers.
abstract class AppBreakpoints {
  static const double mobile = 600.0;
  static const double tablet = 1024.0;

  /// Named label for the active width — used by the Responsive Lab card.
  static String labelFor(double width) {
    if (width >= tablet) return 'desktop (>= $tablet)';
    if (width >= mobile) return 'tablet (>= $mobile)';
    return 'mobile (< $mobile)';
  }
}
