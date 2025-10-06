import 'package:flutter/material.dart';

class ResponsiveUtils {
  final BuildContext context;

  ResponsiveUtils(this.context);

  // Dimensions de l'écran
  double get screenWidth => MediaQuery.of(context).size.width;
  double get screenHeight => MediaQuery.of(context).size.height;

  // Largeur responsive (pourcentage de la largeur de l'écran)
  double width(double percentage) => screenWidth * (percentage / 100);

  // Hauteur responsive (pourcentage de la hauteur de l'écran)
  double height(double percentage) => screenHeight * (percentage / 100);

  // Taille de police responsive basée sur la largeur
  double fontSize(double size) => screenWidth * (size / 100);

  // Spacing responsive
  double spacing(double size) => screenWidth * (size / 100);

  // Padding responsive
  EdgeInsets paddingAll(double percentage) => EdgeInsets.all(width(percentage));

  EdgeInsets paddingSymmetric({double horizontal = 0, double vertical = 0}) {
    return EdgeInsets.symmetric(
      horizontal: width(horizontal),
      vertical: height(vertical),
    );
  }

  EdgeInsets paddingOnly({
    double left = 0,
    double top = 0,
    double right = 0,
    double bottom = 0,
  }) {
    return EdgeInsets.only(
      left: width(left),
      top: height(top),
      right: width(right),
      bottom: height(bottom),
    );
  }

  // Border radius responsive
  double radius(double size) => screenWidth * (size / 100);

  // Pour les icônes
  double iconSize(double size) => screenWidth * (size / 100);
}
