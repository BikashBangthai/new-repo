import 'package:flutter/material.dart';
import '../../../../../core/constants/colors.dart';

class FooterLink extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final double fontSize;

  const FooterLink({
    super.key,
    required this.label,
    required this.onTap,
    required this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Text(
        label,
        style: TextStyle(
          fontSize: fontSize,
          fontWeight: FontWeight.w500,
          color: AppColors.footerText,    
          decoration: TextDecoration.none,
        ),
      ),
    );
  }
}