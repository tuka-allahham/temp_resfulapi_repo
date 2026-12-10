import 'package:dio/dio.dart';
import 'package:intro_to_restapi/model/todo_model.dart';

Future<TodoModel> getTodo(int id) async {
  Dio dio = Dio();

  final response = await dio.get(
    "https://jsonplaceholder.typicode.com/todos/$id",
  );

  TodoModel todo = TodoModel.fromMap(response.data);

  return todo;
}