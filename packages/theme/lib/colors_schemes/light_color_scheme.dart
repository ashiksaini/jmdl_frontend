import 'package:flutter/material.dart';
import 'package:jmdl_theme/colors/light_colors.dart';

class LightColorSchemes {
  static ColorScheme lightScheme() {
    return const ColorScheme(
      brightness: Brightness.light,
      primary: LightColors.primary,
      onPrimary: LightColors.onPrimary,
      primaryContainer: LightColors.primaryContainer,
      onPrimaryContainer: LightColors.onPrimaryContainer,
      secondary: LightColors.secondary,
      onSecondary: LightColors.onSecondary,
      secondaryContainer: LightColors.secondaryContainer,
      onSecondaryContainer: LightColors.onSecondaryContainer,
      tertiary: LightColors.tertiary,
      onTertiary: LightColors.onTertiary,
      tertiaryContainer: LightColors.tertiaryContainer,
      onTertiaryContainer: LightColors.onTertiaryContainer,
      error: LightColors.error,
      onError: LightColors.onError,
      errorContainer: LightColors.errorContainer,
      onErrorContainer: LightColors.onErrorContainer,
      surface: LightColors.surface,
      onSurface: LightColors.onSurface,
      outline: LightColors.outline,
      outlineVariant: LightColors.outlineVariant,
      shadow: Colors.black,
      scrim: Colors.black,
      inverseSurface: LightColors.inverseSurface,
      inversePrimary: LightColors.inversePrimary,
      surfaceTint: LightColors.primary,
      surfaceDim: LightColors.surfaceDim,
      surfaceBright: LightColors.surfaceBright,
      surfaceContainerLowest: LightColors.surfaceContainerLowest,
      surfaceContainerLow: LightColors.surfaceContainerLow,
      surfaceContainer: LightColors.surfaceContainer,
      surfaceContainerHigh: LightColors.surfaceContainerHigh,
      surfaceContainerHighest: LightColors.surfaceContainerHighest,
    );
  }
}
