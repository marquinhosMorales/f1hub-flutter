import 'package:flutter/material.dart';

const Color f1Red = Color(0xFFE10600);
const String formula1DisplayFont = 'Formula1Display';
const String formula1DisplayWideFont = 'Formula1DisplayWide';

class AppTheme {
  static ThemeData get light => _buildTheme(Brightness.light);
  static ThemeData get dark => _buildTheme(Brightness.dark);

  /// iOS variants: SF Pro for body/label, Formula1Display for titles and numbers.
  static ThemeData get lightIOS => _buildTheme(Brightness.light, useSystemBodyFont: true);
  static ThemeData get darkIOS => _buildTheme(Brightness.dark, useSystemBodyFont: true);

  static ThemeData _buildTheme(Brightness brightness, {bool useSystemBodyFont = false}) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: f1Red,
      brightness: brightness,
    );
    // null fontFamily inherits system default (SF Pro on iOS)
    final bodyFontFamily = useSystemBodyFont ? null : formula1DisplayFont;
    final textTheme = TextTheme(
      displayLarge: const TextStyle(
        fontFamily: formula1DisplayFont,
        fontWeight: FontWeight.bold,
      ),
      displayMedium: const TextStyle(
        fontFamily: formula1DisplayFont,
        fontWeight: FontWeight.bold,
      ),
      displaySmall: const TextStyle(
        fontFamily: formula1DisplayFont,
        fontWeight: FontWeight.bold,
      ),
      headlineLarge: const TextStyle(
        fontFamily: formula1DisplayFont,
        fontWeight: FontWeight.bold,
      ),
      headlineMedium: const TextStyle(
        fontFamily: formula1DisplayFont,
        fontWeight: FontWeight.bold,
      ),
      headlineSmall: const TextStyle(
        fontFamily: formula1DisplayFont,
        fontWeight: FontWeight.bold,
      ),
      titleLarge: const TextStyle(
        fontFamily: formula1DisplayFont,
        fontWeight: FontWeight.bold,
      ),
      titleMedium: const TextStyle(
        fontFamily: formula1DisplayFont,
        fontWeight: FontWeight.bold,
        fontSize: 16,
      ),
      titleSmall: const TextStyle(
        fontFamily: formula1DisplayFont,
        fontWeight: FontWeight.bold,
        fontSize: 12,
      ),
      bodyLarge: TextStyle(
        fontFamily: bodyFontFamily,
        fontWeight: FontWeight.bold,
        fontSize: 14,
      ),
      bodyMedium: TextStyle(
        fontFamily: bodyFontFamily,
        fontWeight: FontWeight.bold,
        fontSize: 13,
      ),
      bodySmall: TextStyle(
        fontFamily: bodyFontFamily,
        fontWeight: FontWeight.bold,
        fontSize: 11,
      ),
      labelLarge: TextStyle(
        fontFamily: bodyFontFamily,
        fontWeight: FontWeight.normal,
        fontSize: 13,
      ),
      labelMedium: TextStyle(
        fontFamily: bodyFontFamily,
        fontWeight: FontWeight.normal,
        fontSize: 11,
      ),
      labelSmall: TextStyle(
        fontFamily: bodyFontFamily,
        fontWeight: FontWeight.normal,
        fontSize: 11,
      ),
    );
    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      fontFamily: useSystemBodyFont ? null : formula1DisplayFont,
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: f1Red,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          fontFamily: formula1DisplayFont,
          fontWeight: FontWeight.bold,
          fontSize: 18,
          color: Colors.white,
        ),
      ),
      tabBarTheme: TabBarThemeData(
        labelColor: Colors.white,
        unselectedLabelColor: Colors.white.withValues(alpha: 0.55),
        labelStyle: const TextStyle(
          fontFamily: formula1DisplayFont,
          fontWeight: FontWeight.normal,
          fontSize: 14,
        ),
        unselectedLabelStyle: const TextStyle(
          fontFamily: formula1DisplayFont,
          fontWeight: FontWeight.normal,
          fontSize: 14,
        ),
        indicatorColor: Colors.white,
        indicatorSize: TabBarIndicatorSize.tab,
        labelPadding: const EdgeInsets.symmetric(horizontal: 0),
      ),
      navigationBarTheme: NavigationBarThemeData(
        iconTheme: WidgetStateProperty.resolveWith(
          (states) => IconThemeData(
            color: states.contains(WidgetState.selected)
                ? f1Red
                : colorScheme.onSurfaceVariant,
          ),
        ),
        labelTextStyle: WidgetStateProperty.resolveWith(
          (states) => TextStyle(
            fontFamily: formula1DisplayFont,
            fontWeight: FontWeight.normal,
            fontSize: 12,
            color: states.contains(WidgetState.selected)
                ? f1Red
                : colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}
