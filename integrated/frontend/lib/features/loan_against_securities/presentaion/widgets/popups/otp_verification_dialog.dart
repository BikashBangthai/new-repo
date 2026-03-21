import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:loan_against_security/core/constants/colors.dart';
import 'package:loan_against_security/core/services/auth_api_service.dart';
import 'package:loan_against_security/features/loan_against_securities/presentaion/pages/dashboard_page.dart';

class OtpVerificationDialog extends StatefulWidget {
  final String phone;
  final String userName;
  final String customerId;
  final String journeyId;
  final String identifyToken;

  const OtpVerificationDialog({
    super.key,
    required this.phone,
    required this.userName,
    required this.customerId,
    required this.journeyId,
    required this.identifyToken,
  });

  @override
  State<OtpVerificationDialog> createState() => _OtpVerificationDialogState();
}

class _OtpVerificationDialogState extends State<OtpVerificationDialog> {
  final List<TextEditingController> _controllers =
      List.generate(6, (_) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(6, (_) => FocusNode());

  String? _errorText;
  bool _isLoading = false;

  /// Session token returned by /api/v1/auth/otp/init
  String? _otpSessionToken;

  int _resendSeconds = 30;
  bool _canResend = false;

  @override
  void initState() {
    super.initState();
    _initOtp();
  }

  // ── Step 1: call OTP init to trigger SMS ──────────────────────────────────

  Future<void> _initOtp() async {
    try {
      final res = await AuthApiService.otpInit(
        journeyId: widget.journeyId,
        identifyToken: widget.identifyToken,
      );
      final status = res['status'] as String?;
      if (status == 'OTP_SENT' || status == 'SUCCESS' || status == 'OTP_INITIATED') {
        _otpSessionToken = res['sessionToken'] as String?;
        _startResendTimer();
      } else {
        if (mounted) {
          setState(() => _errorText = 'Failed to send OTP ($status). Tap resend.');
          _startResendTimer();
        }
      }
    } catch (e) {
      if (mounted) {
        setState(() => _errorText = 'Network error sending OTP. Tap resend.');
        _startResendTimer();
      }
    }
  }

  void _startResendTimer() {
    setState(() {
      _resendSeconds = 30;
      _canResend = false;
    });
    Future.doWhile(() async {
      await Future.delayed(const Duration(seconds: 1));
      if (!mounted) return false;
      setState(() {
        if (_resendSeconds > 0) {
          _resendSeconds--;
        } else {
          _canResend = true;
        }
      });
      return mounted && !_canResend;
    });
  }

  void _resendOtp() {
    for (final c in _controllers) c.clear();
    _focusNodes[0].requestFocus();
    setState(() => _errorText = null);
    _initOtp();
  }

  @override
  void dispose() {
    for (final c in _controllers) c.dispose();
    for (final f in _focusNodes) f.dispose();
    super.dispose();
  }

  String get _otp => _controllers.map((c) => c.text).join();

  // ── Step 2: validate OTP ──────────────────────────────────────────────────

  Future<void> _verifyOtp() async {
    if (_otp.length < 6) {
      setState(() => _errorText = 'Please enter the 6-digit OTP');
      return;
    }
    if (_otpSessionToken == null) {
      setState(() => _errorText = 'Session expired. Please tap resend.');
      return;
    }

    setState(() {
      _isLoading = true;
      _errorText = null;
    });

    try {
      final res = await AuthApiService.otpValidate(
        sessionToken: _otpSessionToken!,
        journeyId: widget.journeyId,
        otp: _otp,
      );

      if (!mounted) return;

      final status = res['status'] as String?;

      if (status == 'APPROVED' || status == 'SUCCESS' || status == 'OTP_VALIDATED') {
        // Use name/customerId from backend response if available
        final resolvedName = (res['name'] as String?)?.isNotEmpty == true
            ? res['name'] as String
            : widget.userName;
        final resolvedId = (res['customerId'] as String?)?.isNotEmpty == true
            ? res['customerId'] as String
            : widget.customerId;
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(
            builder: (_) => DashboardPage(
              userName: resolvedName,
              customerId: resolvedId,
            ),
          ),
          (route) => false,
        );
      } else if (status == 'INVALID_OTP') {
        setState(() {
          _isLoading = false;
          _errorText = 'Incorrect OTP. Please try again.';
        });
      } else if (status == 'EXPIRED') {
        setState(() {
          _isLoading = false;
          _errorText = 'OTP expired. Please tap resend.';
        });
      } else {
        setState(() {
          _isLoading = false;
          _errorText = 'Verification failed ($status). Please try again.';
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isLoading = false;
          _errorText = 'Network error. Please check your connection.';
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      backgroundColor: Colors.white,
      child: SizedBox(
        width: 420,
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // ── Close ─────────────────────────────────────
              Align(
                alignment: Alignment.topRight,
                child: GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: const Icon(Icons.close, size: 22),
                ),
              ),

              // ── Icon ──────────────────────────────────────
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: AppColors.hdfcBlue.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.lock_outline,
                    color: AppColors.hdfcBlue, size: 32),
              ),
              const SizedBox(height: 16),

              // ── Title ─────────────────────────────────────
              const Text(
                'Enter OTP',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 8),

              // ── Subtitle ──────────────────────────────────
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  style: const TextStyle(fontSize: 13, color: Colors.black54),
                  children: [
                    const TextSpan(text: 'A 6-digit OTP has been sent to '),
                    TextSpan(
                      text: '+91 ${widget.phone}',
                      style: const TextStyle(
                          fontWeight: FontWeight.w700, color: Colors.black87),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),

              // ── 6 OTP boxes ───────────────────────────────
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(6, (index) {
                  return Container(
                    width: 48,
                    height: 56,
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    child: TextField(
                      controller: _controllers[index],
                      focusNode: _focusNodes[index],
                      textAlign: TextAlign.center,
                      keyboardType: TextInputType.number,
                      maxLength: 1,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      style: const TextStyle(
                          fontSize: 20, fontWeight: FontWeight.w700),
                      decoration: InputDecoration(
                        counterText: '',
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10)),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: const BorderSide(
                              color: AppColors.hdfcBlue, width: 2),
                        ),
                      ),
                      onChanged: (val) {
                        if (val.isNotEmpty && index < 5) {
                          _focusNodes[index + 1].requestFocus();
                        }
                        if (val.isEmpty && index > 0) {
                          _focusNodes[index - 1].requestFocus();
                        }
                        setState(() => _errorText = null);
                      },
                    ),
                  );
                }),
              ),

              if (_errorText != null) ...[
                const SizedBox(height: 8),
                Text(_errorText!,
                    style:
                        const TextStyle(color: Colors.red, fontSize: 12)),
              ],
              const SizedBox(height: 24),

              // ── Verify button ──────────────────────────────
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _verifyOtp,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.hdfcBlue,
                    foregroundColor: AppColors.white,
                  ),
                  child: _isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text('Verify OTP'),
                ),
              ),
              const SizedBox(height: 16),

              // ── Resend ────────────────────────────────────
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Didn't receive OTP? "),
                  _canResend
                      ? GestureDetector(
                          onTap: _resendOtp,
                          child: const Text(
                            'Resend',
                            style: TextStyle(
                                color: AppColors.hdfcBlue,
                                fontWeight: FontWeight.w600),
                          ),
                        )
                      : Text('Resend in ${_resendSeconds}s'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
