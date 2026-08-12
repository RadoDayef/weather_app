import 'package:flutter/material.dart';
import 'package:weather_app/app/router/app_routes.dart';
import 'package:weather_app/app/theming/app_colors.dart';
import 'package:weather_app/core/utils/constants/app_constants.dart';
import 'package:weather_app/core/utils/constants/image_constants.dart';
import 'package:weather_app/core/utils/extensions/context_extensions.dart';
import 'package:weather_app/core/utils/extensions/num_extensions.dart';

class InitScreen extends StatelessWidget {
  const InitScreen({super.key});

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
            children: [
              Spacer(),
              Image.asset(ImageConstants.weather, width: context.screenWidth * 0.8),
              Text(AppConstants.appName, style: TextStyle(fontSize: 36, fontWeight: .bold)),
              Text(
                AppConstants.appSlogan,
                style: TextStyle(color: AppColors.blackColor.withAlpha(75), fontSize: 16, decoration: .underline),
              ),
              Spacer(),
              InkWell(
                onTap: () => Navigator.of(context).pushReplacementNamed(AppRoutes.search.route),
                child: Container(
                  padding: .symmetric(horizontal: 16, vertical: 6),
                  decoration: BoxDecoration(color: AppColors.lightNavyColor, borderRadius: .circular(12)),
                  child: Text(
                    "Let's Start",
                    style: TextStyle(color: AppColors.whiteColor, fontWeight: .bold, fontSize: 24),
                  ),
                ),
              ),
              24.vGap,
            ],
          ),
        ),
      ),
    );
  }
}
