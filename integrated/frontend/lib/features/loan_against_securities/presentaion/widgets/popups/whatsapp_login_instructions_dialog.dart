import 'dart:async';
// ignore: avoid_web_libraries_in_flutter
import 'dart:html' as html;
import 'package:flutter/material.dart';
import 'package:loan_against_security/features/loan_against_securities/presentaion/pages/dashboard_page.dart';
import 'package:loan_against_security/core/constants/colors.dart';
import 'package:loan_against_security/core/services/auth_api_service.dart';

/// Port where demo_whatsapp_app is running (flutter run -d chrome picks a port)
/// Change this if your demo app runs on a different port.
const int _demoWhatsappPort = 56116;

class WhatsappLoginInstructionsDialog extends StatefulWidget {
  final String userName;
  final String customerId;
  final String journeyId;
  final String identifyToken;

  const WhatsappLoginInstructionsDialog({
    super.key,
    required this.userName,
    required this.customerId,
    required this.journeyId,
    required this.identifyToken,
  });

  @override
  State<WhatsappLoginInstructionsDialog> createState() =>
      _WhatsappLoginInstructionsDialogState();
}

class _WhatsappLoginInstructionsDialogState
    extends State<WhatsappLoginInstructionsDialog> {
  String? _sessionToken;
  bool _isError = false;
  bool _isDenied = false;
  bool _isInitialising = true;
  String _errorText = '';
  Timer? _pollTimer;
  int _pollCount = 0;
  static const int _maxPolls = 200; // ~10 minutes at 3s intervals
  bool _demoAppOpened = false;

  @override
  void initState() {
    super.initState();
    _initWhatsapp();
  }

  @override
  void dispose() {
    _pollTimer?.cancel();
    super.dispose();
  }

  Future<void> _initWhatsapp() async {
    try {
      final res = await AuthApiService.whatsappInit(
        journeyId: widget.journeyId,
        identifyToken: widget.identifyToken,
      );
      final status = res['status'] as String?;
      if (status == 'WHATSAPP_SENT' ||
          status == 'SUCCESS' ||
          status == 'PENDING' ||
          status == 'INITIATED') {
        _sessionToken = res['sessionToken'] as String?;
        if (mounted) setState(() => _isInitialising = false);
        // Auto-open demo WhatsApp app with token in URL
        _openDemoWhatsappApp();
        _startPolling();
      } else {
        if (mounted) {
          setState(() {
            _isInitialising = false;
            _isError = true;
            _errorText = 'Failed to create WhatsApp session ($status).';
          });
        }
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isInitialising = false;
          _isError = true;
          _errorText = 'Network error. Could not initiate WhatsApp login.';
        });
      }
    }
  }

  void _openDemoWhatsappApp() {
    if (_sessionToken == null) return;
    final url =
        'http://localhost:$_demoWhatsappPort'
        '/?token=${Uri.encodeComponent(_sessionToken!)}'
        '&journeyId=${Uri.encodeComponent(widget.journeyId)}'
        '&name=${Uri.encodeComponent(widget.userName)}';
    html.window.open(url, '_blank');
    setState(() => _demoAppOpened = true);
  }

  void _startPolling() {
    _pollTimer =
        Timer.periodic(const Duration(seconds: 3), (_) => _pollStatus());
  }

  Future<void> _pollStatus() async {
    if (_sessionToken == null) return;
    _pollCount++;
    if (_pollCount > _maxPolls) {
      _pollTimer?.cancel();
      if (mounted) {
        setState(() {
          _isError = true;
          _errorText = 'Approval timed out. Please try again.';
        });
      }
      return;
    }

    try {
      final res = await AuthApiService.whatsappStatus(
        sessionToken: _sessionToken!,
        journeyId: widget.journeyId,
      );
      if (!mounted) return;
      final status = res['status'] as String?;
      switch (status) {
        case 'VALIDATED':
          break; // demo app validated, waiting for approve/deny
        case 'APPROVED':
        case 'SUCCESS':
          _pollTimer?.cancel();
          Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(
              builder: (_) => DashboardPage(
                userName: widget.userName,
                customerId: widget.customerId,
              ),
            ),
            (route) => false,
          );
          break;
        case 'DENIED':
        case 'REJECTED':
          _pollTimer?.cancel();
          setState(() => _isDenied = true);
          await Future.delayed(const Duration(seconds: 2));
          if (mounted) Navigator.of(context).pop('denied');
          break;
        case 'EXPIRED':
          _pollTimer?.cancel();
          setState(() {
            _isError = true;
            _errorText = 'Session expired. Please try again.';
          });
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
      backgroundColor: const Color(0xFFFAF8F4),
      child: SizedBox(
        width: 460,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(28, 20, 28, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // ── Close ────────────────────────────────────────
              Align(
                alignment: Alignment.topRight,
                child: GestureDetector(
                  onTap: () {
                    _pollTimer?.cancel();
                    Navigator.pop(context);
                  },
                  child: const Icon(Icons.close,
                      size: 22, color: Colors.black54),
                ),
              ),

              // ── WhatsApp icon + title ─────────────────────────
              Container(
                width: 56,
                height: 56,
                decoration: const BoxDecoration(
                  color: Color(0xFF25D366),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.chat, color: Colors.white, size: 28),
              ),
              const SizedBox(height: 12),
              const Text(
                'Login via WhatsApp',
                style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: Colors.black87),
              ),
              const SizedBox(height: 20),

              // ── States ────────────────────────────────────────
              if (_isInitialising)
                const Column(children: [
                  CircularProgressIndicator(color: AppColors.hdfcBlue),
                  SizedBox(height: 10),
                  Text('Creating WhatsApp session…',
                      style: TextStyle(
                          fontSize: 13, color: Colors.black54)),
                ])

              else if (_isDenied)
                Column(children: [
                  const Icon(Icons.cancel, color: Colors.red, size: 56),
                  const SizedBox(height: 12),
                  const Text('Login Declined!',
                      style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: Colors.red)),
                  const SizedBox(height: 8),
                  const Text(
                    'You declined the WhatsApp login request.\nReturning to login page…',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        fontSize: 13,
                        color: Colors.black54,
                        height: 1.5),
                  ),
                ])

              else if (_isError)
                Column(children: [
                  Icon(Icons.error_outline,
                      color: Colors.red.shade400, size: 40),
                  const SizedBox(height: 8),
                  Text(_errorText,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontSize: 13, color: Colors.red.shade600)),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.hdfcBlue),
                    child: const Text('Go Back',
                        style: TextStyle(color: Colors.white)),
                  ),
                ])

              else ...[
                // ── Success: demo app opened ──────────────────────
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8F5E9),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                        color: const Color(0xFF25D366).withOpacity(0.4)),
                  ),
                  child: Column(
                    children: [
                      const Icon(Icons.open_in_new,
                          color: Color(0xFF25D366), size: 32),
                      const SizedBox(height: 8),
                      const Text(
                        'Demo WhatsApp app opened in a new tab!',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            color: Colors.black87),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'Go to that tab and tap Approve or Deny.\nThis screen will update automatically.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            fontSize: 12,
                            color: Colors.black54,
                            height: 1.5),
                      ),
                      const SizedBox(height: 12),
                      // Manual open button in case popup was blocked
                      OutlinedButton.icon(
                        onPressed: _openDemoWhatsappApp,
                        icon: const Icon(Icons.refresh,
                            size: 16, color: Color(0xFF25D366)),
                        label: const Text(
                          'Open again (if tab was blocked)',
                          style: TextStyle(
                              fontSize: 12,
                              color: Color(0xFF25D366)),
                        ),
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(
                              color: Color(0xFF25D366)),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8)),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // ── Waiting indicator ─────────────────────────────
                const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Color(0xFF25D366)),
                    ),
                    SizedBox(width: 8),
                    Text(
                      'Waiting for your response…',
                      style: TextStyle(
                          fontSize: 12, color: Colors.black54),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
