import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = "https://backend-for-workspace-gui.onrender.com";

  static Future<Map<String, dynamic>> register(String email, String password) async {
    final res = await http.post(
      Uri.parse("$baseUrl/register"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"email": email, "password": password}),
    );
    return jsonDecode(res.body);
  }

  static Future<Map<String, dynamic>> login(String email, String password) async {
    final res = await http.post(
      Uri.parse("$baseUrl/login"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"email": email, "password": password}),
    );

    return {
      "status": res.statusCode,
      "body": jsonDecode(res.body)
    };
  }

  static Future<Map<String, dynamic>> me() async {
    final res = await http.get(Uri.parse("$baseUrl/me"));
    return jsonDecode(res.body);
  }

  static Future<void> logout() async {
    await http.post(Uri.parse("$baseUrl/logout"));
  }
}
