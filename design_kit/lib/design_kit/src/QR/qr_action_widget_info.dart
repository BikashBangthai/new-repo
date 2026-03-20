import 'package:flutter/material.dart';

class QrActionWidgetInfo {
  final String? text;
  final VoidCallback? onTap;
  final IconData? icon;
  final Color? backgroundColor;
  final Color? textColor;
  final double? borderRadius;
  final EdgeInsets? padding;

  const QrActionWidgetInfo({
    this.text,
    this.onTap,
    this.icon,
    this.backgroundColor,
    this.textColor,
    this.borderRadius,
    this.padding,
  });
}
