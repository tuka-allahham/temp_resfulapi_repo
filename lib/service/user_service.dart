import 'package:auth_flow/model/user_model.dart';
import 'package:dio/dio.dart';

class UserService {
  final Dio dio;

  UserService({required this.dio});

  Future<UserModel> getUser(String token) async {
    try {
      Response response = await dio.get(
        "https://dummyjson.com/auth/me",
        options: Options(
          headers: {
            "Authorization": "Bearer $token",
          },
        ),
      );

      UserModel user = UserModel.fromMap(response.data);
      return user;
    } catch (e) {
      print(e);
      rethrow;
    }
  }
}