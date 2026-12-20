import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTheme {
  AppTheme._();

  static ThemeData light() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: AppColors.lightCanvas,
      colorScheme: const ColorScheme.light(
        primary: AppColors.orange,
        secondary: AppColors.mint,
        surface: AppColors.lightSurface,
        onPrimary: Colors.white,
        onSurface: AppColors.lightInk,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        systemOverlayStyle: SystemUiOverlayStyle.dark,
        foregroundColor: AppColors.lightInk,
      ),
      cardTheme: CardThemeData(
        color: AppColors.lightSurface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: AppColors.lightBorder),
        ),
      ),
      textTheme: _buildTextTheme(AppColors.lightInk, AppColors.lightInkSecondary),
    );
  }

  static ThemeData dark() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.darkCanvas,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.orangeDark,
        secondary: AppColors.mintDark,
        surface: AppColors.darkSurface,
        onPrimary: Colors.white,
        onSurface: AppColors.darkInk,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        systemOverlayStyle: SystemUiOverlayStyle.light,
        foregroundColor: AppColors.darkInk,
      ),
      cardTheme: CardThemeData(
        color: AppColors.darkSurface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: AppColors.darkBorder),
        ),
      ),
      textTheme: _buildTextTheme(AppColors.darkInk, AppColors.darkInkSecondary),
    );
  }

  static TextTheme _buildTextTheme(Color primary, Color secondary) {
    TextStyle head(double size, {double ls = -0.5}) => GoogleFonts.bricolageGrotesque(
          fontSize: size,
          fontWeight: FontWeight.w800,
          height: 1.08,
          letterSpacing: ls,
          color: primary,
        );
    TextStyle body(double size, FontWeight w, Color c) => GoogleFonts.plusJakartaSans(
          fontSize: size,
          fontWeight: w,
          height: 1.3,
          color: c,
        );
    return TextTheme(
      headlineLarge: head(30, ls: -0.8),
      headlineMedium: head(22),
      titleLarge: head(18, ls: -0.3),
      titleMedium: body(15, FontWeight.w800, primary).copyWith(letterSpacing: -0.2),
      bodyLarge: body(14, FontWeight.w600, primary),
      bodyMedium: body(13, FontWeight.w600, primary),
      bodySmall: body(11.5, FontWeight.w500, secondary),
      labelLarge: body(13, FontWeight.w700, primary),
    );
  }
}
