import 'package:flutter/material.dart';

class PhoneFieldInfo {
  final double? width;
  final double? height;

  final TextEditingController? controller;
  final FocusNode? focusNode;

  final String? hintText;
  final String? countryCode;
  final String? flagEmoji;

  final TextStyle? textStyle;
  final TextStyle? hintStyle;
  final TextStyle? countryCodeStyle;
  final TextStyle? flagStyle;

  final Color? backgroundColor;
  final Color? borderColor;
  final Color? focusedBorderColor;

  final Color? dividerColor;
  final double? dividerWidth;

  final EdgeInsetsGeometry? padding;

  final double? borderRadius;
  final double? borderWidth;

  final TextInputType? keyboardType;
  final Color? cursorColor;

  final int? maxLength;

  final ValueChanged<String>? onChanged;
  final FormFieldValidator<String>? validator;

  const PhoneFieldInfo({
    required this.width,
    required this.height,
    required this.controller,
    required this.focusNode,
    required this.hintText,
    required this.countryCode,
    required this.flagEmoji,
    this.textStyle,
    this.hintStyle,
    this.countryCodeStyle,
    this.flagStyle,
    this.backgroundColor,
    this.borderColor,
    this.focusedBorderColor,
    this.dividerColor,
    this.dividerWidth,
    this.padding,
    this.borderRadius,
    this.borderWidth,
    this.keyboardType,
    this.cursorColor,
    this.maxLength,
    this.onChanged,
    this.validator,
  });
}