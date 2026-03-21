import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:mobile/screens/progress_page.dart';
import '../utils/colors.dart';

class LoginSection extends StatelessWidget {
  const LoginSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Divider
        Container(
          margin: const EdgeInsets.symmetric(vertical: 20, horizontal: 40),
          height: 3,
          color: AppColors.softWhite.withValues(alpha: 0.2),
        ),

        // 🔥 Fancy Fingerprint Button
        FancyRippleButton(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => ProgressPage()),
          ),
        ),

        const SizedBox(height: 15),

        // Bottom Options
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // mPIN Login
            Material(
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(8),
              child: InkWell(
                borderRadius: BorderRadius.circular(8),
                splashColor: Colors.blue.withOpacity(0.3),
                highlightColor: Colors.blue.withOpacity(0.1),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ProgressPage()),
                ),
                child: const Padding(
                  padding: EdgeInsets.symmetric(vertical: 6, horizontal: 8),
                  child: Text(
                    "Or, login with mPIN",
                    style: TextStyle(color: AppColors.softWhite, fontSize: 13),
                  ),
                ),
              ),
            ),

            // Forgot mPIN
            Material(
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(8),
              child: InkWell(
                borderRadius: BorderRadius.circular(8),
                splashColor: Colors.white.withOpacity(0.3),
                highlightColor: Colors.white.withOpacity(0.1),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ProgressPage()),
                ),
                child: const Padding(
                  padding: EdgeInsets.symmetric(vertical: 6, horizontal: 8),
                  child: Text(
                    "Forgot mPIN?",
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

// 🔥 PREMIUM BUTTON WITH FIXED RIPPLE
class FancyRippleButton extends StatefulWidget {
  final VoidCallback onTap;

  const FancyRippleButton({super.key, required this.onTap});

  @override
  State<FancyRippleButton> createState() => _FancyRippleButtonState();
}

class _FancyRippleButtonState extends State<FancyRippleButton> {
  double _scale = 1.0;

  void _onTapDown(TapDownDetails details) {
    setState(() => _scale = 0.96);
  }

  void _onTapUp(TapUpDetails details) {
    setState(() => _scale = 1.0);
  }

  void _onTapCancel() {
    setState(() => _scale = 1.0);
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: AnimatedScale(
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOut,
        scale: _scale,
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          child: Ink(
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(20)),
            child: InkWell(
              borderRadius: BorderRadius.circular(20),

              // ✨ Premium Ripple
              splashColor: const Color(0xFF64B5F6).withOpacity(0.6),
              highlightColor: const Color(0xFF90CAF9).withOpacity(0.2),

              onTap: widget.onTap,
              onTapDown: _onTapDown,
              onTapUp: _onTapUp,
              onTapCancel: _onTapCancel,

              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                  child: Container(
                    width: 260,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1565C0).withOpacity(0.5),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: const Color(0xFF42A5F5).withOpacity(0.9),
                        width: 1.2,
                      ),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Login with fingerprint",
                          style: TextStyle(
                            color: AppColors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 1,
                          ),
                        ),
                        SizedBox(width: 10),
                        Icon(Icons.fingerprint, color: Color(0xFF42A5F5)),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
