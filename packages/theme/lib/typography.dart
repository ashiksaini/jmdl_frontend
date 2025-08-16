import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

TextTheme createTextTheme({
  required String bodyFont,
  required String displayFont,
}) {
  final TextTheme bodyTextTheme = GoogleFonts.getTextTheme(bodyFont);

  final TextTheme displayTextTheme = GoogleFonts.getTextTheme(displayFont);

  return displayTextTheme.copyWith(
    bodyLarge: bodyTextTheme.bodyLarge,
    bodyMedium: bodyTextTheme.bodyMedium,
    bodySmall: bodyTextTheme.bodySmall,
    labelLarge: bodyTextTheme.labelLarge,
    labelMedium: bodyTextTheme.labelMedium,
    labelSmall: bodyTextTheme.labelSmall,
  );
}
