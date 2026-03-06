import 'dart:convert';
import 'package:http/http.dart' as http;

class AuthService {

  static String? token;

  static Future<void> initAuth() async {

    final response = await http.post(
      Uri.parse(
        "https://b2ae-2409-40e6-34-6983-6ec3-e3ef-908f-8e2c.ngrok-free.app/api/v1/auth/init"
      ),
      headers: {
        "Content-Type": "application/json",
        "X-journey-name": "LAS",
      },
    );

    if (response.statusCode == 200) {

      final body = jsonDecode(response.body);

      token = body["data"]["accessToken"];

      print("🔑 Auth Token Received: $token");

    } else {

      print("❌ Auth Init Failed: ${response.body}");
      throw Exception("Auth initialization failed");

    }
  }
}