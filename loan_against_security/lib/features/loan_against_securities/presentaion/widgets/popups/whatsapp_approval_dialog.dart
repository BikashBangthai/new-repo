import 'package:flutter/material.dart';
import '../../../../../../core/constants/colors.dart';
import 'otp_verification_dialog.dart';
import 'whatsapp_login_instructions_dialog.dart';

class WhatsappApprovalDialog extends StatelessWidget {
  final String phone;
  final String userName;
  final String customerId;

  const WhatsappApprovalDialog({
    super.key,
    required this.phone,
    required this.userName,
    required this.customerId,
  });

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

              // ── WhatsApp icon ─────────────────────────────
              Container(
                width: 64,
                height: 64,
                decoration: const BoxDecoration(
                  color: Color(0xFF25D366),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.chat, color: Colors.white, size: 32),
              ),
              const SizedBox(height: 16),

              // ── Title ─────────────────────────────────────
              const Text(
                'WhatsApp Enabled!',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 12),

              // ── Description ───────────────────────────────
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.black54,
                    height: 1.5,
                  ),
                  children: [
                    const TextSpan(text: 'Your number '),
                    TextSpan(
                      text: '+91 $phone',
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        color: Colors.black87,
                      ),
                    ),
                    const TextSpan(
                      text:
                          ' is WhatsApp enabled. Would you like to approve login via WhatsApp or receive an OTP?',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),

              // ── Approve via WhatsApp button ────────────────
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pop(context);
                    showDialog(
                      // ← changed
                      context: context,
                      barrierDismissible: false,
                      builder: (context) => WhatsappLoginInstructionsDialog(
                        // ← changed
                        userName: userName,
                        customerId: customerId,
                      ),
                    );
                  },
                  icon: const Icon(
                    Icons.check_circle_outline,
                    color: Colors.white,
                    size: 18,
                  ),
                  label: const Text(
                    'Approve via WhatsApp',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF25D366),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),

              // ── Get OTP button ─────────────────────────────
              SizedBox(
                width: double.infinity,
                height: 48,
                child: OutlinedButton.icon(
                  onPressed: () {
                    Navigator.pop(context);
                    showDialog(
                      context: context,
                      barrierDismissible: false,
                      builder: (context) => OtpVerificationDialog(
                        phone: phone,
                        userName: userName,
                        customerId: customerId,
                      ),
                    );
                  },
                  icon: const Icon(
                    Icons.message_outlined,
                    color: AppColors.hdfcBlue,
                    size: 18,
                  ),
                  label: const Text(
                    'Get OTP',
                    style: TextStyle(
                      color: AppColors.hdfcBlue,
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: AppColors.hdfcBlue),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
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
