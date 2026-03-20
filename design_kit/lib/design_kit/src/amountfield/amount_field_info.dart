import 'package:flutter/material.dart';

class AmountFieldInfo {
  final double? width;
  final double? height;

  final TextEditingController? controller;
  final FocusNode? focusNode;

  final String? hintText;
  final String? currencyText;

  final Color? backgroundColor;
  final Color? textColor;
  final Color? currencyTextColor;
  final Color? borderColor;
  final Color? focusedBorderColor;

  final double? borderRadius;
  final double? borderWidth;

  final ValueChanged<String>? onChanged;
  final FormFieldValidator<String>? validator;

  const AmountFieldInfo({
    required this.width,
    required this.height,
    required this.controller,
    required this.focusNode,
    required this.hintText,
    required this.currencyText,
    this.backgroundColor,
    this.textColor,
    this.currencyTextColor,
    this.borderColor,
    this.focusedBorderColor,
    this.borderRadius,
    this.borderWidth,
    this.onChanged,
    this.validator,
  });
}