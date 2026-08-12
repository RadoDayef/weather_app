part of 'search_cubit.dart';

abstract class SearchState {}

final class SearchInitial extends SearchState {}

final class SearchLoading extends SearchState {}

final class SearchSuccess extends SearchState {
  List<WeatherModel> weathers;

  SearchSuccess(this.weathers);
}

final class SearchFailure extends SearchState {
  final String message;

  SearchFailure(this.message);
}
