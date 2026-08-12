import 'package:flutter/material.dart';
import 'package:weather_app/app/router/app_routes.dart';
import 'package:weather_app/app/theming/app_colors.dart';
import 'package:weather_app/core/utils/constants/image_constants.dart';
import 'package:weather_app/core/utils/extensions/context_extensions.dart';

class ErrorScreen extends StatelessWidget {
  const ErrorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: .infinity,
        height: .infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(end: .bottomCenter, begin: .topCenter, colors: [AppColors.lightNavyColor, AppColors.lightNavyColor, AppColors.whiteColor]),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: .center,
            children: [
              Image.asset(ImageConstants.weatherError, width: context.screenWidth * 0.8),
              Text("Route Not Found", style: TextStyle(fontSize: 24, fontWeight: .bold)),
              Text("Please try another route", style: TextStyle(color: AppColors.blackColor.withAlpha(75), fontSize: 16)),
            ],
          ),
        ),
      ),
      floatingActionButtonLocation: .endTop,
      floatingActionButton: InkWell(
        onTap: () => Navigator.of(context).pushReplacementNamed(AppRoutes.search.route),
        child: Container(
          padding: .all(12),
          decoration: BoxDecoration(
            shape: .circle,
            color: AppColors.whiteColor,
            boxShadow: [BoxShadow(color: AppColors.blackColor, offset: Offset(1, 1), blurRadius: 5, spreadRadius: 1)],
          ),
          child: Icon(Icons.search, color: AppColors.lightNavyColor),
        ),
      ),
    );
  }
}
