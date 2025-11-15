import 'package:flutter/material.dart';

/// Professional Color Palette
/// Designed for modern, clean, and accessible UI
class AppColors {
  // === Primary Colors ===
  /// Main brand color - Professional Blue
  static const primary = Color(0xFF2563EB);
  static const primaryLight = Color(0xFF3B82F6);
  static const primaryDark = Color(0xFF1E40AF);
  static const primarySoft = Color(0xFFDCEAFE);

  // === Accent Colors ===
  /// Secondary accent - Emerald Green
  static const accent = Color(0xFF10B981);
  static const accentLight = Color(0xFF34D399);
  static const accentDark = Color(0xFF059669);
  static const accentSoft = Color(0xFFD1FAE5);

  // === Neutral Colors ===
  /// Background colors
  static const background = Color(0xFFF9FAFB);
  static const backgroundDark = Color(0xFFF3F4F6);
  static const surface = Color(0xFFFFFFFF);
  static const surfaceElevated = Color(0xFFFAFAFA);

  // === Text Colors ===
  /// Text hierarchy
  static const textPrimary = Color(0xFF111827);
  static const textSecondary = Color(0xFF6B7280);
  static const textTertiary = Color(0xFF9CA3AF);
  static const textDisabled = Color(0xFFD1D5DB);

  // === Border & Divider ===
  static const border = Color(0xFFE5E7EB);
  static const borderLight = Color(0xFFF3F4F6);
  static const divider = Color(0xFFE5E7EB);

  // === Status Colors ===
  /// Success, Warning, Error, Info states
  static const success = Color(0xFF10B981);
  static const successLight = Color(0xFFD1FAE5);
  static const successDark = Color(0xFF059669);

  static const warning = Color(0xFFF59E0B);
  static const warningLight = Color(0xFFFEF3C7);
  static const warningDark = Color(0xFFD97706);

  static const error = Color(0xFFEF4444);
  static const errorLight = Color(0xFFFEE2E2);
  static const errorDark = Color(0xFFDC2626);

  static const info = Color(0xFF3B82F6);
  static const infoLight = Color(0xFFDBEAFE);
  static const infoDark = Color(0xFF2563EB);

  // === Semantic Colors ===
  /// Feature-specific colors
  static const premium = Color(0xFFF59E0B);
  static const premiumGradientStart = Color(0xFFF59E0B);
  static const premiumGradientEnd = Color(0xFFEA580C);

  // === Overlay Colors ===
  static const overlay = Color(0x80000000); // 50% black
  static const overlayLight = Color(0x40000000); // 25% black
  static const overlayDark = Color(0xB3000000); // 70% black

  // === Shadow Colors ===
  static Color shadowLight = const Color(0xFF000000).withOpacity(0.05);
  static Color shadowMedium = const Color(0xFF000000).withOpacity(0.1);
  static Color shadowHeavy = const Color(0xFF000000).withOpacity(0.15);

  // === Gradient Definitions ===
  static const primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF2563EB), Color(0xFF4F46E5)],
  );

  static const accentGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF10B981), Color(0xFF059669)],
  );

  static const premiumGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFF59E0B), Color(0xFFEA580C)],
  );

  static const shimmerGradient = LinearGradient(
    begin: Alignment(-1.0, -0.5),
    end: Alignment(1.0, 0.5),
    colors: [Color(0xFFE5E7EB), Color(0xFFF3F4F6), Color(0xFFE5E7EB)],
    stops: [0.0, 0.5, 1.0],
  );

  // === Chart Colors ===
  /// For data visualization
  static const chartColors = [
    Color(0xFF2563EB), // Blue
    Color(0xFF10B981), // Green
    Color(0xFFF59E0B), // Orange
    Color(0xFF8B5CF6), // Purple
    Color(0xFFEC4899), // Pink
    Color(0xFF06B6D4), // Cyan
    Color(0xFFEF4444), // Red
    Color(0xFF84CC16), // Lime
  ];

  // === Social Media Brand Colors ===
  static const facebook = Color(0xFF1877F2);
  static const twitter = Color(0xFF1DA1F2);
  static const instagram = Color(0xFFE4405F);
  static const linkedin = Color(0xFF0A66C2);
  static const youtube = Color(0xFFFF0000);
  static const whatsapp = Color(0xFF25D366);

  // === Helper Methods ===

  /// Get color with custom opacity
  static Color withCustomOpacity(Color color, double opacity) {
    return color.withOpacity(opacity);
  }

  /// Get contrasting text color based on background
  static Color getContrastingTextColor(Color backgroundColor) {
    final luminance = backgroundColor.computeLuminance();
    return luminance > 0.5 ? textPrimary : surface;
  }

  /// Lighten a color by percentage (0.0 to 1.0)
  static Color lighten(Color color, [double amount = 0.1]) {
    assert(amount >= 0 && amount <= 1);
    final hsl = HSLColor.fromColor(color);
    final lightness = (hsl.lightness + amount).clamp(0.0, 1.0);
    return hsl.withLightness(lightness).toColor();
  }

  /// Darken a color by percentage (0.0 to 1.0)
  static Color darken(Color color, [double amount = 0.1]) {
    assert(amount >= 0 && amount <= 1);
    final hsl = HSLColor.fromColor(color);
    final lightness = (hsl.lightness - amount).clamp(0.0, 1.0);
    return hsl.withLightness(lightness).toColor();
  }

  // Private constructor to prevent instantiation
  AppColors._();
}
