part of 'home_cubit.dart';

abstract class HomeState {}

class HomeLoading extends HomeState {}

class HomeSuccess extends HomeState {
  final String url;
  final List<ForecastModel> forecasts;

  HomeSuccess(this.url, this.forecasts);
}

class HomeFailure extends HomeState {
  final String message;

  HomeFailure(this.message);
}
