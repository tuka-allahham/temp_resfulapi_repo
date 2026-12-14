import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';

import 'service/token_storage.dart';
import 'service/auth_service.dart';
import 'service/user_service.dart';

final getIt = GetIt.instance;

void setupLocator() {
  getIt.registerLazySingleton<Dio>(() => Dio());

  getIt.registerLazySingleton<TokenStorage>(
    () => TokenStorage(),
  );

  getIt.registerLazySingleton<AuthService>(
    () => AuthService(
      dio: getIt<Dio>(),
      tokenStorage: getIt<TokenStorage>(),
    ),
  );

  getIt.registerLazySingleton<UserService>(
    () => UserService(
      dio: getIt<Dio>(),
    ),
  );
}