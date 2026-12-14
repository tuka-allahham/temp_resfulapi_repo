import 'package:dio/dio.dart';
import '../model/user_model.dart';

class UserService {
  final Dio dio;

  UserService({required this.dio});

  Future<UserModel> getUser(int userId) async {
    final response = await dio.get(
      'https://fakestoreapi.com/users/$userId',
    );

    return UserModel.fromMap(response.data);
  }
}