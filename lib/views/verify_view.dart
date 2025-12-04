import 'package:flutter/material.dart';
import 'package:workspace_gui/views/login_view.dart';

class VerifyPage extends StatelessWidget {
  final String email;

  const VerifyPage({super.key, required this.email});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SizedBox(
          width: 400,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Verify Your Email", style: TextStyle(fontSize: 28)),
              SizedBox(height: 10),
              Text("A verification link was sent to:"),
              Text(email, style: TextStyle(fontWeight: FontWeight.bold)),
              SizedBox(height: 20),
              Text(
                "After verifying, press Continue to go back and Login.",
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => LoginPage()),
                  );
                },
                child: Text("Continue to Login"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
