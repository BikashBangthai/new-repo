import 'package:flutter/material.dart';
import 'dart:ui';
import '../qr_help_video_dialog.dart'; // ← add this import

class QrPopupDialog extends StatefulWidget {
  const QrPopupDialog({super.key});

  @override
  State<QrPopupDialog> createState() => _QrPopupDialogState();
}

class _QrPopupDialogState extends State<QrPopupDialog> {
  int _secondsLeft = 30;
  bool _isExpired = false;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    Future.doWhile(() async {
      await Future.delayed(const Duration(seconds: 1));
      if (!mounted) return false;
      setState(() {
        if (_secondsLeft > 0) {
          _secondsLeft--;
        } else {
          _isExpired = true;
        }
      });
      return mounted && !_isExpired;
    });
  }

  void _refresh() {
    setState(() {
      _secondsLeft = 30;
      _isExpired = false;
    });
    _startTimer();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      backgroundColor: Colors.white,
      child: SizedBox(
        width: 460,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // ── Close button ──────────────────────────────
              Align(
                alignment: Alignment.topRight,
                child: GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: const Icon(
                    Icons.close,
                    size: 22,
                    color: Colors.black54,
                  ),
                ),
              ),

              // ── Title ─────────────────────────────────────
              const Text(
                'Login via QR Code',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 16),

              // ── Description ───────────────────────────────
              const Text(
                'Use your HDFC Bank Early Access to scan the QR and log in. Authentication will happen via you app , not your Customer ID.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.black54,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 24),

              // ── App Store + Play Store buttons ────────────
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () {},
                    child: Image.asset(
                      'assets/images/appstore.png',
                      height: 44,
                    ),
                  ),
                  const SizedBox(width: 16),
                  GestureDetector(
                    onTap: () {},
                    child: Image.asset(
                      'assets/images/googleplay.png',
                      height: 44,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // ── QR Code with blur + refresh overlay ────────
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFF0F2F5),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    ImageFiltered(
                      imageFilter: ImageFilter.blur(
                        sigmaX: _isExpired ? 6 : 0,
                        sigmaY: _isExpired ? 6 : 0,
                      ),
                      child: Image.asset(
                        'assets/images/qr.png',
                        width: 280,
                        height: 280,
                        fit: BoxFit.contain,
                      ),
                    ),
                    if (_isExpired)
                      ElevatedButton.icon(
                        onPressed: _refresh,
                        icon: const Icon(
                          Icons.refresh,
                          color: Colors.white,
                          size: 18,
                        ),
                        label: const Text(
                          'Refresh',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 15,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1A3AA8),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 12,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 12),

              // ── Refresh countdown ─────────────────────────
              if (!_isExpired)
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.access_time,
                      size: 16,
                      color: Colors.black45,
                    ),
                    const SizedBox(width: 4),
                    const Text(
                      'Refreshes in ',
                      style: TextStyle(fontSize: 13, color: Colors.black45),
                    ),
                    Text(
                      '$_secondsLeft secs',
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),
              const SizedBox(height: 16),

              // ── Trouble scanning link ─────────────────────
              GestureDetector(
                onTap: () {
                  // ← changed from empty
                  showDialog(
                    context: context,
                    builder: (context) =>
                        const QrHelpVideoDialog(), // ← open video dialog
                  );
                },
                child: const Text(
                  'Trouble scanning the QR Code?',
                  style: TextStyle(
                    fontSize: 13,
                    color: Color(0xFF0055CC),
                    decoration: TextDecoration.underline,
                    decorationColor: Color(0xFF0055CC),
                  ),
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }
}
