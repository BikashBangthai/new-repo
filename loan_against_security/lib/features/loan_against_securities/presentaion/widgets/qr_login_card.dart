import 'package:flutter/material.dart';
import '../../../../../../core/constants/colors.dart';
import '../../../../../../core/constants/app_strings.dart';
import 'popups/qr_popup_dialog.dart'; // ← add import

class QrLoginCard extends StatelessWidget {
  const QrLoginCard({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      // ← added
      onTap: () {
        showDialog(
          context: context,
          builder: (context) => const QrPopupDialog(),
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Row(
          children: [
            // ── QR icon left ──────────────────────────
            Image.asset('assets/images/qr_icon.png', width: 40, height: 40),
            const SizedBox(width: 12),

            // ── Text middle ───────────────────────────
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    AppStrings.clickToScanQr,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    AppStrings.qrSubText,
                    style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),

            // ── New badge right ───────────────────────
            Image.asset(
              'assets/images/new-badge-passwordless.gif',
              width: 60,
              height: 30,
              fit: BoxFit.contain,
            ),
          ],
        ),
      ),
    );
  }
}
