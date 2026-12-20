import 'package:flutter/material.dart';

/// Semantic color palette derived from the approved blush/orange/ink-black design.
/// Deliberately flat and restrained: no neon gradients or glassmorphism.
class AppColors {
  AppColors._();

  // Light Mode (Default)
  static const Color lightCanvas = Color(0xFFFDF3F0);
  static const Color lightBlob = Color(0xFFDED7FA);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightMuted = Color(0xFFF5EBE7);
  static const Color lightInk = Color(0xFF121212);
  static const Color lightInkSecondary = Color(0xFF6F6765);
  static const Color lightInkTertiary = Color(0xFF9B928F);
  static const Color lightBorder = Color(0x10121212);

  // Warm Dark Mode
  static const Color darkCanvas = Color(0xFF181514);
  static const Color darkBlob = Color(0xFF2B243D);
  static const Color darkSurface = Color(0xFF241F1E);
  static const Color darkMuted = Color(0xFF2E2826);
  static const Color darkInk = Color(0xFFF5F1EF);
  static const Color darkInkSecondary = Color(0xFFA9A09D);
  static const Color darkInkTertiary = Color(0xFF7A716E);
  static const Color darkBorder = Color(0x14FFFFFF);

  // Shared Accents
  static const Color orange = Color(0xFFF97E41);
  static const Color orangeDark = Color(0xFFFF8C52);
  static const Color orangeSoftLight = Color(0xFFFFE8DC);
  static const Color orangeSoftDark = Color(0xFF3A251B);

  static const Color mint = Color(0xFF2AB391);
  static const Color mintDark = Color(0xFF3DD6AE);
  static const Color mintSoftLight = Color(0xFFE1F5F0);
  static const Color mintSoftDark = Color(0xFF1B332C);

  // Category Badge Tints
  static const Color lavenderSoft = Color(0xFFECEAFE);
  static const Color lavenderInk = Color(0xFF5B4BDB);
  static const Color skySoft = Color(0xFFE8F3FF);
  static const Color skyInk = Color(0xFF2B7DE9);
  static const Color amberSoft = Color(0xFFFEF3C7);
  static const Color amberInk = Color(0xFFB45309);
}
