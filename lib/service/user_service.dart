import 'package:dio/dio.dart';
import 'package:intro_to_restapi/model/user_model.dart';

Future<UserModel> getUser(int id) async {
  Dio dio = Dio();

  final response = await dio.get(
    'https://jsonplaceholder.typicode.com/users/$id',
  );

  UserModel user = UserModel.fromMap(response.data);

  return user;
}
Future<List<UserModel>> getUsers() async {
  Dio dio = Dio();

  final response = await dio.get(
    'https://jsonplaceholder.typicode.com/users',
  );

  List<UserModel> users = (response.data as List)
      .map((user) => UserModel.fromMap(user))
      .toList();

  return users;
}