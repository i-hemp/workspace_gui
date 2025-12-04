import 'package:flutter/material.dart';
import 'package:workspace_gui/api_service.dart';
import 'package:workspace_gui/views/home_view.dart';
import 'package:workspace_gui/views/register_view.dart';
import 'package:workspace_gui/views/verify_view.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  String email = "";
  String password = "";
  String message = "";

  Future<void> login() async {
    final result = await ApiService.login(email, password);
    final status = result["status"];
    final body = result["body"];

    if (status == 403) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => VerifyPage(email: email)),
      );
      return;
    }

    if (status == 200) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => HomePage(email: email)),
        (route) => false,
      );
    } else {
      setState(() => message = body["message"]);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SizedBox(
          width: 350,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Login", style: TextStyle(fontSize: 32)),
              TextField(
                decoration: InputDecoration(labelText: "Email"),
                onChanged: (v) => email = v,
              ),
              TextField(
                decoration: InputDecoration(labelText: "Password"),
                obscureText: true,
                onChanged: (v) => password = v,
              ),
              const SizedBox(height: 20),
              ElevatedButton(onPressed: login, child: Text("Login")),
              Text(message, style: TextStyle(color: Colors.red)),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => RegisterPage()),
                  );
                },
                child: Text("Create Account"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
