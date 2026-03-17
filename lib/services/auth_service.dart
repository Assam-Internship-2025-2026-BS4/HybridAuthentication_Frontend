import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart';

class AuthService {
  static String? token;

  static const String baseUrl =
      "https://chuck-hormic-caliginously.ngrok-free.dev/api/v1";

  
  static Future<void> initAuth() async {
    final response = await http.post(
      Uri.parse("$baseUrl/auth/app-login"),
      headers: {
        "Content-Type": "application/json",
        "X-Device-Id": "flutter-app",
        "X-journey-name": "LAS",
      },
      body: jsonEncode({"mobile": "9876543210"}),
    );

    debugPrint("Auth Response: ${response.body}");

    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      token = body["data"]["accessToken"];
      debugPrint("Stored Token: $token");
    } else {
      debugPrint("Auth failed: ${response.statusCode}");
    }
  }

  
  static String extractQrId(String url) {
    try {
      Uri uri = Uri.parse(url);
      return uri.queryParameters['qrId'] ?? uri.queryParameters['ulid'] ?? "";
    } catch (e) {
      return "";
    }
  }

  
  static Future<String?> validateQR(String qrId) async {
    final uri = Uri.parse(
      "$baseUrl/auth/qr/scan",
    ).replace(queryParameters: {"qrId": qrId});

    final response = await http.post(
      uri,
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
    );

    debugPrint("QR Scan Response: ${response.body}");

    final json = jsonDecode(response.body);

    if (json["status"]["code"] != "0000") {
      return null;
    }

    return "Login Approved";
  }
}
