import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/app/router/app_routes.dart';
import 'package:weather_app/core/dependency_injection/dependency_injection.dart';
import 'package:weather_app/features/error/error_screen.dart';
import 'package:weather_app/features/home/logic/home_cubit.dart';
import 'package:weather_app/features/home/ui/home_screen.dart';
import 'package:weather_app/features/init/init_screen.dart';
import 'package:weather_app/features/search/data/models/weather_model.dart';
import 'package:weather_app/features/search/logic/search_cubit.dart';
import 'package:weather_app/features/search/ui/search_screen.dart';

class AppRouter {
  AppRouter._();

  static Route onGeneratedRoute(RouteSettings settings) {
    switch (AppRoutes.fromRoute(settings.name)) {
      case AppRoutes.home:
        final WeatherModel weather = settings.arguments as WeatherModel;
        return MaterialPageRoute(
          builder: (context) => BlocProvider(
            create: (context) => DependencyInjection.getIt<HomeCubit>(param1: weather.name),
            child: HomeScreen(weather),
          ),
        );
      case AppRoutes.init:
        return MaterialPageRoute(builder: (context) => InitScreen());
      case AppRoutes.search:
        return MaterialPageRoute(
          builder: (context) => BlocProvider(create: (context) => DependencyInjection.getIt<SearchCubit>(), child: SearchScreen()),
        );
      default:
        return MaterialPageRoute(builder: (context) => ErrorScreen());
    }
  }
}
