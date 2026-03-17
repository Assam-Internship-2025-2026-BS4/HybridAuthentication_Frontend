import 'package:flutter/foundation.dart';
import 'auth_service.dart';

class QRScannerService {

  static String extractQrId(String rawQR) {
    String qrId = AuthService.extractQrId(rawQR);
    debugPrint("Extracted QRID: $qrId");
    return qrId;
  }

  
  static Future<String?> validateQr(String qrId) async {
    try {
      final sessionId = await AuthService.validateQR(qrId);

      debugPrint("QR validated. SessionId: $sessionId");

      return sessionId;
    } catch (e) {
      debugPrint("Validation Error: $e");
      return null;
    }
  }

  
}