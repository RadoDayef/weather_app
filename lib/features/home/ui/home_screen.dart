import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/app/theming/app_colors.dart';
import 'package:weather_app/core/utils/extensions/context_extensions.dart';
import 'package:weather_app/core/utils/extensions/num_extensions.dart';
import 'package:weather_app/core/utils/extensions/widget_extensions.dart';
import 'package:weather_app/features/home/data/models/forecast_model.dart';
import 'package:weather_app/features/home/logic/home_cubit.dart';
import 'package:weather_app/features/search/data/models/weather_model.dart';

class HomeScreen extends StatelessWidget {
  final WeatherModel weather;

  const HomeScreen(this.weather, {super.key});

  @override
  Widget build(BuildContext context) {
    print("${DateTime.now().year}-${DateTime.now().month}-${DateTime.now().day}");
    return Container(
      width: .infinity,
      height: .infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(end: .bottomCenter, begin: .topCenter, colors: [AppColors.lightNavyColor, AppColors.lightNavyColor, AppColors.whiteColor]),
      ),
      child: Scaffold(
        backgroundColor: AppColors.transparentColor,
        body: Stack(
          alignment: .center,
          children: [
            BlocBuilder<HomeCubit, HomeState>(
              builder: (context, state) {
                if (state is HomeLoading) {
                  return CircularProgressIndicator().center;
                } else if (state is HomeSuccess) {
                  return CachedNetworkImage(
                    fit: .cover,
                    width: .infinity,
                    height: .infinity,
                    imageUrl: state.url,
                    placeholder: (context, url) => CircularProgressIndicator(),
                    errorWidget: (context, url, error) => Icon(Icons.error),
                  ).expanded.center;
                } else {
                  return Text((state as HomeFailure).message).center;
                }
              },
            ),
            Column(
              children: [
                SafeArea(
                  child: Align(
                    alignment: .centerRight,
                    child: Container(
                      padding: .all(12),
                      margin: .only(right: 16),
                      decoration: BoxDecoration(
                        color: AppColors.blueColor,
                        shape: .circle,
                        border: .all(color: AppColors.whiteColor),
                      ),
                      child: Icon(Icons.search, color: AppColors.whiteColor),
                    ),
                  ),
                ),
                Spacer(),
                BlocBuilder<HomeCubit, HomeState>(
                  builder: (context, state) {
                    if (state is HomeLoading) {
                      return CircularProgressIndicator().center;
                    } else if (state is HomeSuccess) {
                      ForecastModel forecasts = state.forecasts.first;
                      return Container(
                        width: .infinity,
                        margin: .all(16),
                        padding: .all(32),
                        decoration: BoxDecoration(color: AppColors.blackColor.withAlpha(175), borderRadius: .circular(16)),
                        child: Column(
                          children: [
                            Text(state.forecasts[0].date, style: TextStyle(color: AppColors.whiteColor.withAlpha(150), fontSize: 20)),
                            Text(
                              weather.name,
                              style: TextStyle(color: AppColors.whiteColor, fontSize: 24, fontWeight: .bold),
                            ),
                            Text(weather.country, style: TextStyle(color: AppColors.whiteColor.withAlpha(150), fontSize: 20)),
                            Icon(Icons.add),
                            Row(
                              mainAxisAlignment: .spaceBetween,
                              children: [
                                Text(forecasts.conditionText, style: TextStyle(color: AppColors.whiteColor, fontSize: 20)),
                                Text(
                                  "${forecasts.avgTempC.toString()}° C",
                                  style: TextStyle(color: AppColors.whiteColor, fontSize: 20, fontWeight: .bold),
                                ),
                              ],
                            ),
                            24.vGap,
                            Row(
                              mainAxisAlignment: .spaceAround,
                              children: [
                                Container(
                                  padding: .all(12),
                                  decoration: BoxDecoration(color: AppColors.redColor, borderRadius: .circular(16)),
                                  child: Text("Max: ${forecasts.maxTempC}° C", style: TextStyle(color: AppColors.whiteColor)),
                                ),
                                Container(
                                  padding: .all(12),
                                  decoration: BoxDecoration(color: AppColors.blueColor, borderRadius: .circular(16)),
                                  child: Text("Min: ${forecasts.minTempC}° C", style: TextStyle(color: AppColors.whiteColor)),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    } else {
                      return Text((state as HomeFailure).message).center;
                    }
                  },
                ),
                Spacer(),
                Container(
                  height: context.screenHeight * 0.25,
                  padding: .all(16),
                  decoration: BoxDecoration(
                    color: AppColors.blackColor.withAlpha(175),
                    borderRadius: .vertical(top: .circular(16)),
                  ),
                  child: Column(
                    children: [
                      Text(
                        "2 Day Forecast",
                        style: TextStyle(color: AppColors.whiteColor, fontWeight: .bold, fontSize: 24),
                      ),
                      24.vGap,
                      BlocBuilder<HomeCubit, HomeState>(
                        builder: (context, state) {
                          if (state is HomeLoading) {
                            return CircularProgressIndicator().center;
                          } else if (state is HomeSuccess) {
                            List<ForecastModel> forecasts = state.forecasts;
                            return ListView.separated(
                              itemCount: 2,
                              padding: .all(0),
                              itemBuilder: (_, int index) {
                                ForecastModel forecast = forecasts[index];
                                return Row(
                                  mainAxisAlignment: .spaceBetween,
                                  children: [
                                    Text(forecast.date, style: TextStyle(color: AppColors.whiteColor, fontSize: 18)),
                                    Text(forecast.conditionText, style: TextStyle(color: AppColors.whiteColor, fontSize: 18)),
                                    Text("${forecast.avgTempC}° C", style: TextStyle(color: AppColors.whiteColor, fontSize: 18)),
                                  ],
                                );
                              },
                              separatorBuilder: (_, _) {
                                return Divider(color: AppColors.whiteColor);
                              },
                            );
                          } else {
                            return Text((state as HomeFailure).message).center;
                          }
                        },
                      ).expanded,
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
