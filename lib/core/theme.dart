import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  // Backgrounds
  static const Color bgBlack = Color(0xFF0A0A0A);
  static const Color bgDark = Color(0xFF111111);
  static const Color surface1 = Color(0xFF1A1A1A);
  static const Color surface2 = Color(0xFF222222);
  static const Color surface3 = Color(0xFF2A2A2A);

  // Green accents (matching images)
  static const Color primaryGreen = Color(0xFF22C55E);
  static const Color primaryGreenDark = Color(0xFF16A34A);
  static const Color primaryGreenLight = Color(0xFF4ADE80);
  static const Color greenSubtle = Color(0xFF052E16);
  static const Color greenBanner = Color(0xFF0D2818);

  // Blue accents (from prompt)
  static const Color accentBlue = Color(0xFF3B82F6);
  static const Color accentBlueDark = Color(0xFF2563EB);
  static const Color accentBlueLight = Color(0xFF60A5FA);

  // Red accents
  static const Color accentRed = Color(0xFFEF4444);
  static const Color accentRedDark = Color(0xFFDC2626);

  // Text
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFF9CA3AF);
  static const Color textMuted = Color(0xFF6B7280);
  static const Color textDark = Color(0xFF374151);

  // Borders
  static const Color border1 = Color(0xFF2A2A2A);
  static const Color border2 = Color(0xFF333333);
  static const Color border3 = Color(0xFF404040);

  // Gradients
  static const List<Color> bannerGradient = [
    Color(0xFF0D2818),
    Color(0xFF111F12),
    Color(0xFF0A0A0A),
  ];

  static const List<Color> greenGradient = [
    Color(0xFF22C55E),
    Color(0xFF16A34A),
  ];

  static const List<Color> blueGradient = [
    Color(0xFF3B82F6),
    Color(0xFF2563EB),
  ];
}

class AppTheme {
  static ThemeData get dark {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.bgBlack,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.primaryGreen,
        secondary: AppColors.accentBlue,
        surface: AppColors.surface1,
        error: AppColors.accentRed,
      ),
      textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme),
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.bgBlack,
        elevation: 0,
        titleTextStyle: GoogleFonts.inter(
          color: AppColors.textPrimary,
          fontSize: 20,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.5,
        ),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppColors.bgBlack,
        selectedItemColor: AppColors.primaryGreen,
        unselectedItemColor: AppColors.textMuted,
        elevation: 0,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
      ),
      useMaterial3: true,
    );
  }
}
