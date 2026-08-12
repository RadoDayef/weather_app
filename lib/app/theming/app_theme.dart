import 'package:flutter/material.dart';
import 'package:weather_app/app/theming/app_colors.dart';
import 'package:weather_app/core/utils/constants/fonts_constants.dart';

class AppTheme {
  AppTheme._();

  static ThemeData theme = ThemeData(brightness: .light, colorSchemeSeed: AppColors.lightNavyColor, fontFamily: FontsConstants.kadwa);
}
