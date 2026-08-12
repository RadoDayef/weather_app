import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:weather_app/core/networking/dio_factory.dart';
import 'package:weather_app/features/search/data/search_repo.dart';
import 'package:weather_app/features/search/logic/search_cubit.dart';

class DependencyInjection {
  DependencyInjection._();

  static final GetIt getIt = GetIt.instance;

  static void setUp() {
    /// Dio
    getIt.registerLazySingleton<Dio>(() => DioFactory.create());

    /// Repos
    getIt.registerLazySingleton<SearchRepo>(() => SearchRepo(getIt<Dio>()));

    /// Cubits
    getIt.registerFactory<SearchCubit>(() => SearchCubit(getIt<SearchRepo>()));
  }
}
