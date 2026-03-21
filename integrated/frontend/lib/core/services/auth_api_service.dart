import 'dart:convert';
import 'package:http/http.dart' as http;

/// Central service for all calls to the hybrid-auth-2.0 Spring Boot backend.
/// Base URL defaults to localhost:8080 – override [baseUrl] for production.
class AuthApiService {
  // ────────────────────────────────────────────────────────────────────────────
  // Configuration
  // ────────────────────────────────────────────────────────────────────────────

  static String baseUrl = 'http://localhost:8080';

  static const Duration _timeout = Duration(seconds: 15);

  static Map<String, String> get _headers => {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      };

  // ────────────────────────────────────────────────────────────────────────────
  // Auth journey init   POST /api/v1/auth/init
  // Returns { status: {...}, data: { journeyId, tokenType, expiresIn, journeyName } }
  // ────────────────────────────────────────────────────────────────────────────

  static Future<Map<String, dynamic>> initJourney(String journeyName) async {
    final uri = Uri.parse('$baseUrl/api/v1/auth/init');
    final res = await http
        .post(uri, headers: {..._headers, 'journeyName': journeyName})
        .timeout(_timeout);
    return _decode(res);
  }

  // ────────────────────────────────────────────────────────────────────────────
  // User identify   POST /api/v1/user/identify
  // Body: { phoneNumber, pan?, dob? }
  // Returns { status, identifyToken, customerId, name, whatsappBanking }
  // ────────────────────────────────────────────────────────────────────────────

  static Future<Map<String, dynamic>> identifyUser({
    required String phone,
    String? pan,
    String? dob,
  }) async {
    final uri = Uri.parse('$baseUrl/api/v1/user/identify');
    final body = <String, String>{'phoneNumber': phone};
    if (pan != null && pan.isNotEmpty) body['pan'] = pan;
    if (dob != null && dob.isNotEmpty) body['dob'] = dob;
    final res = await http
        .post(uri, headers: _headers, body: jsonEncode(body))
        .timeout(_timeout);
    return _decode(res);
  }

  // ────────────────────────────────────────────────────────────────────────────
  // OTP init   POST /api/v1/auth/otp/init
  // Body: { journeyId, identifyToken }
  // Returns { status, sessionToken }
  // ────────────────────────────────────────────────────────────────────────────

  static Future<Map<String, dynamic>> otpInit({
    required String journeyId,
    required String identifyToken,
  }) async {
    final uri = Uri.parse('$baseUrl/api/v1/auth/otp/init');
    final res = await http
        .post(uri,
            headers: _headers,
            body: jsonEncode({
              'journeyId': journeyId,
              'identifyToken': identifyToken,
            }))
        .timeout(_timeout);
    return _decode(res);
  }

  // ────────────────────────────────────────────────────────────────────────────
  // OTP validate   POST /api/v1/auth/otp/validate
  // Body: { sessionToken, journeyId, otp }
  // Returns { status, jwt }
  // ────────────────────────────────────────────────────────────────────────────

  static Future<Map<String, dynamic>> otpValidate({
    required String sessionToken,
    required String journeyId,
    required String otp,
  }) async {
    final uri = Uri.parse('$baseUrl/api/v1/auth/otp/validate');
    final res = await http
        .post(uri,
            headers: _headers,
            body: jsonEncode({
              'sessionToken': sessionToken,
              'journeyId': journeyId,
              'otp': otp,
            }))
        .timeout(_timeout);
    return _decode(res);
  }

  // ────────────────────────────────────────────────────────────────────────────
  // QR generate   POST /api/v1/auth/qr/generate
  // Body: { journeyId, journeyName, deviceId }
  // Returns { status, qrToken, deepLink, qrImageBase64? }
  // ────────────────────────────────────────────────────────────────────────────

  static Future<Map<String, dynamic>> qrGenerate({
    required String journeyId,
    required String journeyName,
    String deviceId = 'web-browser',
  }) async {
    final uri = Uri.parse('$baseUrl/api/v1/auth/qr/generate');
    final res = await http
        .post(uri,
            headers: {
              ..._headers,
              'User-Agent': 'FlutterApp/1.0',
            },
            body: jsonEncode({
              'journeyId': journeyId,
              'journeyName': journeyName,
              'deviceId': deviceId,
            }))
        .timeout(_timeout);
    return _decode(res);
  }

  // ────────────────────────────────────────────────────────────────────────────
  // QR validate (poll)   POST /api/v1/auth/qr/validate
  // Body: { qrToken }
  // Returns { status }  – PENDING | APPROVED | EXPIRED | DENIED
  // ────────────────────────────────────────────────────────────────────────────

  static Future<Map<String, dynamic>> qrValidate({
    required String qrToken,
    required String journeyId,
  }) async {
    final uri = Uri.parse('$baseUrl/api/v1/auth/qr/validate');
    final res = await http
        .post(uri,
            headers: _headers,
            body: jsonEncode({
              'qrId': qrToken,  // backend DTO field is qrId
              'journeyId': journeyId,
            }))
        .timeout(_timeout);
    return _decode(res);
  }

