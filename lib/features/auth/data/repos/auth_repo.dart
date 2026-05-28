import '../apis/auth_api_service.dart';

import '../models/login_request_body.dart';
import '../models/login_response_body.dart';
import '../models/refresh_token_request_body.dart';
import '../models/register_request_body.dart';
import '../models/register_response_body.dart';

class AuthRepo {

  final AuthApiService authApiService;

  AuthRepo(this.authApiService);

  Future<RegisterResponseBody> register(

      RegisterRequestBody requestBody,

      ) async {

    return await authApiService.register(
      requestBody,
    );
  }
  Future<LoginResponseBody> login(

      LoginRequestBody requestBody,

      ) async {

    return await authApiService.login(
      requestBody,
    );
  }
  Future<LoginResponseBody> refreshToken(

      RefreshTokenRequestBody requestBody,

      ) async {

    return await authApiService.refreshToken(
      requestBody,
    );
  }
}