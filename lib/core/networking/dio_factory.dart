import 'package:dio/dio.dart';
import 'package:weather_app/core/networking/dio_interceptor.dart';
import 'package:weather_app/core/utils/constants/api_constants.dart';
import 'package:weather_app/core/utils/extensions/num_extensions.dart';

class DioFactory {
  DioFactory._();

  static Dio create() {
    Dio dio = Dio(BaseOptions(connectTimeout: 45.sec, receiveTimeout: 45.sec, baseUrl: ApiConstants.baseUrl, responseType: .json, contentType: Headers.jsonContentType));
    dio.interceptors.add(DioInterceptor());
    return dio;
  }
}
