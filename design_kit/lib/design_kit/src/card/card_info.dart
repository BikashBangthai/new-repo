import 'package:flutter/material.dart';

class StepData {
  final Widget? icon;
  final Widget? title;
  final Widget? subtitle;

  StepData({
    this.icon,
    this.title,
    this.subtitle,
  });
}

class CardInfo {
  final double? width;
  final double? height;

  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;

  final AlignmentGeometry? alignment;

  final Color? backgroundColor;
  final Gradient? gradient;

  final BorderRadius? borderRadius;       // ← changed from BorderRadiusGeometry?
  final Border? border;

  final List<BoxShadow>? boxShadow;

  final Widget? title;
  final Widget? child;

  final List<StepData>? steps;

  final double? iconSize;
  final Decoration? iconDecoration;

  final double? spacing;
  final double? stepSpacing;

  CardInfo({
    this.width,
    this.height,
    this.padding,
    this.margin,
    this.alignment,
    this.backgroundColor,
    this.gradient,
    this.borderRadius,                    // ← now BorderRadius?
    this.border,
    this.boxShadow,
    this.title,
    this.child,
    this.steps,
    this.iconSize,
    this.iconDecoration,
    this.spacing,
    this.stepSpacing,
  });
}