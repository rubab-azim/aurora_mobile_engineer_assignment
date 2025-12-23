import 'package:flutter/material.dart';

import 'colors/aurora_colors.dart';

class AuroraAppTheme {
  static ThemeData light() {
    return ThemeData(
      brightness: Brightness.light,
      useMaterial3: true,
      scaffoldBackgroundColor: AuroraColors.white,

      colorScheme: const ColorScheme.light(
        primary: AuroraColors.black,
        onPrimary: AuroraColors.white,
        surface: AuroraColors.white,
        onSurface: AuroraColors.black,
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(
            horizontal: 24,
            vertical: 12,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  static ThemeData dark() {
    return ThemeData(
      brightness: Brightness.dark,
      useMaterial3: true,
      scaffoldBackgroundColor: AuroraColors.black,

      colorScheme: const ColorScheme.dark(
        primary: AuroraColors.white,
        onPrimary: AuroraColors.black,
        surface: AuroraColors.black,
        onSurface: AuroraColors.white,
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(
            horizontal: 24,
            vertical: 12,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}
