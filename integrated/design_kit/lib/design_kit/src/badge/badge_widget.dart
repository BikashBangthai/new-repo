import 'package:flutter/material.dart';
import 'badge_widget_info.dart';

class BadgeWidget extends StatelessWidget {
  final BadgeWidgetInfo? badgeWidgetInfo;

  const BadgeWidget({super.key, this.badgeWidgetInfo});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: badgeWidgetInfo?.padding ??
          const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: badgeWidgetInfo?.backgroundColor ?? Colors.green,
        borderRadius: BorderRadius.circular(
            badgeWidgetInfo?.borderRadius ?? 20),
      ),
      child: Text(
        badgeWidgetInfo?.text ?? '',
        style: TextStyle(
          color: badgeWidgetInfo?.textColor ?? Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}