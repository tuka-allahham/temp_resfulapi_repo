import 'package:auth_flow/service/login_service.dart';
import 'package:auth_flow/service/user_service.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();
  token = prefs.getString('token') ?? '';

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: token.isEmpty ? LogInPage() : UserInfoPage());
  }
}

// ignore: must_be_immutable
class LogInPage extends StatelessWidget {
  new({super.key});

  TextEditingController username = TextEditingController();
  TextEditingController password = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          width: 300,
          height: 300,
          decoration: BoxDecoration(
            color: Colors.grey.shade200,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [BoxShadow(
              color: Colors.black,
              blurRadius: 17
            )]
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            spacing: 20,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
TextField(
  controller: username,
  decoration: InputDecoration(
    labelText: "Username",
    prefixIcon: Icon(Icons.person_outline),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
    ),
  ),
),

SizedBox(height: 18),

TextField(
  controller: password,
  obscureText: true,
  decoration: InputDecoration(
    labelText: "Password",
    prefixIcon: Icon(Icons.lock_outline),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
    ),
  ),
),
              ElevatedButton(
                onPressed: () async {
                  if (await login(username.text, password.text)) {
                    Navigator.push(
                      // ignore: use_build_context_synchronously
                      context,
                      MaterialPageRoute(builder: (context) => UserInfoPage()),
                    );
                  } else {
                    // ignore: use_build_context_synchronously
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("There is an Error")),
                    );
                  }
                },
                child: Text("Login"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class UserInfoPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
  child: Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      FutureBuilder(
        future: getUser(),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return Text(snapshot.data!.email);
          } else {
            return CircularProgressIndicator();
          }
        },
      ),
      ElevatedButton(
        onPressed: () async {
          await logout();

          Navigator.pushReplacement(
            // ignore: use_build_context_synchronously
            context,
            MaterialPageRoute(
              builder: (context) => LogInPage(),
            ),
          );
        },
        child: Text("Logout"),
      ),
    ],
  ),
),
    );
  }
}
