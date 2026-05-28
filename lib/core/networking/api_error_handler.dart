import 'package:dio/dio.dart';

class ApiErrorHandler {

  static String handle(DioException error) {

    switch (error.type) {

      case DioExceptionType.connectionTimeout:

        return 'Connection Timeout';

      case DioExceptionType.sendTimeout:

        return 'Send Timeout';

      case DioExceptionType.receiveTimeout:

        return 'Receive Timeout';

      case DioExceptionType.badResponse:

        return 'Server Error';

      case DioExceptionType.cancel:

        return 'Request Cancelled';

      case DioExceptionType.connectionError:

        return 'No Internet Connection';

      default:

        return 'Something went wrong';
    }
  }
}