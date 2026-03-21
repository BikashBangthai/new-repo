// ignore: avoid_web_libraries_in_flutter
import 'dart:html' as html;
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:loan_against_security/core/constants/colors.dart';
import 'package:loan_against_security/core/services/auth_api_service.dart';
import 'package:loan_against_security/features/loan_against_securities/presentaion/widgets/popups/otp_verification_dialog.dart';
import 'package:loan_against_security/features/loan_against_securities/presentaion/pages/dashboard_page.dart';

class WhatsappApprovalDialog extends StatelessWidget {
  final String phone;
  final String userName;
  final String customerId;
  final String journeyId;
  final String identifyToken;
  final String whatsappStatus;

  const WhatsappApprovalDialog({
    super.key,
    required this.phone,
    required this.userName,
    required this.customerId,
    required this.journeyId,
    required this.identifyToken,
    required this.whatsappStatus,
  });

  @override
  Widget build(BuildContext context) {
    if (whatsappStatus != 'ENABLED') {
      return OtpVerificationDialog(
        phone: phone,
        userName: userName,
        customerId: customerId,
        journeyId: journeyId,
        identifyToken: identifyToken,
      );
    }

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
              Align(
                alignment: Alignment.topRight,
                child: GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: const Icon(Icons.close, size: 22, color: Colors.black54),
                ),
              ),
              Container(
                width: 64, height: 64,
                decoration: const BoxDecoration(color: Color(0xFF25D366), shape: BoxShape.circle),
                child: const Icon(Icons.chat, color: Colors.white, size: 32),
              ),
              const SizedBox(height: 16),
              const Text('WhatsApp Enabled!',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: Colors.black87)),
              const SizedBox(height: 12),
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  style: const TextStyle(fontSize: 14, color: Colors.black54, height: 1.5),
                  children: [
                    const TextSpan(text: 'Your number '),
                    TextSpan(text: '+91 $phone',
                        style: const TextStyle(fontWeight: FontWeight.w700, color: Colors.black87)),
                    const TextSpan(text: ' is WhatsApp enabled. Would you like to approve via WhatsApp or receive an OTP?'),
                  ],
                ),
              ),
              const SizedBox(height: 28),

              // ── Continue with WhatsApp ─────────────────────────
              SizedBox(
                width: double.infinity, height: 48,
                child: ElevatedButton.icon(
                  onPressed: () async {
                    Navigator.pop(context);

                    // Step 1: Show loading while initialising session
                    showDialog(
                      context: context,
                      barrierDismissible: false,
                      builder: (_) => const Center(
                          child: CircularProgressIndicator(color: Color(0xFF25D366))),
                    );

                    try {
                      // Step 2: Init WhatsApp session ONCE here
                      final res = await AuthApiService.whatsappInit(
                        journeyId: journeyId,
                        identifyToken: identifyToken,
                      );

                      if (context.mounted) Navigator.pop(context); // close spinner

                      final status = res['status'] as String?;
                      if (status == 'INITIATED' || status == 'SUCCESS' ||
                          status == 'WHATSAPP_SENT' || status == 'PENDING') {

                        final sessionToken = res['sessionToken'] as String? ?? '';

                        // Step 3: Open WhatsApp chat in new tab — pass sessionToken as waToken
                        final base = html.window.location.origin;
                        final url = '$base/?'
                            'waToken=${Uri.encodeComponent(sessionToken)}'
                            '&waJourneyId=${Uri.encodeComponent(journeyId)}'
                            '&waName=${Uri.encodeComponent(userName)}'
                            '&waCustomerId=${Uri.encodeComponent(customerId)}'
                            '&waPhone=${Uri.encodeComponent(phone)}';
                        html.window.open(url, '_blank');

                        // Step 4: Show waiting dialog in THIS tab — polls status every 3s
                        if (context.mounted) {
                          showDialog(
                            context: context,
                            barrierDismissible: false,
                            builder: (_) => _WhatsappWaitingDialog(
                              sessionToken: sessionToken,
                              journeyId: journeyId,
                              userName: userName,
                              customerId: customerId,
                            ),
                          );
                        }
                      } else {
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                            content: Text('WhatsApp failed ($status). Please try OTP.'),
                            backgroundColor: Colors.red,
                          ));
                        }
                      }
                    } catch (e) {
                      if (context.mounted) {
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                          content: Text('Network error. Please try again.'),
                          backgroundColor: Colors.red,
                        ));
                      }
                    }
                  },
                  icon: const Icon(Icons.open_in_new, color: Colors.white, size: 18),
                  label: const Text('Continue with WhatsApp',
                      style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 15)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF25D366),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                ),
              ),
              const SizedBox(height: 12),

              // ── Get OTP Instead ────────────────────────────────
              SizedBox(
                width: double.infinity, height: 48,
                child: OutlinedButton.icon(
                  onPressed: () {
                    Navigator.pop(context);
                    showDialog(
                      context: context,
                      barrierDismissible: false,
                      builder: (context) => OtpVerificationDialog(
                        phone: phone, userName: userName, customerId: customerId,
                        journeyId: journeyId, identifyToken: identifyToken,
                      ),
                    );
                  },
                  icon: const Icon(Icons.message_outlined, color: AppColors.hdfcBlue, size: 18),
                  label: const Text('Get OTP Instead',
                      style: TextStyle(color: AppColors.hdfcBlue, fontWeight: FontWeight.w600, fontSize: 15)),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: AppColors.hdfcBlue),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Waiting dialog in original tab — polls every 3s for APPROVED/REJECTED ────
class _WhatsappWaitingDialog extends StatefulWidget {
  final String sessionToken;
  final String journeyId;
  final String userName;
  final String customerId;

  const _WhatsappWaitingDialog({
    required this.sessionToken,
    required this.journeyId,
    required this.userName,
    required this.customerId,
  });

  @override
  State<_WhatsappWaitingDialog> createState() => _WhatsappWaitingDialogState();
}

class _WhatsappWaitingDialogState extends State<_WhatsappWaitingDialog> {
  Timer? _pollTimer;
  int _pollCount = 0;
  bool _isDenied = false;
  bool _isError = false;
  String _statusText = 'Waiting for your response in WhatsApp tab…';

  @override
  void initState() {
    super.initState();
    // Start polling immediately
    _pollTimer = Timer.periodic(const Duration(seconds: 3), (_) => _poll());
  }

  @override
  void dispose() {
    _pollTimer?.cancel();
    super.dispose();
  }

  Future<void> _poll() async {
    _pollCount++;
    if (_pollCount > 200) {
      _pollTimer?.cancel();
      if (mounted) setState(() => _isError = true);
      return;
    }

    try {
      final res = await AuthApiService.whatsappStatus(
        sessionToken: widget.sessionToken,
        journeyId: widget.journeyId,
      );
      if (!mounted) return;

      final status = res['status'] as String?;
      print('WhatsApp poll status: $status'); // debug

      switch (status) {
        case 'APPROVED':
          _pollTimer?.cancel();
          // Redirect to dashboard in THIS tab
          Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(
              builder: (_) => DashboardPage(
                  userName: widget.userName,
                  customerId: widget.customerId),
            ),
            (route) => false,
          );
          break;
        case 'REJECTED':
        case 'DENIED':
          _pollTimer?.cancel();
          setState(() => _isDenied = true);
          await Future.delayed(const Duration(seconds: 2));
          if (mounted) Navigator.of(context).pop('denied');
          break;
        case 'EXPIRED':
        case 'JOURNEY_EXPIRED':
          _pollTimer?.cancel();
          setState(() => _isError = true);
          break;
        case 'VALIDATED':
          // Demo app validated — waiting for approve/deny
          if (mounted) setState(() => _statusText = 'WhatsApp validated. Tap Approve or Deny…');
          break;
        default:
          break;
      }
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      backgroundColor: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Align(
              alignment: Alignment.topRight,
              child: GestureDetector(
                onTap: () { _pollTimer?.cancel(); Navigator.pop(context); },
                child: const Icon(Icons.close, size: 22, color: Colors.black54),
              ),
            ),
            Container(
              width: 56, height: 56,
              decoration: const BoxDecoration(color: Color(0xFF25D366), shape: BoxShape.circle),
              child: const Icon(Icons.chat, color: Colors.white, size: 28),
            ),
            const SizedBox(height: 14),
            const Text('Waiting for WhatsApp Approval',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Colors.black87)),
            const SizedBox(height: 10),

            if (_isDenied) ...[
              const Icon(Icons.cancel, color: Colors.red, size: 48),
              const SizedBox(height: 8),
              const Text('Login Declined!',
                  style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 16)),
              const Text('Returning to login page…',
                  style: TextStyle(fontSize: 12, color: Colors.black54)),
            ] else if (_isError) ...[
              Icon(Icons.error_outline, color: Colors.red.shade400, size: 48),
              const SizedBox(height: 8),
              const Text('Session expired. Please try again.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 13, color: Colors.black54)),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(backgroundColor: AppColors.hdfcBlue),
                child: const Text('Go Back', style: TextStyle(color: Colors.white)),
              ),
            ] else ...[
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFFE8F5E9),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: const Color(0xFF25D366).withOpacity(0.4)),
                ),
                child: Column(
                  children: [
                    const Icon(Icons.open_in_new, color: Color(0xFF25D366), size: 28),
                    const SizedBox(height: 8),
                    const Text('A new tab has opened with the WhatsApp approval screen.',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Colors.black87)),
                    const SizedBox(height: 4),
                    const Text('Go to that tab and tap Approve or Deny.\nThis screen will update automatically.',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 12, color: Colors.black54, height: 1.5)),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(width: 18, height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2, color: Color(0xFF25D366))),
                  const SizedBox(width: 10),
                  Text(_statusText, style: const TextStyle(fontSize: 12, color: Colors.black54)),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
