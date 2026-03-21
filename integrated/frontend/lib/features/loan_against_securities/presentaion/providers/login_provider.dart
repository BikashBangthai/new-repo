import 'package:flutter/material.dart';
import '../state/login_state.dart';
import '../../../../../../../core/utils/validators.dart';
import '../../../../../../../core/services/auth_api_service.dart';

/// Holds the authenticated session tokens so dialogs can read them.
class AuthSession {
  final String journeyId;
  final String identifyToken;
  final String customerName;
  final String customerId;
  final String maskedPhone;
  final String whatsappStatus; // ENABLED | NOT_REGISTERED

  const AuthSession({
    required this.journeyId,
    required this.identifyToken,
    required this.customerName,
    required this.customerId,
    required this.maskedPhone,
    required this.whatsappStatus,
  });
}

class LoginProvider extends ChangeNotifier {
  LoginState _state = const LoginState();
  LoginState get state => _state;

  AuthSession? _session;
  AuthSession? get session => _session;

  String? _apiError;
  String? get apiError => _apiError;

  void setPhone(String val) {
    final error = val.isEmpty ? null : Validators.phone(val);
    _state = _state.copyWith(phone: val, phoneError: error);
    notifyListeners();
  }

  void setIdentity(String val) {
    final error = _state.identifyByDob
        ? (val.length == 10 ? Validators.dob(val) : null)
        : Validators.pan(val);
    _state = _state.copyWith(identity: val, dobError: error);
    notifyListeners();
  }

  void setIdentifyByDob(bool val) {
    _state = _state.copyWith(identifyByDob: val, identity: '');
    notifyListeners();
  }

  void setConsentData(bool val) {
    _state = _state.copyWith(consentData: val);
    notifyListeners();
  }

  void setConsentMarketing(bool val) {
    _state = _state.copyWith(consentMarketing: val);
    notifyListeners();
  }

  Future<void> login() async {
    if (!_state.canLogin) return;

    _apiError = null;
    _state = _state.copyWith(status: LoginStatus.loading);
    notifyListeners();

    try {
      // Step 1: initialise journey
      final initRes = await AuthApiService.initJourney('LAS');
      final journeyId =
          (initRes['data'] as Map<String, dynamic>?)?['journeyId'] as String?;

      if (journeyId == null) {
        _setError('Failed to initialise session. Please try again.');
        return;
      }

      // Step 2: identify user
      final identifyRes = await AuthApiService.identifyUser(
        phone: _state.phone,
        pan: _state.identifyByDob ? null : _state.identity,
        dob: _state.identifyByDob ? _state.identity : null,
      );

      final identifyStatus = identifyRes['status'] as String?;
      if (identifyStatus != 'SUCCESS') {
        _setError(_friendlyIdentifyError(identifyStatus));
        return;
      }

      final identifyToken = identifyRes['identifyToken'] as String?;
      if (identifyToken == null) {
        _setError('Identification failed. Please check your details.');
        return;
      }

      final customerName = identifyRes['name'] as String? ?? 'Customer';
      final customerId = identifyRes['customerId']?.toString() ?? '';
      final whatsappStatus =
          identifyRes['whatsappBanking'] as String? ?? 'NOT_REGISTERED';

      final phone = _state.phone;
      final maskedPhone = phone.length >= 4
          ? '******${phone.substring(phone.length - 4)}'
          : phone;

      _session = AuthSession(
        journeyId: journeyId,
        identifyToken: identifyToken,
        customerName: customerName,
        customerId: customerId,
        maskedPhone: maskedPhone,
        whatsappStatus: whatsappStatus,
      );

      _state = _state.copyWith(status: LoginStatus.success);
    } catch (e) {
      _setError('Network error. Please check your connection and try again.');
    }

    notifyListeners();
  }

  void _setError(String msg) {
    _apiError = msg;
    _state = _state.copyWith(status: LoginStatus.idle);
    notifyListeners();
  }

  String _friendlyIdentifyError(String? status) {
    switch (status) {
      case 'NOT_FOUND':
        return 'No account found with the provided details.';
      case 'MISMATCH':
        return 'Details do not match our records. Please verify.';
      default:
        return 'Identification failed ($status). Please try again.';
    }
  }

  bool get isLoginSuccess => _state.status == LoginStatus.success;
}
