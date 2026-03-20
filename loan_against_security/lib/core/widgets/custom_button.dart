import 'package:flutter/material.dart';
import 'package:design_kit/design_kit.dart';
import '../constants/colors.dart';

/// App-level wrapper around [ButtonWidget] from design_kit.
class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool enabled;
  final double? width;
  final double height;
  final Color? backgroundColor;

  const CustomButton({
    super.key,
    required this.text,
    this.onPressed,
    this.enabled = true,
    this.width,
    this.height = 52,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return ButtonWidget(
      buttonWidgetInfo: ButtonWidgetInfo(
        buttonText: text,
        width: width ?? double.infinity,
        height: height,
        backgroundColor:
            enabled ? (backgroundColor ?? AppColors.hdfcBlue) : AppColors.loginGray,
        textColor: AppColors.white,
        onPressed: enabled ? onPressed : null,
      ),
    );
  }
}
