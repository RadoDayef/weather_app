import 'package:dio/dio.dart';
import 'package:weather_app/core/networking/api_result.dart';
import 'package:weather_app/core/networking/end_points.dart';
import 'package:weather_app/features/home/data/models/forecast_model.dart';

class HomeRepo {
  final Dio _pexelsDio, _weatherDio;

  HomeRepo(this._pexelsDio, this._weatherDio);

  Future<ApiResult<String>> getCityBackground(String city) async {
    try {
      final Response response = await _pexelsDio.get("${EndPoints.pexelsSearch}?query=$city");
      String background = response.data["photos"][0]["src"]["original"];
      return ApiResultSuccess(background);
    } catch (exception) {
      return ApiResultFailure(exception.toString());
    }
  }

  Future<ApiResult<List<ForecastModel>>> getForCast(String city) async {
    try {
      DateTime now = DateTime.now();
      String dt = "${now.year}-${now.month}-${now.day}";
      final Response response = await _weatherDio.get("${EndPoints.weatherForecast}?q=$city&days=3&dt=$dt");
      List<ForecastModel> forecasts = [ForecastModel.fromJson(response.data, 0), ForecastModel.fromJson(response.data, 1), ForecastModel.fromJson(response.data, 2)];
      return ApiResultSuccess(forecasts);
    } catch (exception) {
      return ApiResultFailure(exception.toString());
    }
  }
}
