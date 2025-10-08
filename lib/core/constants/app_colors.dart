import 'package:flutter/material.dart';

class AppColors {
  static const background = Color(0xFF1B1B1B);
  static const primary = Color(0xFF0B77C5);
  static const accent = Color(0xFF0B5FB7);
  static const textPrimary = Colors.white;
  static const textSecondary = Color(0xCCFFFFFF);
  // Couleurs du dégradé SIADE
  static const gradientDarkBlue = Color(0xFF000080);
  static const gradientMidBlue = Color(0xFF0084D6);
  static const gradientLightBlue = Color(0xFF81A3C5);
  static const gradientPink = Color(0xFFD47890);

  // Dégradé principal
  static const LinearGradient siadeGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      gradientDarkBlue,
      gradientMidBlue,
      gradientLightBlue,
      gradientPink,
    ],
    stops: [0.0, 0.4, 0.7, 1.0],
  );
}
