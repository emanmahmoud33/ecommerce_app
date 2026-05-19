import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import '../../features/auth/data/apis/auth_api_service.dart';
import '../../features/auth/data/repos/auth_repo.dart';
import 'networking/dio_factory.dart';

final getIt = GetIt.instance;

void setupGetIt() {

  getIt.registerLazySingleton<Dio>(

        () => DioFactory.getDio(),
  );

  getIt.registerLazySingleton<AuthApiService>(

        () => AuthApiService(),
  );

  getIt.registerLazySingleton<AuthRepo>(

        () => AuthRepo(
      getIt<AuthApiService>(),
    ),
  );
}