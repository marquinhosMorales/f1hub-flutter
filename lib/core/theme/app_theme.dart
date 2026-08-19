import 'package:flutter/material.dart';

const Color f1Red = Color(0xFFE10600);
const String formula1DisplayFont = 'Formula1Display';
const String formula1DisplayWideFont = 'Formula1DisplayWide';

class AppTheme {
  static ThemeData get light => _buildTheme(Brightness.light);

  static ThemeData get dark => _buildTheme(Brightness.dark);

  static ThemeData _buildTheme(Brightness brightness) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: f1Red,
      brightness: brightness,
    );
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
      bodyLarge: const TextStyle(
        fontFamily: formula1DisplayFont,
        fontWeight: FontWeight.bold,
        fontSize: 14,
      ),
      bodyMedium: const TextStyle(
        fontFamily: formula1DisplayFont,
        fontWeight: FontWeight.bold,
        fontSize: 13,
      ),
      bodySmall: const TextStyle(
        fontFamily: formula1DisplayFont,
        fontWeight: FontWeight.bold,
        fontSize: 11,
      ),
      labelLarge: const TextStyle(
        fontFamily: formula1DisplayFont,
        fontWeight: FontWeight.normal,
        fontSize: 13,
      ),
      labelMedium: const TextStyle(
        fontFamily: formula1DisplayFont,
        fontWeight: FontWeight.normal,
        fontSize: 11,
      ),
      labelSmall: const TextStyle(
        fontFamily: formula1DisplayFont,
        fontWeight: FontWeight.normal,
        fontSize: 11,
      ),
    );
    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      fontFamily: formula1DisplayFont,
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
