import 'package:flutter/material.dart';
import 'package:jmdl_theme/colors_schemes/dark_color_scheme.dart';
import 'package:jmdl_theme/colors_schemes/light_color_scheme.dart';
import 'package:jmdl_theme/typography.dart';

class MaterialTheme {

  const MaterialTheme({required this.textTheme, required this.colorScheme});

  /// Generic dark theme
  factory MaterialTheme.dark({
    String bodyFont = 'Roboto',
    String displayFont = 'Poppins',
  }) {
    
    final TextTheme textTheme = createTextTheme(
      bodyFont: bodyFont,
      displayFont: displayFont,
    );

    final ColorScheme colorScheme = DarkColorScheme.darkScheme();
    
    return MaterialTheme(
      textTheme: textTheme,
      colorScheme: colorScheme,
    );
  }

  /// Generic light theme
  factory MaterialTheme.light({
    String bodyFont = 'Roboto',
    String displayFont = 'Poppins',
  }) {

    final TextTheme textTheme = createTextTheme(
      bodyFont: bodyFont,
      displayFont: displayFont,
    );

    final ColorScheme colorScheme = LightColorSchemes.lightScheme();
    
    return MaterialTheme(
      textTheme: textTheme,
      colorScheme: colorScheme,
    );
  }

  ThemeData toThemeData() {
    return ThemeData(
      useMaterial3: true,
      brightness: colorScheme.brightness,
      colorScheme: colorScheme,
      textTheme: textTheme.apply(
        bodyColor: colorScheme.onSurface,
        displayColor: colorScheme.onSurface,
      ),
      scaffoldBackgroundColor: colorScheme.surface,
      canvasColor: colorScheme.surface,
    );
  }

  final TextTheme textTheme;
  final ColorScheme colorScheme;
}
