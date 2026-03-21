import 'package:flutter/material.dart';

class FooterInfo {
  final double? width;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final AlignmentGeometry? alignment;

  final Color? backgroundColor;
  final Gradient? gradient;

  final BorderRadiusGeometry? borderRadius;
  final Border? border;
  final List<BoxShadow>? boxShadow;

  final IconData? leftIcon;
  final IconData? rightIcon;

  final Color? iconColor;
  final double? iconSize;

  final List<TextSpan>? textSpans;

  final double? spacing;

  final VoidCallback? onRightIconTap;

  FooterInfo({
    this.width,
    this.padding,
    this.margin,
    this.alignment,
    this.backgroundColor,
    this.gradient,
    this.borderRadius,
    this.border,
    this.boxShadow,
    this.leftIcon,
    this.rightIcon,
    this.iconColor,
    this.iconSize,
    this.textSpans,
    this.spacing,
    this.onRightIconTap,
  });
}