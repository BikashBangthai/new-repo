import 'package:flutter/material.dart';

class BannerInfo {

  /// Size
  final double? width;
  final double? height;

  /// Layout
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final AlignmentGeometry? alignment;

  /// Shape
  final BorderRadiusGeometry? borderRadius;
  final BoxShape? shape;

  /// Styling
  final Color? backgroundColor;
  final Gradient? gradient;

  final Border? border;
  final List<BoxShadow>? boxShadow;

  /// Content
  final Widget? leading;
  final Widget? trailing;

  final List<TextSpan>? textSpans;

  /// Spacing
  final double? spacing;

  BannerInfo({
    this.width,
    this.height,
    this.padding,
    this.margin,
    this.alignment,
    this.borderRadius,
    this.shape,
    this.backgroundColor,
    this.gradient,
    this.border,
    this.boxShadow,
    this.leading,
    this.trailing,
    this.textSpans,
    this.spacing,
  });
}