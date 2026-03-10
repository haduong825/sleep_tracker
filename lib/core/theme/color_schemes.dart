import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Light color scheme
const ColorScheme lightColorScheme = ColorScheme.light(
  primary: AppColors.primary,
  onPrimary: Colors.white,
  primaryContainer: AppColors.primaryLight,
  onPrimaryContainer: AppColors.primaryDark,
  secondary: AppColors.secondary,
  onSecondary: Colors.white,
  secondaryContainer: AppColors.secondaryLight,
  onSecondaryContainer: AppColors.secondaryDark,
  surface: AppColors.surface,
  onSurface: AppColors.textPrimary,
  onSurfaceVariant: AppColors.textSecondary,
  surfaceContainerLowest: AppColors.background,
  surfaceContainerLow: AppColors.background,
  surfaceContainer: AppColors.surfaceVariant,
  surfaceContainerHigh: Color(0xFFEAEEF4),
  surfaceContainerHighest: Color(0xFFE2E8F0),
  outline: AppColors.cardBorder,
  outlineVariant: Color(0xFFEDF0F5),
  error: AppColors.error,
  onError: Colors.white,
  brightness: Brightness.light,
);

/// Dark color scheme
const ColorScheme darkColorScheme = ColorScheme.dark(
  primary: AppColors.primaryLight,
  onPrimary: AppColors.textPrimary,
  primaryContainer: AppColors.primaryDark,
  onPrimaryContainer: Colors.white,
  secondary: AppColors.secondaryLight,
  onSecondary: AppColors.textPrimary,
  secondaryContainer: AppColors.secondaryDark,
  onSecondaryContainer: Colors.white,
  surface: AppColors.navyDark,
  onSurface: AppColors.textPrimaryDark,
  onSurfaceVariant: AppColors.textTertiaryDark,
  surfaceContainerLowest: Color(0xFF0A1021),
  surfaceContainerLow: Color(0xFF141D2F),
  surfaceContainer: AppColors.navyCard,
  surfaceContainerHigh: Color(0xFF263347),
  surfaceContainerHighest: Color(0xFF2E3D54),
  outline: Color(0xFF334155),
  outlineVariant: Color(0xFF1E2D3D),
  error: AppColors.error,
  onError: Colors.white,
  brightness: Brightness.dark,
);
