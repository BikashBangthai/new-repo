import 'package:flutter/material.dart';

class CheckboxWidgetInfo {
  final bool? value;
  final ValueChanged<bool?>? onChanged;
  final String? label;
  final Color? activeColor;
  final double? width;

  const CheckboxWidgetInfo({
    this.value,
    this.onChanged,
    this.label,
    this.activeColor,
    this.width,
  });
}