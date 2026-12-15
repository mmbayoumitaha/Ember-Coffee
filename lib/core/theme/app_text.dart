import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

/// Typography tokens from the EMBER design system.
/// Headlines: Barlow Condensed. Body & labels: Commissioner.
class AppText {
  AppText._();

  static TextStyle _barlow(double size, double line, double spacing) =>
      GoogleFonts.barlowCondensed(
        fontSize: size,
        height: line / size,
        letterSpacing: spacing,
        fontWeight: FontWeight.w700,
        color: AppColors.onSurface,
      );

  static TextStyle _commissioner(
    double size,
    double line,
    double spacing,
    FontWeight weight,
    Color color,
  ) =>
      GoogleFonts.commissioner(
        fontSize: size,
        height: line / size,
        letterSpacing: spacing,
        fontWeight: weight,
        color: color,
      );

  static TextStyle get displayMobile => _barlow(32, 34, 1.5);
  static TextStyle get headlineLg => _barlow(28, 30, 1);
  static TextStyle get headlineMd => _barlow(22, 26, 0.75);
  static TextStyle get titleLg => _barlow(18, 22, 0.75);

  static TextStyle get titleMd => _commissioner(
      15, 20, 0, FontWeight.w600, AppColors.onSurface);
  static TextStyle get bodyMd => _commissioner(
      14, 21, 0, FontWeight.w400, AppColors.onSurfaceVariant);
  static TextStyle get bodySm => _commissioner(
      13, 19, 0, FontWeight.w400, AppColors.onSurfaceVariant);

  static TextStyle get labelLg => _commissioner(
      13, 16, 1.5, FontWeight.w600, AppColors.onSurface);
  static TextStyle get labelMd => _commissioner(
      11, 14, 2, FontWeight.w600, AppColors.onSurfaceVariant);
  static TextStyle get labelSm => _commissioner(
      10, 12, 2.2, FontWeight.w600, AppColors.onSurfaceVariant);
}
