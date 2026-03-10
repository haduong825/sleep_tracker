import 'package:flutter/material.dart';
import 'app_colors.dart';

/// App text theme — matches the Lora + Raleway design spec in UI_UX_DESIGN.md.
///
/// Display and Headline styles are designed for Lora (Serif). Until the Lora
/// font asset is added, they fall back to Raleway via [_displayFamily].
/// When Lora is available, change [_displayFamily] to `'Lora'` and register
/// the font in pubspec.yaml.
///
/// Title, Body and Label styles always use Raleway (Sans-Serif).
class AppTextTheme {
  AppTextTheme._();

  static const String _displayFamily = 'Lora';
  static const String _bodyFamily = 'Raleway';

  static const TextTheme lightTextTheme = TextTheme(
    // ── Display (Lora / bold serif) ────────────────────────────────────────
    // Rare usage: splash screens, hero numbers
    displayLarge: TextStyle(
      fontFamily: _displayFamily,
      fontSize: 57,
      fontWeight: FontWeight.w700, // Bold
      fontVariations: <FontVariation>[FontVariation('wght', 700)],
      letterSpacing: -0.5,
      height: 1.2,
      color: AppColors.textPrimary,
    ),
    displayMedium: TextStyle(
      fontFamily: _displayFamily,
      fontSize: 45,
      fontWeight: FontWeight.w700, // Bold
      fontVariations: <FontVariation>[FontVariation('wght', 700)],
      letterSpacing: -0.5,
      height: 1.2,
      color: AppColors.textPrimary,
    ),
    displaySmall: TextStyle(
      fontFamily: _displayFamily,
      fontSize: 36,
      fontWeight: FontWeight.w600, // SemiBold
      fontVariations: <FontVariation>[FontVariation('wght', 600)],
      letterSpacing: -0.5,
      height: 1.2,
      color: AppColors.textPrimary,
    ),

    // ── Headline (Lora / semi-bold serif) ──────────────────────────────────
    // Section headers, card headers, subsection headers
    headlineLarge: TextStyle(
      fontFamily: _displayFamily,
      fontSize: 32,
      fontWeight: FontWeight.w600, // SemiBold
      fontVariations: <FontVariation>[FontVariation('wght', 600)],
      letterSpacing: -0.5,
      height: 1.2,
      color: AppColors.textPrimary,
    ),
    headlineMedium: TextStyle(
      fontFamily: _displayFamily,
      fontSize: 28,
      fontWeight: FontWeight.w500, // Medium
      fontVariations: <FontVariation>[FontVariation('wght', 500)],
      letterSpacing: -0.5,
      height: 1.2,
      color: AppColors.textPrimary,
    ),
    headlineSmall: TextStyle(
      fontFamily: _displayFamily,
      fontSize: 24,
      fontWeight: FontWeight.w500, // Medium
      fontVariations: <FontVariation>[FontVariation('wght', 500)],
      letterSpacing: -0.5,
      height: 1.2,
      color: AppColors.textPrimary,
    ),

    // ── Title (Raleway / medium sans) ──────────────────────────────────────
    // List titles, card titles, compact titles
    titleLarge: TextStyle(
      fontFamily: _bodyFamily,
      fontSize: 22,
      fontWeight: FontWeight.w500, // Medium
      fontVariations: <FontVariation>[FontVariation('wght', 500)],
      letterSpacing: 0,
      height: 1.4,
      color: AppColors.textPrimary,
    ),
    titleMedium: TextStyle(
      fontFamily: _bodyFamily,
      fontSize: 16,
      fontWeight: FontWeight.w500, // Medium
      fontVariations: <FontVariation>[FontVariation('wght', 500)],
      letterSpacing: 0,
      height: 1.4,
      color: AppColors.textPrimary,
    ),
    titleSmall: TextStyle(
      fontFamily: _bodyFamily,
      fontSize: 14,
      fontWeight: FontWeight.w500, // Medium
      fontVariations: <FontVariation>[FontVariation('wght', 500)],
      letterSpacing: 0,
      height: 1.4,
      color: AppColors.textPrimary,
    ),

    // ── Body (Raleway / regular sans) ──────────────────────────────────────
    // Primary body, secondary body, captions and metadata
    bodyLarge: TextStyle(
      fontFamily: _bodyFamily,
      fontSize: 16,
      fontWeight: FontWeight.w400, // Regular
      letterSpacing: 0,
      height: 1.6,
      color: AppColors.textPrimary,
    ),
    bodyMedium: TextStyle(
      fontFamily: _bodyFamily,
      fontSize: 14,
      fontWeight: FontWeight.w400, // Regular
      letterSpacing: 0,
      height: 1.6,
      color: AppColors.textSecondary,
    ),
    bodySmall: TextStyle(
      fontFamily: _bodyFamily,
      fontSize: 12,
      fontWeight: FontWeight.w400, // Regular
      letterSpacing: 0,
      height: 1.6,
      color: AppColors.textTertiary,
    ),

    // ── Label (Raleway / semi-bold sans) ───────────────────────────────────
    // Buttons, tabs, chips, tiny labels
    labelLarge: TextStyle(
      fontFamily: _bodyFamily,
      fontSize: 14,
      fontWeight: FontWeight.w600, // SemiBold
      fontVariations: <FontVariation>[FontVariation('wght', 600)],
      letterSpacing: 0.5,
      height: 1.4,
      color: AppColors.textPrimary,
    ),
    labelMedium: TextStyle(
      fontFamily: _bodyFamily,
      fontSize: 12,
      fontWeight: FontWeight.w600, // SemiBold
      fontVariations: <FontVariation>[FontVariation('wght', 600)],
      letterSpacing: 0.5,
      height: 1.4,
      color: AppColors.textSecondary,
    ),
    labelSmall: TextStyle(
      fontFamily: _bodyFamily,
      fontSize: 11,
      fontWeight: FontWeight.w600, // SemiBold
      fontVariations: <FontVariation>[FontVariation('wght', 600)],
      letterSpacing: 0.5,
      height: 1.4,
      color: AppColors.textTertiary,
    ),
  );

  static TextTheme darkTextTheme = lightTextTheme
      .apply(
        bodyColor: AppColors.textPrimaryDark,
        displayColor: AppColors.textPrimaryDark,
      )
      .copyWith(
        bodyMedium: lightTextTheme.bodyMedium!.copyWith(
          color: AppColors.textSecondaryDark,
        ),
        bodySmall: lightTextTheme.bodySmall!.copyWith(
          color: AppColors.textTertiaryDark,
        ),
        labelMedium: lightTextTheme.labelMedium!.copyWith(
          color: AppColors.textSecondaryDark,
        ),
        labelSmall: lightTextTheme.labelSmall!.copyWith(
          color: AppColors.textTertiaryDark,
        ),
      );
}
