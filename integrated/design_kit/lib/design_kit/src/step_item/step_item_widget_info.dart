import 'package:flutter/material.dart';

class StepItemWidgetInfo {
  final int? stepNumber;
  final String? title;
  final String? subtitle;
  final Color? circleColor;
  final Color? textColor;

  const StepItemWidgetInfo({
    this.stepNumber,
    this.title,
    this.subtitle,
    this.circleColor,
    this.textColor,
  });
}
