import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/core/networking/api_result.dart';
import 'package:weather_app/features/home/data/home_repo.dart';
import 'package:weather_app/features/home/data/models/forecast_model.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final String _city;
  final HomeRepo _repo;

  HomeCubit(this._repo, {required this._city}) : super(HomeLoading()) {
    getData();
  }

  void getData() async {
    ApiResult<String> urlResult = await _repo.getCityBackground(_city);
    if (urlResult is ApiResultSuccess<String>) {
      ApiResult<List<ForecastModel>> forecastsResult = await _repo.getForCast(_city);
      if (forecastsResult is ApiResultSuccess<List<ForecastModel>>) {
        emit(HomeSuccess(urlResult.data, forecastsResult.data));
      } else {
        emit(HomeFailure((forecastsResult as ApiResultFailure<String>).message));
      }
    } else {
      emit(HomeFailure((urlResult as ApiResultFailure<String>).message));
    }
  }
}
