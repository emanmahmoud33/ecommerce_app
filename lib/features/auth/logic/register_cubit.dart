import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/networking/api_error_handler.dart';
import '../data/models/register_request_body.dart';
import '../data/repos/auth_repo.dart';
import 'package:dio/dio.dart';
part 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {

  final AuthRepo authRepo;

  RegisterCubit(this.authRepo)
      : super(RegisterInitial());

  void register(

      RegisterRequestBody requestBody,

      ) async {

    emit(RegisterLoading());

    try {

      await authRepo.register(requestBody);

      emit(RegisterSuccess());

    } catch (e) {

      if (e is DioException) {

        emit(

          RegisterError(
            ApiErrorHandler.handle(e),
          ),
        );
      } else {
        emit(
          RegisterError(
            'Something went wrong',
          ),
        );
      }
    }
  }
}