import 'package:material_ui/material_ui.dart';
import 'package:intro_to_restapi/service/todo_service.dart';

class TodoScreen extends StatelessWidget {
  const TodoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Todo Information'),
      ),
      body: Center(
        child: FutureBuilder(
          future: getTodo(1),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const CircularProgressIndicator();
            }

            if (snapshot.hasError) {
              return const Text('Error loading Todo');
            }

            if (snapshot.hasData) {
              final todo = snapshot.data!;

              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(todo.title),
                  Icon(
                    todo.completed
                        ? Icons.check_circle
                        : Icons.error,
                  ),
                ],
              );
            }

            return const SizedBox();
          },
        ),
      ),
    );
  }
}
