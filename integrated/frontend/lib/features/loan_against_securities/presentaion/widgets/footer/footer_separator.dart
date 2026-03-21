import 'package:flutter/material.dart';
import '../../../../../core/constants/colors.dart';

class FooterSeparator extends StatelessWidget {
  final String text;
  final double fontSize;

  const FooterSeparator({
    super.key,
    required this.text,
    required this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: Text(
        text,
        style: TextStyle(fontSize: fontSize, color: AppColors.footerSeparator),
      ),
    );
  }
}
