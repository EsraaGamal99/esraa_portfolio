import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'app_colors.dart';

class AppTheme {
  static bool get _isAr => Intl.getCurrentLocale().startsWith('ar');


  static TextStyle heading({
    double size = 32,
    Color color = AppColor.charcoal,
    FontWeight weight = FontWeight.w600,
    FontStyle style = FontStyle.normal,
    double? height,
  }) =>
      _isAr
          ? GoogleFonts.amiri(
              fontSize: size + 2,
              color: color,
              fontWeight: weight == FontWeight.w600 ? FontWeight.w700 : weight,
              fontStyle: style,
              height: height,
            )
          : GoogleFonts.playfairDisplay(
              fontSize: size,
              color: color,
              fontWeight: weight,
              fontStyle: style,
              height: height,
            );

  /// Body: Poppins (Cairo for Arabic).
  static TextStyle body({
    double size = 14,
    Color color = AppColor.charcoal,
    FontWeight weight = FontWeight.w400,
    double? height,
    double? letterSpacing,
  }) =>
      _isAr
          ? GoogleFonts.cairo(
              fontSize: size,
              color: color,
              fontWeight: weight,
              height: height,
            )
          : GoogleFonts.poppins(
              fontSize: size,
              color: color,
              fontWeight: weight,
              height: height,
              letterSpacing: letterSpacing,
            );

  static ThemeData get light => ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColor.softBlush,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColor.mauvePurple,
          primary: AppColor.mauvePurple,
          secondary: AppColor.sageMint,
        ),
        textTheme: GoogleFonts.poppinsTextTheme(),
      );
}
