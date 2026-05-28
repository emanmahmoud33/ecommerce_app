import 'package:dio/dio.dart';

import '../storage/secure_storage.dart';

import 'api_constants.dart';

class AuthInterceptor extends Interceptor {

  final Dio dio = Dio();

  @override
  void onRequest(

      RequestOptions options,

      RequestInterceptorHandler handler,

      ) async {

    final token =
    await SecureStorageService.getAccessToken();

    if (token != null) {

      options.headers['Authorization'] =
      'Bearer $token';
    }

    super.onRequest(options, handler);
  }

  @override
  void onError(

      DioException err,

      ErrorInterceptorHandler handler,

      ) async {

    if (err.response?.statusCode == 401) {

      try {

        final refreshToken =
        await SecureStorageService.getRefreshToken();

        final response = await dio.post(

          '${ApiConstants.baseUrl}'
              '${ApiConstants.refreshToken}',

          data: {

            'refreshToken': refreshToken,
          },
        );

        final newAccessToken =
        response.data['access_token'];

        final newRefreshToken =
        response.data['refresh_token'];

        await SecureStorageService.saveAccessToken(
          newAccessToken,
        );

        await SecureStorageService.saveRefreshToken(
          newRefreshToken,
        );

        err.requestOptions.headers['Authorization'] =
        'Bearer $newAccessToken';

        final clonedRequest = await dio.fetch(
          err.requestOptions,
        );

        return handler.resolve(
          clonedRequest,
        );

      } catch (e) {

        await SecureStorageService.clearTokens();

        return handler.reject(err);
      }
    }

    super.onError(err, handler);
  }
}