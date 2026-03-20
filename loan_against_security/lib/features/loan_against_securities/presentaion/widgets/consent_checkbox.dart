import 'package:flutter/material.dart';
import 'package:design_kit/design_kit.dart';
import '../../../../../../core/constants/colors.dart';
import '../../../../../../core/constants/app_strings.dart';

class ConsentCheckbox extends StatelessWidget {
  final bool value;
  final ValueChanged<bool?> onChanged;
  final bool isMarketing;

  const ConsentCheckbox({
    super.key,
    required this.value,
    required this.onChanged,
    this.isMarketing = false,
  });

  @override
  Widget build(BuildContext context) {
    return CustomCheckbox(
      info: CheckboxInfo(
        value: value,
        onChanged: onChanged,
        checkboxSize: 20,
        activeColor: AppColors.hdfcBlue,
        fontSize: 12,
        fontColor: Colors.black87,
        lineHeight: 1.5,
        textSpans: [
          TextSpan(
            text: isMarketing ? AppStrings.consentMktg : AppStrings.consentData,
          ),
          TextSpan(
            text: AppStrings.consentLink,
            style: const TextStyle(
              color: AppColors.linkBlue,
              decoration: TextDecoration.underline,
              decorationColor: AppColors.linkBlue,
            ),
          ),
          const TextSpan(text: '.'),
        ],
      ),
    );
  }
}
