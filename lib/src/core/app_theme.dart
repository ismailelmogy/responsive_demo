import 'package:flutter/material.dart';

/// Bazar palette. Kept free of ScreenUtil (.sp/.r) on purpose: the theme is
/// built once, while relative sizes belong to the widgets that use them.
abstract class AppTheme {
  static const Color primary = Color(0xFF54408C);
  static const Color ink = Color(0xFF1B1B23);
  static const Color inkSoft = Color(0xFF9A9AA5);
  static const Color surfaceSoft = Color(0xFFF7F7F9);
  static const Color badge = Color(0xFFFF4B4B);

  static ThemeData get light {
    final scheme = ColorScheme.fromSeed(
      seedColor: primary,
      primary: primary,
      surface: Colors.white,
    );

    return ThemeData(
      colorScheme: scheme,
      scaffoldBackgroundColor: Colors.white,
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: surfaceSoft,
        indicatorColor: primary.withValues(alpha: 0.14),
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
      ),
      navigationRailTheme: const NavigationRailThemeData(
        backgroundColor: surfaceSoft,
        selectedIconTheme: IconThemeData(color: primary),
        unselectedIconTheme: IconThemeData(color: inkSoft),
      ),
    );
  }
}
