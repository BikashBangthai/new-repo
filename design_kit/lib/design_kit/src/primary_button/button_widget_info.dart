import 'package:flutter/material.dart';

class ButtonWidgetInfo{
    final String? buttonText;
    final double? width;
    final double? height;
    final VoidCallback? onPressed;
    final Color? backgroundColor;
    final Color? textColor;

    const ButtonWidgetInfo({
        this.buttonText,
        this.width,
        this.height,
        this.onPressed,
        this.backgroundColor,
        this.textColor,
    });
}