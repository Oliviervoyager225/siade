import 'package:flutter/material.dart';
import '../utils/responsive_utils.dart';

extension ResponsiveContext on BuildContext {
  ResponsiveUtils get responsive => ResponsiveUtils(this);

  // Raccourcis rapides
  double get screenWidth => MediaQuery.of(this).size.width;
  double get screenHeight => MediaQuery.of(this).size.height;
}
