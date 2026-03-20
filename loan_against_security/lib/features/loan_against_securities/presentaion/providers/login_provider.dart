import 'package:flutter/material.dart';
import '../state/login_state.dart';
import '../../../../../../../core/utils/validators.dart';

class LoginProvider extends ChangeNotifier {
  LoginState _state = const LoginState();
  LoginState get state => _state;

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
    _state = _state.copyWith(status: LoginStatus.loading);
    notifyListeners();
    await Future.delayed(const Duration(seconds: 1));
    _state = _state.copyWith(status: LoginStatus.success);
    notifyListeners();
  }

  // ── Navigate to dashboard after success ──────────────
  bool get isLoginSuccess => _state.status == LoginStatus.success;
}