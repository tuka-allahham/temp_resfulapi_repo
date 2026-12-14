import 'package:dio/dio.dart';
import 'package:auth_flow/service/token_storage.dart';

class AuthService {
  final Dio dio;
  final TokenStorage tokenStorage;

  AuthService({
    required this.dio,
    required this.tokenStorage,
  });

  Future<bool> login(String username, String password) async {
    try {
      Response response = await dio.post(
        "https://dummyjson.com/auth/login",
        data: {
          "username": username,
          "password": password,
        },
      );

      String token = response.data['accessToken'];

      await tokenStorage.saveToken(token);

      // ignore: avoid_print
      print(response.data);
      return true;
    } catch (e) {
      // ignore: avoid_print
      print(e);
      return false;
    }
  }

  Future<void> logout() async {
    await tokenStorage.deleteToken();
  }
}