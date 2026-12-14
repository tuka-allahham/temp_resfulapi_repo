import 'package:dio/dio.dart';
import 'package:level_4_app/service/jwt_service.dart';
import 'token_storage.dart';


class AuthService {
  final Dio dio;
  final TokenStorage tokenStorage;
  Future<int> getUserId() async {
  final token = await tokenStorage.getToken();

  if (token == null) {
    throw Exception('Token not found');
  }

  final payload = JwtService().decodePayload(token);

  return payload['sub'];
}

  AuthService({
    required this.dio,
    required this.tokenStorage,
  });

  Future<void> login(String username, String password) async {
    final response = await dio.post(
      'https://fakestoreapi.com/auth/login',
      data: {
        'username': username,
        'password': password,
      },
    );

    final token = response.data['token'];

    await tokenStorage.saveToken(token);
    // ignore: avoid_print
    print('JWT Payload: ${JwtService().decodePayload(token)}');
    final payload = JwtService().decodePayload(token);
    // ignore: avoid_print
    print('jwt payload: $payload');
  }

  Future<void> logout() async {
    await tokenStorage.deleteToken();
  }
  
}