import 'package:flutter/material.dart';

/// App color palette based on UI_UX_DESIGN.md
class AppColors {
  AppColors._();

  // Primary Colors - Cyan (Figma design system)
  static const Color primary = Color(0xFF0891B2);     // Cyan — light-mode primary CTA
  static const Color primaryDark = Color(0xFF1E40AF);
  static const Color primaryLight = Color(0xFF22D3EE); // Cyan bright — dark-mode primary CTA

  // Secondary Colors - Teal/Turquoise
  static const Color secondary = Color(0xFF0D9488);
  static const Color secondaryDark = Color(0xFF0F766E);
  static const Color secondaryLight = Color(0xFF14B8A6);

  // Background Colors - Navy (dark design system)
  static const Color navyDark = Color(0xFF0F172A); // Dark scaffold background
  static const Color navyCard = Color(0xFF1E293B); // Dark card surface

  // Neutral Colors
  static const Color background = Color(0xFFF8FAFC);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFF1F5F9);

  // Text Colors — Light Mode
  static const Color textPrimary = Color(0xFF0F172A);
  static const Color textSecondary = Color(0xFF475569);
  static const Color textTertiary = Color(0xFF94A3B8);

  // Text Colors — Dark Mode
  static const Color textPrimaryDark = Color(0xFFF8FAFC);
  static const Color textSecondaryDark = Color(0xFFCBD5E1);
  static const Color textTertiaryDark = Color(0xFF64748B);

  // Semantic Colors
  static const Color success = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);
  static const Color info = Color(0xFF3B82F6);

  // Sleep Quality Colors
  static const Color sleepQualityPoor = Color(0xFFEF4444);
  static const Color sleepQualityFair = Color(0xFFF59E0B);
  static const Color sleepQualityGood = Color(0xFF10B981);
  static const Color sleepQualityExcellent = Color(0xFF3B82F6);

  // Chart Colors
  static const List<Color> chartColors = [
    Color(0xFF3B82F6),
    Color(0xFF8B5CF6),
    Color(0xFFEC4899),
    Color(0xFFF59E0B),
    Color(0xFF10B981),
  ];

  // Card/Component Colors
  static const Color cardBackground = Color(0xFFFFFFFF);
  static const Color cardBorder = Color(0xFFE2E8F0);
  static const Color divider = Color(0xFFE2E8F0);

  // Button Colors
  static const Color buttonPrimary = primary;
  static const Color buttonSecondary = secondary;
  static const Color buttonDisabled = Color(0xFFCBD5E1);
}
