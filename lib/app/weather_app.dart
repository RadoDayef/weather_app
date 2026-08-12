import 'package:flutter/material.dart';
import 'package:weather_app/app/router/app_router.dart';
import 'package:weather_app/app/theming/app_theme.dart';
import 'package:weather_app/core/utils/constants/app_constants.dart';

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(theme: AppTheme.theme, darkTheme: AppTheme.theme, title: AppConstants.appName, debugShowCheckedModeBanner: false, onGenerateRoute: AppRouter.onGeneratedRoute);
  }
}
