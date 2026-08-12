import 'package:dio/dio.dart';
import 'package:weather_app/core/networking/api_result.dart';
import 'package:weather_app/core/networking/end_points.dart';
import 'package:weather_app/features/search/data/models/weather_model.dart';

class SearchRepo {
  final Dio _dio;

  SearchRepo(this._dio);

  Future<ApiResult<List<WeatherModel>>> searchForWeather(String search) async {
    try {
      final Response response = await _dio.get("${EndPoints.weatherSearch}?q=$search");
      List<WeatherModel> weathers = response.data.map<WeatherModel>((e) => WeatherModel.fromJson(e)).toList();
      return ApiResultSuccess(weathers);
    } catch (exception) {
      return ApiResultFailure(exception.toString());
    }
  }
}
