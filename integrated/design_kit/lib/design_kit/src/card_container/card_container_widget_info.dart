import 'package:flutter/material.dart';

class CardContainerWidgetInfo {
  final Widget? child;
  final double? width;
  final EdgeInsets? padding;
  final Color? backgroundColor;
  final double? borderRadius;
  final EdgeInsets? margin;

  const CardContainerWidgetInfo({
    this.child,
    this.width,
    this.padding,
    this.backgroundColor,
    this.borderRadius,
    this.margin,
  });
}