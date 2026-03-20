import 'package:flutter/material.dart';
import 'checkbox_widget_info_2.dart';

class CheckboxWidget extends StatelessWidget {
  final CheckboxWidgetInfo? checkboxWidgetInfo;

  const CheckboxWidget({super.key, this.checkboxWidgetInfo});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: checkboxWidgetInfo?.width,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Checkbox(
            value: checkboxWidgetInfo?.value ?? false,
            onChanged: checkboxWidgetInfo?.onChanged,
            activeColor: checkboxWidgetInfo?.activeColor,
          ),

          Expanded(
            child: Text(
              checkboxWidgetInfo?.label ?? '',
              style: const TextStyle(fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }
}
