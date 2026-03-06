import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:http/http.dart' as http;
import '../screens/auth_service.dart';

class QRScannerDialog extends StatefulWidget {
  const QRScannerDialog({super.key});

  @override
  State<QRScannerDialog> createState() => _QRScannerDialogState();
}

class _QRScannerDialogState extends State<QRScannerDialog> {
  final MobileScannerController controller = MobileScannerController();
  bool _isScanned = false;

  final String baseUrl =
      "https://b2ae-2409-40e6-34-6983-6ec3-e3ef-908f-8e2c.ngrok-free.app/api/v1/auth/qr/validate";

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.all(20),

      child: Container(
        height: 400,

        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xFF13348B), width: 2),
        ),

        child: ClipRRect(
          borderRadius: BorderRadius.circular(18),

          child: Stack(
            children: [
              /// QR Scanner
              MobileScanner(
                controller: controller,
                onDetect: (capture) async {
                  if (_isScanned) return;

                  final barcodes = capture.barcodes;

                  if (barcodes.isEmpty) return;

                  setState(() {
                    _isScanned = true;
                  });

                  String rawQR = barcodes.first.rawValue ?? "";

                  debugPrint("📷 QR SCANNED");
                  debugPrint("🔗 QR VALUE: $rawQR");

                  String qrId = _extractQrId(rawQR);

                  debugPrint("🆔 Extracted QRID: $qrId");

                  if (qrId.isEmpty) {
                    _showResult("Invalid QR Code");
                    return;
                  }

                  await _validateQR(qrId);
                },
              ),

              Positioned(
                right: 10,
                top: 10,
                child: IconButton(
                  icon: const Icon(Icons.close, color: Colors.white),
                  onPressed: () => Navigator.pop(context),
                ),
              ),

              Center(
                child: Container(
                  width: 220,
                  height: 220,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Colors.white.withOpacity(0.5),
                      width: 2,
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Extract ULID
  String _extractQrId(String url) {
    try {
      Uri uri = Uri.parse(url);

      debugPrint("📑 Params: ${uri.queryParameters}");

      return uri.queryParameters['ulid'] ?? "";
    } catch (e) {
      debugPrint("❌ URL parse error $e");

      return "";
    }
  }

  /// Validate QR Flow
  Future<void> _validateQR(String qrId) async {
    controller.stop();

    try {
      /// Step 1: Initialize auth
      await AuthService.initAuth();

      String? token = AuthService.token;

      if (token == null) {
        _showResult("Auth initialization failed");
        return;
      }

      debugPrint("🔑 Using Token: $token");

      /// Step 2: Call Validate API
      final response = await http.post(
        Uri.parse("$baseUrl/$qrId"),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",

          "User-Agent": "Flutter-Mobile-App",

          "Authorization": "Bearer $token",
        },
      );

      debugPrint("📡 STATUS: ${response.statusCode}");
      debugPrint("📦 BODY: ${response.body}");

      if (!mounted) return;

      Navigator.pop(context);

      if (response.body.isEmpty) {
        _showResult("Server returned ${response.statusCode}");
        return;
      }

      final data = jsonDecode(response.body);

      String sessionId = data["sessionId"];
      String status = data["status"];
      bool valid = data["valid"];

      debugPrint("📊 RESPONSE:");
      debugPrint("SessionId: $sessionId");
      debugPrint("Status: $status");
      debugPrint("Valid: $valid");

      String message;

      switch (status) {
        case "VALID":
          message = "QR VALID\nApprove login on mobile.";
          break;

        case "EXPIRED":
          message = "QR EXPIRED\nPlease refresh QR.";
          break;

        case "APPROVED":
          message = "Login already approved.";
          break;

        default:
          message = "Status: $status";
      }

      _showResult(message);
    } catch (e) {
      debugPrint("❌ API ERROR: $e");

      if (!mounted) return;

      Navigator.pop(context);

      _showResult("Connection Error\n$e");
    }
  }

  void _showResult(String message) {
    showDialog(
      context: context,

      builder: (_) => AlertDialog(
        title: const Text("QR Validation Result"),
        content: Text(message),

        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}
