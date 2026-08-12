import 'package:dio/dio.dart';
import 'package:weather_app/core/utils/extensions/num_extensions.dart';

class DioFactory {
  DioFactory._();

  static Dio create(String baseUrl, Interceptor interceptor) {
    Dio dio = Dio(BaseOptions(connectTimeout: 45.sec, receiveTimeout: 45.sec, baseUrl: baseUrl, responseType: .json, contentType: Headers.jsonContentType));
    dio.interceptors.add(interceptor);
    return dio;
  }
}
