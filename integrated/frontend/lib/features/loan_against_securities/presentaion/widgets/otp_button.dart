import 'package:flutter/material.dart';
import 'package:design_kit/design_kit.dart';
import '../../../../../../core/constants/colors.dart';
import '../../../../../../core/constants/app_strings.dart';

class OtpButton extends StatelessWidget {
  final bool enabled;
  final bool isLoading;
  final VoidCallback? onPressed;

  const OtpButton({
    super.key,
    required this.enabled,
    this.isLoading = false,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ButtonWidget(
      buttonWidgetInfo: ButtonWidgetInfo(
        buttonText: isLoading ? 'Loading…' : AppStrings.loginBtn,
        width: double.infinity,
        height: 52,
        backgroundColor: enabled ? AppColors.hdfcBlue : AppColors.loginGray,
        textColor: AppColors.white,
        onPressed: enabled && !isLoading ? onPressed : null,
      ),
    );
  }
}
