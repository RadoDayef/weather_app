import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:weather_app/core/networking/dio_factory.dart';
import 'package:weather_app/core/networking/pexels_interceptor.dart';
import 'package:weather_app/core/networking/weather_interceptor.dart';
import 'package:weather_app/core/utils/constants/api_constants.dart';
import 'package:weather_app/features/home/data/home_repo.dart';
import 'package:weather_app/features/home/logic/home_cubit.dart';
import 'package:weather_app/features/search/data/search_repo.dart';
import 'package:weather_app/features/search/logic/search_cubit.dart';

class DependencyInjection {
  DependencyInjection._();

  static final GetIt getIt = GetIt.instance;

  static void setUp() {
    /// Dio
    getIt.registerLazySingleton<Dio>(() => DioFactory.create(ApiConstants.pexelsBaseUrl, PexelsInterceptor()), instanceName: "pexelsDio");
    getIt.registerLazySingleton<Dio>(() => DioFactory.create(ApiConstants.weatherBaseUrl, WeatherInterceptor()), instanceName: "weatherDio");

    /// Repos
    getIt.registerLazySingleton<SearchRepo>(() => SearchRepo(getIt<Dio>(instanceName: "weatherDio")));
    getIt.registerLazySingleton<HomeRepo>(() => HomeRepo(getIt<Dio>(instanceName: "pexelsDio"), getIt<Dio>(instanceName: "weatherDio")));

    /// Cubits
    getIt.registerFactory<SearchCubit>(() => SearchCubit(getIt<SearchRepo>()));
    getIt.registerFactoryParam<HomeCubit, String, void>((city, _) => HomeCubit(getIt<HomeRepo>(), city: city));
  }
}
