import 'package:auth_flow/service/login_service.dart';
import 'package:auth_flow/service/token_storage.dart';
import 'package:auth_flow/service/user_service.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;
void setupLocator() {
  getIt.registerLazySingleton<Dio>(() => Dio());
  getIt.registerLazySingleton<TokenStorage>( () => TokenStorage(),);
  getIt.registerLazySingleton<AuthService>(
  () => AuthService(
    dio: getIt<Dio>(),
    tokenStorage: getIt<TokenStorage>(),),);
    getIt.registerLazySingleton<UserService>( () => UserService(dio: getIt<Dio>(),),);
}