import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'theme_controller.dart';

class AppColors {
  static const _lightBg = Color(0xFFF4F5FA);
  static const _lightSidebarBg = Color(0xFFFFFFFF);
  static const _lightCardBg = Color(0xFFFFFFFF);
  static const _lightTextDark = Color(0xFF1E1B3A);
  static const _lightTextGrey = Color(0xFF8B8A9E);
  static const _lightBorderGrey = Color(0xFFEDEDF3);

  static const _darkBg = Color(0xFF15132B);
  static const _darkSidebarBg = Color(0xFF1E1B3A);
  static const _darkCardBg = Color(0xFF211D3F);
  static const _darkTextDark = Color(0xFFF4F3FA);
  static const _darkTextGrey = Color(0xFFA6A4C0);
  static const _darkBorderGrey = Color(0xFF322C57);
  static const darkPanel = Color(0xFF1E1B3A);
  static const darkPanelAlt = Color(0xFF262148);
  static const primaryPurple = Color(0xFF6C4CE0);
  static const primaryPink = Color(0xFFE84D8A);
  static const accentBlue = Color(0xFF4C7EF3);
  static const success = Color(0xFF2ECC71);
  static const bannerGradientStart = Color(0xFF6C4CE0);
  static const bannerGradientEnd = Color(0xFFE84D8A);

  static bool get _isDark => ThemeController.instance.isDark;
  static Color get bg => _isDark ? _darkBg : _lightBg;
  static Color get sidebarBg => _isDark ? _darkSidebarBg : _lightSidebarBg;
  static Color get cardBg => _isDark ? _darkCardBg : _lightCardBg;
  static Color get textDark => _isDark ? _darkTextDark : _lightTextDark;
  static Color get textGrey => _isDark ? _darkTextGrey : _lightTextGrey;
  static Color get borderGrey => _isDark ? _darkBorderGrey : _lightBorderGrey;
}

class AppTheme {
  static ThemeData get light {
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: AppColors._lightBg,
      fontFamily: GoogleFonts.inter().fontFamily,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primaryPurple,
        brightness: Brightness.light,
      ),
    );
    return base.copyWith(
      textTheme: GoogleFonts.interTextTheme(base.textTheme),
    );
  }

  static ThemeData get dark {
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors._darkBg,
      fontFamily: GoogleFonts.inter().fontFamily,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primaryPurple,
        brightness: Brightness.dark,
      ),
    );
    return base.copyWith(
      textTheme: GoogleFonts.interTextTheme(base.textTheme),
    );
  }
}

class AppRadii {
  static const card = 20.0;
  static const chip = 12.0;
  static const pill = 100.0;
}