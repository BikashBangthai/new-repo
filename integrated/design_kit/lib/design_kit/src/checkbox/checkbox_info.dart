import 'package:flutter/material.dart';

class CheckboxInfo {

  /// Checkbox state
  final bool value;
  final ValueChanged<bool?> onChanged;

  /// Rich text (supports links)
  final List<InlineSpan> textSpans;

  /// Optional full style override
  final TextStyle? textStyle;

  /// Font customization
  final String? fontFamily;
  final double? fontSize;
  final FontWeight? fontWeight;
  final Color? fontColor;
  final double? lineHeight;

  /// Checkbox styling
  final Color? activeColor;
  final Color? checkColor;

  /// Layout
  final double? spacing;
  final CrossAxisAlignment? crossAxisAlignment;

  /// Enable / disable
  final bool? enabled;

  /// Padding
  final EdgeInsetsGeometry? padding;

  /// Checkbox size
  final double? checkboxSize;

  const CheckboxInfo({
    required this.value,
    required this.onChanged,
    required this.textSpans,

    this.textStyle,

    this.fontFamily,
    this.fontSize,
    this.fontWeight,
    this.fontColor,
    this.lineHeight,

    this.activeColor,
    this.checkColor,

    this.spacing,
    this.crossAxisAlignment,

    this.enabled,
    this.padding,
    this.checkboxSize,
  });
}