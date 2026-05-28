import 'package:dio/dio.dart';

import 'api_constants.dart';
import 'auth_interceptor.dart';


class DioFactory {

  static Dio getDio() {

    Dio dio = Dio();

    dio.options = BaseOptions(

      baseUrl: ApiConstants.baseUrl,


      receiveDataWhenStatusError: true,

      connectTimeout: const Duration(seconds: 30),

      receiveTimeout: const Duration(seconds: 30),
    );

    dio.interceptors.add(

      AuthInterceptor(),
    );
    return dio;
  }
}