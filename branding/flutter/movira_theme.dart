import 'package:flutter/material.dart';

/// MOVIRA Brand Color & Material 3 Theme Tokens
/// "Rhythm of Every Culture"
class MoviraColors {
  MoviraColors._();

  static const Color deepPurple = Color(0xFF22083D);
  static const Color midnightPurple = Color(0xFF19052E);
  static const Color imperialViolet = Color(0xFF6D28D9);
  static const Color electricViolet = Color(0xFF7C3AED);
  static const Color softAmethyst = Color(0xFFA78BFA);
  static const Color lavenderMist = Color(0xFFF3EEFF);
  static const Color pureWhite = Color(0xFFFFFFFF);
  static const Color heritageGold = Color(0xFFE8B949);
  static const Color radiantGold = Color(0xFFF5C542);
  static const Color antiqueGold = Color(0xFFB8860B);
  static const Color softGold = Color(0xFFFDE68A);

  static const LinearGradient heroGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [midnightPurple, deepPurple, imperialViolet],
  );

  static const LinearGradient goldAccentGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [softGold, heritageGold, antiqueGold],
  );
}

class MoviraTheme {
  MoviraTheme._();

  static ThemeData dark() {
    const scheme = ColorScheme.dark(
      primary: MoviraColors.imperialViolet,
      onPrimary: MoviraColors.pureWhite,
      secondary: MoviraColors.heritageGold,
      onSecondary: MoviraColors.midnightPurple,
      tertiary: MoviraColors.softAmethyst,
      surface: MoviraColors.deepPurple,
      onSurface: MoviraColors.pureWhite,
      surfaceContainerHighest: Color(0xFF331157),
    );
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: MoviraColors.midnightPurple,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        foregroundColor: MoviraColors.pureWhite,
        elevation: 0,
      ),
    );
  }

  static ThemeData light() {
    const scheme = ColorScheme.light(
      primary: MoviraColors.imperialViolet,
      onPrimary: MoviraColors.pureWhite,
      secondary: MoviraColors.heritageGold,
      onSecondary: MoviraColors.deepPurple,
      tertiary: MoviraColors.softAmethyst,
      surface: MoviraColors.pureWhite,
      onSurface: MoviraColors.deepPurple,
      surfaceContainerHighest: MoviraColors.lavenderMist,
    );
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: const Color(0xFFFBF9FF),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        foregroundColor: MoviraColors.deepPurple,
        elevation: 0,
      ),
    );
  }
}
