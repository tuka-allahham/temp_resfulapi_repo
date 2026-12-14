import 'package:auth_flow/locator.dart';
import 'package:auth_flow/service/login_service.dart';
import 'package:auth_flow/service/token_storage.dart';
import 'package:auth_flow/service/user_service.dart';
import 'package:material_ui/material_ui.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  setupLocator();

  final token = await
  getIt<TokenStorage>().getToken() ?? '';

  runApp(MyApp(isLoggedIn: token.isEmpty));
}

class MyApp extends StatelessWidget {
  final bool isLoggedIn;

  const new({super.key, required this.isLoggedIn});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: isLoggedIn ?
      UserInfoPage() :LogInPage()
      );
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
                  if (await getIt<AuthService>().login(username.text, password.text)) {
                    Navigator.pushReplacement(
                      // ignore: use_build_context_synchronously
                      context,
                       MaterialPageRoute(builder: (context) => UserInfoPage()),);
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
        future: getIt<TokenStorage>().getToken().then(
          (token) => getIt<UserService>().getUser(token ?? ''),),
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
          await getIt<AuthService>().logout();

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
