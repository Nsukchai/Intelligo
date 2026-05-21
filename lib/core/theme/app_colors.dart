import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const Color background = Color(0xFFA8C4D4);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color primary = Color(0xFF3A9E4A);
  static const Color primaryDark = Color(0xFF2D7D39);
  static const Color headerBg = Color(0xFFFFFFFF);
  static const Color sectionBg = Color(0xFFFFFFFF);
  static const Color textPrimary = Color(0xFF1A1A2E);
  static const Color textSecondary = Color(0xFF5A6A7A);
  static const Color border = Color(0xFFCDD8E0);
  static const Color svgRegionDefault = Color(0xFFD0D8DC);
  static const Color svgRegionStroke = Color(0xFF8A9AA8);

  static const Map<int, Color> tempPalette = {
    -3: Color(0xFF185FA5),
    -2: Color(0xFF378ADD),
    -1: Color(0xFF85B7EB),
    0: Color(0xFFB5D4F4),
    1: Color(0xFFFAC775),
    2: Color(0xFFEF9F27),
    3: Color(0xFFBA7517),
  };

  static Color? tempColor(int level) => tempPalette[level.clamp(-3, 3)];
}
