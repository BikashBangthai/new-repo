import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  // ── Backend URL ───────────────────────────────────────────────────────────
  // Android Emulator  → http://10.0.2.2:8080
  // Physical device   → http://YOUR_PC_IP:8080  (e.g. http://192.168.1.5:8080)
  static const String host = 'http://10.182.177.142:8080';
  static const String baseUrl = '$host/api/v1/auth';

  // ── QR Validate   POST /api/v1/auth/qr/validate ──────────────────────────
  static Future<Map<String, dynamic>> validateQR(
    String qrId,
    String journeyId,
  ) async {
    try {
      final response = await http
          .post(
            Uri.parse('$baseUrl/qr/validate'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({'qrId': qrId, 'journeyId': journeyId}),
          )
          .timeout(const Duration(seconds: 10));
      return jsonDecode(response.body);
    } catch (e) {
      return {'status': 'ERROR', 'message': e.toString()};
    }
  }

  // ── QR Approve   POST /api/v1/auth/qr/approve ────────────────────────────
  static Future<Map<String, dynamic>> approveQR({
    required String qrId,
    required String journeyId,
    required bool approved,
    String? customerId,
  }) async {
    try {
      final response = await http
          .post(
            Uri.parse('$baseUrl/qr/approve'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({
              'qrId': qrId,
              'journeyId': journeyId,
              'approved': approved,
              'customerId': customerId != null
                  ? int.tryParse(customerId)
                  : 1001,
            }),
          )
          .timeout(const Duration(seconds: 10));
      return jsonDecode(response.body);
    } catch (e) {
      return {'status': 'ERROR', 'message': e.toString()};
    }
  }

  // ── Check QR status (poll while dialog open) ─────────────────────────────
  static Future<Map<String, dynamic>> checkStatus(String qrId) async {
    try {
      final response = await http
          .post(
            Uri.parse('$baseUrl/qr/validate'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({'qrId': qrId, 'journeyId': ''}),
          )
          .timeout(const Duration(seconds: 10));
      return jsonDecode(response.body);
    } catch (e) {
      return {'status': 'ERROR'};
    }
  }
}
