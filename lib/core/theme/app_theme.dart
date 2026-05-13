import 'package:flutter/material.dart';

import 'app_colors.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    scaffoldBackgroundColor: AppColors.white,

    primaryColor: AppColors.primaryColor,

    colorScheme: const ColorScheme.light(
      primary: AppColors.primaryColor,
    ),
  );
}