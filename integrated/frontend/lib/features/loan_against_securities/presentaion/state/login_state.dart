enum LoginStatus { idle, loading, success, error }

class LoginState {
  final String phone;
  final String identity;
  final bool identifyByDob;
  final bool consentData;
  final bool consentMarketing;
  final LoginStatus status;
  final String? errorMessage;
  final String? phoneError;
  final String? dobError; // ← added

  const LoginState({
    this.phone = '',
    this.identity = '',
    this.identifyByDob = true,
    this.consentData = false,
    this.consentMarketing = false,
    this.status = LoginStatus.idle,
    this.errorMessage,
    this.phoneError,
    this.dobError, // ← added
  });

  bool get canLogin =>
      phone.length == 10 &&
      phoneError == null &&
      identity.isNotEmpty &&
      dobError == null && // ← added
      consentData;

  LoginState copyWith({
    String? phone,
    String? identity,
    bool? identifyByDob,
    bool? consentData,
    bool? consentMarketing,
    LoginStatus? status,
    String? errorMessage,
    String? phoneError,
    String? dobError, // ← added
  }) => LoginState(
    phone: phone ?? this.phone,
    identity: identity ?? this.identity,
    identifyByDob: identifyByDob ?? this.identifyByDob,
    consentData: consentData ?? this.consentData,
    consentMarketing: consentMarketing ?? this.consentMarketing,
    status: status ?? this.status,
    errorMessage: errorMessage ?? this.errorMessage,
    phoneError: phoneError,
    dobError: dobError, // ← added (no ?? so it can be cleared)
  );
}
