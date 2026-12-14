import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

String token = "";

Future<bool> login(String username, String password) async {
  Dio dio = Dio();

  try {
    Response response = await dio.post(
      "https://dummyjson.com/auth/login",
      data: {
        "username": username,
        "password": password,
      },
    );

    token = response.data['accessToken'];

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('token', token);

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
  final prefs = await SharedPreferences.getInstance();

  await prefs.remove('token');

  token = '';
}