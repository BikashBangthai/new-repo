import 'package:flutter/material.dart';
import 'step_item_widget_info.dart';

class StepItemWidget extends StatelessWidget {
  final StepItemWidgetInfo? stepItemWidgetInfo;

  const StepItemWidget({super.key, this.stepItemWidgetInfo});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Step Circle
        Container(
          height: 28,
          width: 28,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: stepItemWidgetInfo?.circleColor ?? Colors.blue,
            shape: BoxShape.circle,
          ),
          child: Text(
            "${stepItemWidgetInfo?.stepNumber ?? ''}",
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        const SizedBox(width: 12),

        // Text Content
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                stepItemWidgetInfo?.title ?? '',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: stepItemWidgetInfo?.textColor ?? Colors.black,
                ),
              ),

              if (stepItemWidgetInfo?.subtitle != null) ...[
                const SizedBox(height: 4),
                Text(
                  stepItemWidgetInfo!.subtitle!,
                  style: const TextStyle(fontSize: 13, color: Colors.grey),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
