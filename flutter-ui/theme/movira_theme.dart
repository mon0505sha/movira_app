import 'package:flutter/material.dart';

/// MOVIRA Design System — White surfaces paired with Purple/Violet gradients
/// and restrained Heritage Gold highlights.
class MoviraColors {
  MoviraColors._();

  static const Color deepPurple = Color(0xFF22083D);
  static const Color midPurple = Color(0xFF3B0764);
  static const Color imperialViolet = Color(0xFF6D28D9);
  static const Color brightViolet = Color(0xFF8B5CF6);
  static const Color softLavender = Color(0xFFF5F2FF);
  static const Color lavenderBorder = Color(0xFFEBE4FF);
  static const Color heritageGold = Color(0xFFE8B949);
  static const Color softGold = Color(0xFFFEF6DC);
  static const Color pureWhite = Color(0xFFFFFFFF);
  static const Color surfaceTint = Color(0xFFFAF8FF);
  static const Color ink = Color(0xFF1E0B36);
  static const Color muted = Color(0xFF6C5A82);

  // Semantic aliases used across feature screens
  static const Color royalViolet = imperialViolet;
  static const Color lavenderSoft = softLavender;
  static const Color borderTint = lavenderBorder;
  static const Color slateMuted = muted;

  static const LinearGradient heroGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF250645), Color(0xFF5B21B6), Color(0xFF7C3AED)],
  );

  static const LinearGradient accentGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF5B21B6), brightViolet],
  );

  static const LinearGradient goldGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFFDE68A), heritageGold],
  );
}

class MoviraSpacing {
  MoviraSpacing._();
  static const double pagePad = 18;
  static const double cardRadius = 24;
  static const double heroRadius = 28;
  static const double navBottomPad = 104;
}

class MoviraTheme {
  MoviraTheme._();

  static ThemeData light() {
    const scheme = ColorScheme.light(
      primary: MoviraColors.imperialViolet,
      onPrimary: MoviraColors.pureWhite,
      secondary: MoviraColors.heritageGold,
      onSecondary: MoviraColors.deepPurple,
      tertiary: MoviraColors.brightViolet,
      surface: MoviraColors.pureWhite,
      onSurface: MoviraColors.ink,
      surfaceContainerHighest: MoviraColors.softLavender,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: MoviraColors.pureWhite,
      fontFamily: 'PlusJakartaSans',
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        foregroundColor: MoviraColors.deepPurple,
        elevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: MoviraColors.pureWhite,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(MoviraSpacing.cardRadius),
          side: const BorderSide(color: MoviraColors.lavenderBorder),
        ),
      ),
    );
  }
}
