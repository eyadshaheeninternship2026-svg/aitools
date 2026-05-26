import 'package:flutter/material.dart';

/// App-wide theme configuration for Eyad Shaheen AI Chatbot.
class AppTheme {
  // ── Brand Colors ──────────────────────────────────────────────────
  static const Color primaryColor = Color(0xFF6C63FF); // Purple accent
  static const Color primaryDark = Color(0xFF4A42D1);
  static const Color primaryLight = Color(0xFF9D97FF);
  static const Color accentColor = Color(0xFF00D9FF); // Cyan accent
  static const Color backgroundDark = Color(0xFF0F0F23); // Deep dark blue
  static const Color surfaceDark = Color(0xFF1A1A3E);
  static const Color cardDark = Color(0xFF252547);
  static const Color userBubble = Color(0xFF6C63FF);
  static const Color botBubble = Color(0xFF1E1E42);
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFB0B0D0);
  static const Color inputBackground = Color(0xFF1A1A3E);
  static const Color dividerColor = Color(0xFF2A2A5A);
  static const Color successColor = Color(0xFF4CAF50);
  static const Color warningColor = Color(0xFFFF9800);

  // ── Gradients ─────────────────────────────────────────────────────
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF6C63FF), Color(0xFF00D9FF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient backgroundGradient = LinearGradient(
    colors: [Color(0xFF0F0F23), Color(0xFF1A1A3E)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient headerGradient = LinearGradient(
    colors: [Color(0xFF6C63FF), Color(0xFF8B5CF6), Color(0xFF00D9FF)],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  // ── Box Shadows ───────────────────────────────────────────────────
  static List<BoxShadow> get softShadow => [
        BoxShadow(
          color: primaryColor.withValues(alpha: 0.3),
          blurRadius: 20,
          offset: const Offset(0, 8),
        ),
      ];

  static List<BoxShadow> get glowShadow => [
        BoxShadow(
          color: primaryColor.withValues(alpha: 0.4),
          blurRadius: 30,
          spreadRadius: 2,
        ),
      ];

  // ── Theme Data ────────────────────────────────────────────────────
  static ThemeData get darkTheme => ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: backgroundDark,
        primaryColor: primaryColor,
        colorScheme: const ColorScheme.dark(
          primary: primaryColor,
          secondary: accentColor,
          surface: surfaceDark,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
          titleTextStyle: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: textPrimary,
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: inputBackground,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(25),
            borderSide: BorderSide.none,
          ),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          hintStyle: const TextStyle(color: textSecondary, fontSize: 15),
        ),
      );
}
