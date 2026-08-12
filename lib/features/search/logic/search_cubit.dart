import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/core/networking/api_result.dart';
import 'package:weather_app/features/search/data/models/weather_model.dart';
import 'package:weather_app/features/search/data/search_repo.dart';

part 'search_state.dart';

class SearchCubit extends Cubit<SearchState> {
  final SearchRepo _repo;

  SearchCubit(this._repo) : super(SearchInitial());

  TextEditingController searchController = TextEditingController();

  void searchForWeather() async {
    emit(SearchLoading());
    ApiResult<List<WeatherModel>> result = await _repo.searchForWeather(searchController.text);
    if (result is ApiResultSuccess<List<WeatherModel>>) {
      emit(SearchSuccess(result.data));
    } else {
      emit(SearchFailure((result as ApiResultFailure<List<WeatherModel>>).message));
    }
  }
}
