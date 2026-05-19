import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/networking/api_error_handler.dart';

import '../data/models/login_request_body.dart';
import '../data/repos/auth_repo.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {

  final AuthRepo authRepo;

  LoginCubit(this.authRepo)
      : super(LoginInitial());

  void login(

      LoginRequestBody requestBody,

      ) async {

    emit(LoginLoading());

    try {

      await authRepo.login(requestBody);

      emit(LoginSuccess());

    } catch (e) {

      if (e is DioException) {

        emit(
          LoginError(
            ApiErrorHandler.handle(e),
          ),
        );
      } else {

        emit(
          LoginError(
            'Something went wrong',
          ),
        );
      }
    }
  }
}