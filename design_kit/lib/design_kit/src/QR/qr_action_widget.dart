import 'package:flutter/material.dart';
import 'qr_action_widget_info.dart';

class QrActionWidget extends StatelessWidget {
  final QrActionWidgetInfo? qrActionWidgetInfo;

  const QrActionWidget({super.key, this.qrActionWidgetInfo});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: qrActionWidgetInfo?.onTap,
      borderRadius: BorderRadius.circular(
        qrActionWidgetInfo?.borderRadius ?? 12,
      ),
      child: Container(
        padding:
            qrActionWidgetInfo?.padding ??
            const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
        decoration: BoxDecoration(
          color: qrActionWidgetInfo?.backgroundColor ?? Colors.white,
          borderRadius: BorderRadius.circular(
            qrActionWidgetInfo?.borderRadius ?? 12,
          ),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              qrActionWidgetInfo?.icon ?? Icons.qr_code_scanner,
              color: qrActionWidgetInfo?.textColor ?? Colors.black,
            ),

            const SizedBox(width: 8),

            Text(
              qrActionWidgetInfo?.text ?? '',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: qrActionWidgetInfo?.textColor ?? Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