  // ────────────────────────────────────────────────────────────────────────────
  // WhatsApp init   POST /api/v1/auth/whatsapp/init
  // Body: { journeyId, identifyToken }
  // Returns { status, sessionToken }
  // ────────────────────────────────────────────────────────────────────────────

  static Future<Map<String, dynamic>> whatsappInit({
    required String journeyId,
    required String identifyToken,
  }) async {
    final uri = Uri.parse('$baseUrl/api/v1/auth/whatsapp/init');
    final res = await http
        .post(uri,
            headers: {
              ..._headers,
              'User-Agent': 'FlutterApp/1.0',
            },
            body: jsonEncode({
              'journeyId': journeyId,
              'identifyToken': identifyToken,
            }))
        .timeout(_timeout);
    return _decode(res);
  }

  // ────────────────────────────────────────────────────────────────────────────
  // WhatsApp validate (poll)   POST /api/v1/auth/whatsapp/validate
  // Body: { sessionToken, journeyId }
  // Returns { status }  – PENDING | APPROVED | DENIED | EXPIRED
  // ────────────────────────────────────────────────────────────────────────────

  static Future<Map<String, dynamic>> whatsappValidate({
    required String sessionToken,
    required String journeyId,
  }) async {
    final uri = Uri.parse('$baseUrl/api/v1/auth/whatsapp/validate');
    final res = await http
        .post(uri,
            headers: _headers,
            body: jsonEncode({
              'sessionToken': sessionToken,
              'journeyId': journeyId,
            }))
        .timeout(_timeout);
    return _decode(res);
  }

  // ────────────────────────────────────────────────────────────────────────────
  // Fetch user details   POST /api/v1/user/details/fetch
  // Header: Authorization: Bearer <jwt>
  // Returns { status, customerId, name, phoneNumber, dob, pan, whatsappBanking }
  // ────────────────────────────────────────────────────────────────────────────

  static Future<Map<String, dynamic>> fetchUserDetails(String jwt) async {
    final uri = Uri.parse('$baseUrl/api/v1/user/details/fetch');
    final res = await http
        .post(uri, headers: {
          ..._headers,
          'Authorization': 'Bearer $jwt',
        })
        .timeout(_timeout);
    return _decode(res);
  }


  // ── QR session status poll   POST /api/v1/auth/session/fetch ─────────────
  // Polls QR approval status — returns PENDING | APPROVED | REJECTED | EXPIRED
  static Future<Map<String, dynamic>> qrSessionFetch({
    required String qrId,
    required String journeyId,
  }) async {
    final uri = Uri.parse('$baseUrl/api/v1/auth/session/fetch');
    final res = await http
        .post(uri,
            headers: _headers,
            body: jsonEncode({
              'authId': qrId,
              'journeyId': journeyId,
            }))
        .timeout(_timeout);
    return _decode(res);
  }
  // ────────────────────────────────────────────────────────────────────────────
  // Internal helpers
  // ────────────────────────────────────────────────────────────────────────────

  static Map<String, dynamic> _decode(http.Response res) {
    try {
      final body = jsonDecode(res.body) as Map<String, dynamic>;
      return body;
    } catch (_) {
      return {'status': 'PARSE_ERROR', 'httpStatus': res.statusCode};
    }
  }
  // ── WhatsApp status (read-only poll) ─────────────────────────────────────
  static Future<Map<String, dynamic>> whatsappStatus({
    required String sessionToken,
    required String journeyId,
  }) async {
    final uri = Uri.parse('$baseUrl/api/v1/auth/whatsapp/status');
    final res = await http
        .post(uri,
            headers: _headers,
            body: jsonEncode({'sessionToken': sessionToken, 'journeyId': journeyId}))
        .timeout(_timeout);
    return _decode(res);
  }

  // ── WhatsApp approve ──────────────────────────────────────────────────────
  static Future<Map<String, dynamic>> whatsappApprove({
    required String sessionToken,
    required String journeyId,
  }) async {
    final uri = Uri.parse('$baseUrl/api/v1/auth/whatsapp/approve');
    final res = await http
        .post(uri,
            headers: _headers,
            body: jsonEncode({'sessionToken': sessionToken, 'journeyId': journeyId}))
        .timeout(_timeout);
    return _decode(res);
  }

  // ── WhatsApp deny ─────────────────────────────────────────────────────────
  static Future<Map<String, dynamic>> whatsappDeny({
    required String sessionToken,
    required String journeyId,
  }) async {
    final uri = Uri.parse('$baseUrl/api/v1/auth/whatsapp/deny');
    final res = await http
        .post(uri,
            headers: _headers,
            body: jsonEncode({'sessionToken': sessionToken, 'journeyId': journeyId}))
        .timeout(_timeout);
    return _decode(res);
  }

}
