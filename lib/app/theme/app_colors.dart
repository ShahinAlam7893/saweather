import 'package:flutter/material.dart';

abstract final class AppPalette{
  static const darkForest = Color(0xFF100C06);
  static const offWhite = Color(0xFFEEF1EA);
  static const olive = Color(0xFF5B4F35);
  static const sage = Color(0xFFABB8A3);
  static const earthBrown = Color(0xFF966427);
  static const mutedTeal = Color(0xFF6D8E8B);
  static const golden = Color(0xFFAE985B);
  static const green = Color(0xFF718771);

  static const error = Color(0xFFB3261E);
  static const warning = Color(0xFFC98A1B);
}


class AppColors{
  const AppColors({
    required this.background,
    required this.surface,
    required this.primary,
    required this.secondary,
    required this.accent,
    required this.weatherInfo,
    required this.textPrimary,
    required this.textSecondary,
    required this.border,
    required this.success,
    required this.warning,
    required this.error,

  });
  final Color background;
  final Color surface;
  final Color primary;
  final Color secondary;
  final Color accent;
  final Color weatherInfo;
  final Color textPrimary;
  final Color textSecondary;
  final Color border;
  final Color success;
  final Color warning;
  final Color error;


 static const light = AppColors(
    background: AppPalette.offWhite,
    surface: Colors.white,
    primary: AppPalette.olive,
    secondary: AppPalette.sage,
    accent: AppPalette.earthBrown,
    weatherInfo: AppPalette.mutedTeal,
    textPrimary: AppPalette.darkForest,
    textSecondary: Color(0xFF5E5A50),
    border: Color(0xFFD5DACE),
    success: AppPalette.green,
    warning: AppPalette.warning,
    error: AppPalette.error,
  );

  static const dark = AppColors(
    background: AppPalette.darkForest,
    surface: Color(0xFF1B160D),
    primary: AppPalette.golden,
    secondary: AppPalette.olive,
    accent: AppPalette.earthBrown,
    weatherInfo: AppPalette.mutedTeal,
    textPrimary: AppPalette.offWhite,
    textSecondary: AppPalette.sage,
    border: Color(0xFF2E2819),
    success: AppPalette.green,
    warning: AppPalette.warning,
    error: Color(0xFFF2B8B5),
  );
}
