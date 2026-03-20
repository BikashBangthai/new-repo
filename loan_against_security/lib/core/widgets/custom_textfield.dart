import 'package:flutter/material.dart';
import 'package:design_kit/design_kit.dart';

/// App-level wrapper around [TextFieldWidget] from design_kit.
class CustomTextField extends StatelessWidget {
  final String? hintText;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final bool readOnly;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final VoidCallback? onTap;
  final double? width;
  final double? height;

  const CustomTextField({
    super.key,
    this.hintText,
    this.controller,
    this.keyboardType,
    this.readOnly = false,
    this.prefixIcon,
    this.suffixIcon,
    this.onTap,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return TextFieldWidget(
      textFieldWidgetInfo: TextFieldWidgetInfo(
        hintText: hintText,
        controller: controller,
        keyboardType: keyboardType,
        readOnly: readOnly,
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
        onTap: onTap,
        width: width,
        height: height,
      ),
    );
  }
}
