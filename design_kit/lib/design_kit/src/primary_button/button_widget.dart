import 'package:flutter/material.dart';
import 'button_widget_info.dart';

class ButtonWidget extends StatelessWidget {
  final ButtonWidgetInfo? buttonWidgetInfo;

  const ButtonWidget({super.key, this.buttonWidgetInfo});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: buttonWidgetInfo?.width,
      height: buttonWidgetInfo?.height,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: buttonWidgetInfo?.backgroundColor,
          foregroundColor: buttonWidgetInfo?.textColor,
        ),
        onPressed: buttonWidgetInfo?.onPressed,
        child: Text(
          buttonWidgetInfo?.buttonText ?? '',
          style: TextStyle(fontSize: 18, color: buttonWidgetInfo?.textColor),
        ),
      ),
    );
  }
}
