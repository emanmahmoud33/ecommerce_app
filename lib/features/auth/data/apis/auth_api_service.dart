import 'package:dio/dio.dart';

import '../../../../core/networking/api_constants.dart';
import '../../../../core/networking/dio_factory.dart';

import '../models/login_request_body.dart';
import '../models/login_response_body.dart';
import '../models/refresh_token_request_body.dart';
import '../models/register_request_body.dart';
import '../models/register_response_body.dart';

class AuthApiService {

  final Dio dio = DioFactory.getDio();

  Future<RegisterResponseBody> register(

      RegisterRequestBody requestBody,

      ) async {

    final response = await dio.post(

      ApiConstants.register,

      data: requestBody.toJson(),
    );

    return RegisterResponseBody.fromJson(
      response.data,
    );
  }
  Future<LoginResponseBody> login(

      LoginRequestBody requestBody,

      ) async {

    final response = await dio.post(

      ApiConstants.login,

      data: requestBody.toJson(),
    );

    return LoginResponseBody.fromJson(
      response.data,
    );



  }
  Future<LoginResponseBody> refreshToken(

      RefreshTokenRequestBody requestBody,

      ) async {

    final response = await dio.post(

      ApiConstants.refreshToken,

      data: requestBody.toJson(),
    );

    return LoginResponseBody.fromJson(
      response.data,
    );
  }
}