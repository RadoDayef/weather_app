part of 'search_cubit.dart';

abstract class SearchState {}

class SearchInitial extends SearchState {}

class SearchLoading extends SearchState {}

class SearchSuccess extends SearchState {
  final List<WeatherModel> weathers;

  SearchSuccess(this.weathers);
}

class SearchFailure extends SearchState {
  final String message;

  SearchFailure(this.message);
}
