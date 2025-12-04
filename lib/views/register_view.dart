import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';
import 'package:workspace_gui/views/login_view.dart';
import 'package:workspace_gui/views/verify_view.dart';
import '../api_service.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  String email = "";
  String password = "";
  String message = "";
  String _validatePassword(String password) {
    if (password.length < 8) {
      return 'Password must be longer than 8 characters.\n';
    }
    if (!password.contains(RegExp(r'[A-Z]'))) {
      return '• Uppercase letter is missing.\n';
    }
    if (!password.contains(RegExp(r'[a-z]'))) {
      return '• Lowercase letter is missing.\n';
    }
    if (!password.contains(RegExp(r'[0-9]'))) {
      return '• Digit is missing.\n';
    }
    if (!password.contains(RegExp(r'[!@#%^&*(),.?":{}|<>]'))) {
      return '• Special character is missing.\n';
    }
    return '';
  }

  bool validating() {
    if (EmailValidator.validate(email)) {
      String passwordError = _validatePassword(password);
      if (passwordError.isNotEmpty) {
        setState(() {
          message = "Password is not strong enough:\n$passwordError";
        });
        return false;
      }
    } else {
      setState(() => message = "Please enter a valid email address.");
      return false;
    }
    setState(() => message = "Registering...");
    return true;
  }

  Future<void> register() async {
    if (validating() == false) {
      return;
    }
    final res = await registration();
    setState(() => message = res["message"]);

    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => VerifyPage(email: email)),
    );
  }

  Future<Map<String, dynamic>> registration() async =>
      ApiService.register(email, password);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SizedBox(
          width: 350,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Register", style: TextStyle(fontSize: 32)),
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
              Text(message, style: TextStyle(color: Colors.red)),
              ElevatedButton(onPressed: register, child: Text("Register")),
              const SizedBox(height: 20),
              TextButton(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => LoginPage()),
                ),
                child: Text("Already have an account? Login"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
