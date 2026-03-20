import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class TextFieldWidgetInfo {
  final String? hintText;
  final String? labelText; // ← added
  final double? width;
  final double? height;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final bool? readOnly;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final VoidCallback? onTap;
  final TextCapitalization? textCapitalization;
  final List<TextInputFormatter>? inputFormatters;
  final Color? focusedBorderColor;
  final Color? enabledBorderColor;
  final Color? fillColor;

  const TextFieldWidgetInfo({
    this.inputFormatters,
    this.hintText,
    this.labelText, // ← added
    this.width,
    this.height,
    this.controller,
    this.keyboardType,
    this.readOnly,
    this.prefixIcon,
    this.suffixIcon,
    this.onTap,
    this.textCapitalization,
    this.focusedBorderColor,
    this.enabledBorderColor,
    this.fillColor,
  });
}
