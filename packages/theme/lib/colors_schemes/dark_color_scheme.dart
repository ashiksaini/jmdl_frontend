import 'package:flutter/material.dart';
import 'package:jmdl_theme/colors/dark_colors.dart';

class DarkColorScheme {
  static ColorScheme darkScheme() {
    return const ColorScheme(
      brightness: Brightness.dark,
      primary: DarkColors.primary,
      onPrimary: DarkColors.onPrimary,
      primaryContainer: DarkColors.primaryContainer,
      onPrimaryContainer: DarkColors.onPrimaryContainer,
      secondary: DarkColors.secondary,
      onSecondary: DarkColors.onSecondary,
      secondaryContainer: DarkColors.secondaryContainer,
      onSecondaryContainer: DarkColors.onSecondaryContainer,
      tertiary: DarkColors.tertiary,
      onTertiary: DarkColors.onTertiary,
      tertiaryContainer: DarkColors.tertiaryContainer,
      onTertiaryContainer: DarkColors.onTertiaryContainer,
      error: DarkColors.error,
      onError: DarkColors.onError,
      errorContainer: DarkColors.errorContainer,
      onErrorContainer: DarkColors.onErrorContainer,
      surface: DarkColors.surface,
      onSurface: DarkColors.onSurface,
      outline: DarkColors.outline,
      outlineVariant: DarkColors.outlineVariant,
      shadow: Colors.black,
      scrim: Colors.black,
      inverseSurface: DarkColors.inverseSurface,
      inversePrimary: DarkColors.inversePrimary,
      surfaceTint: DarkColors.primary,
      surfaceDim: DarkColors.surfaceDim,
      surfaceBright: DarkColors.surfaceBright,
      surfaceContainerLowest: DarkColors.surfaceContainerLowest,
      surfaceContainerLow: DarkColors.surfaceContainerLow,
      surfaceContainer: DarkColors.surfaceContainer,
      surfaceContainerHigh: DarkColors.surfaceContainerHigh,
      surfaceContainerHighest: DarkColors.surfaceContainerHighest,
    );
  }
}
