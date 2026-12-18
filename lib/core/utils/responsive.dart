import 'package:flutter/material.dart';

/// breakpoints for the web layout.
class Responsive {
  static const double mobileMax = 700;
  static const double tabletMax = 1100;
  static const double contentMaxWidth = 1240;

  static bool isMobile(BuildContext c) =>
      MediaQuery.sizeOf(c).width < mobileMax;
  static bool isTablet(BuildContext c) {
    final w = MediaQuery.sizeOf(c).width;
    return w >= mobileMax && w < tabletMax;
  }

  static bool isDesktop(BuildContext c) =>
      MediaQuery.sizeOf(c).width >= tabletMax;

  static T value<T>(
    BuildContext c, {
    required T mobile,
    T? tablet,
    required T desktop,
  }) {
    if (isDesktop(c)) return desktop;
    if (isTablet(c)) return tablet ?? desktop;
    return mobile;
  }

  /// Horizontal page padding that grows with the screen.
  static double hPad(BuildContext c) =>
      value(c, mobile: 20.0, tablet: 32.0, desktop: 48.0);
}
