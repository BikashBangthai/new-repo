import 'package:flutter/material.dart';
import '../../pages/dashboard_page.dart';
import '../../../../../../core/constants/colors.dart';

class WhatsappLoginInstructionsDialog extends StatefulWidget {
  final String userName;
  final String customerId;

  const WhatsappLoginInstructionsDialog({
    super.key,
    required this.userName,
    required this.customerId,
  });

  @override
  State<WhatsappLoginInstructionsDialog> createState() =>
      _WhatsappLoginInstructionsDialogState();
}

class _WhatsappLoginInstructionsDialogState
    extends State<WhatsappLoginInstructionsDialog> {
  @override
  void initState() {
    super.initState();
    _waitForApproval();
  }

  // Simulate waiting for WhatsApp approval
  // TODO: replace with real WhatsApp approval polling API
  Future<void> _waitForApproval() async {
    await Future.delayed(const Duration(seconds: 10)); // ← waits 10 seconds
    if (!mounted) return;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(
        builder: (_) => DashboardPage(
          userName: widget.userName,
          customerId: widget.customerId,
        ),
      ),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      backgroundColor: const Color(0xFFFAF8F4),
      child: SizedBox(
        width: 480,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(36, 24, 36, 36),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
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
              const SizedBox(height: 8),

              // ── Title ─────────────────────────────────────
              const Center(
                child: Text(
                  'Login Via Whatsapp',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    color: Colors.black87,
                  ),
                ),
              ),
              const SizedBox(height: 36),

              // ── Steps ─────────────────────────────────────
              const _InstructionItem(text: 'Open your WhatsApp application.'),
              const SizedBox(height: 20),
              const _InstructionItem(
                text:
                    'Look for a message from the official bank account profile.',
              ),
              const SizedBox(height: 20),
              const _InstructionItem(text: 'Open the message.'),
              const SizedBox(height: 20),
              const _InstructionItem(
                text:
                    'Click Approve to allow login or Reject to deny the request.',
              ),
              const SizedBox(height: 36),

              // ── Note ──────────────────────────────────────
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFFFAF8F4),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: RichText(
                  text: const TextSpan(
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.black87,
                      height: 1.5,
                    ),
                    children: [
                      TextSpan(
                        text: 'NOTE : ',
                        style: TextStyle(fontWeight: FontWeight.w800),
                      ),
                      TextSpan(text: '⚠️ '),
                      TextSpan(
                        text:
                            "Only approve requests you initiated. If you see a request you don't recognize, reject it immediately and contact your bank.",
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 28),

              // ── Waiting indicator ─────────────────────────
              const Center(
                child: Column(
                  children: [
                    CircularProgressIndicator(color: AppColors.hdfcBlue),
                    SizedBox(height: 12),
                    Text(
                      'Waiting for WhatsApp approval...',
                      style: TextStyle(fontSize: 13, color: Colors.black54),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InstructionItem extends StatelessWidget {
  final String text;

  const _InstructionItem({required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 28,
          height: 28,
          margin: const EdgeInsets.only(top: 2),
          decoration: const BoxDecoration(
            color: Color(0xFF6B7FD4),
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 15,
              color: Colors.black87,
              height: 1.5,
            ),
          ),
        ),
      ],
    );
  }
}
