import 'package:flutter/material.dart';
import 'checkbox_info.dart';

class CustomCheckbox extends StatelessWidget {
  final CheckboxInfo info;

  const CustomCheckbox({
    super.key,
    required this.info,
  });

  @override
  Widget build(BuildContext context) {

    final textStyle = info.textStyle ??
        TextStyle(
          fontFamily: info.fontFamily,
          fontSize: info.fontSize ?? 14,
          fontWeight: info.fontWeight,
          color: info.fontColor ?? Colors.black87,
          height: info.lineHeight ?? 1.4,
        );

    return Padding(
      padding: info.padding ?? EdgeInsets.zero,
      child: Row(
        crossAxisAlignment:
            info.crossAxisAlignment ?? CrossAxisAlignment.start,
        children: [

          /// Checkbox
          SizedBox(
            height: info.checkboxSize ?? 24,
            width: info.checkboxSize ?? 24,
            child: Checkbox(
              value: info.value,
              onChanged: (info.enabled ?? true) ? info.onChanged : null,
              activeColor: info.activeColor,
              checkColor: info.checkColor,
              materialTapTargetSize:
                  MaterialTapTargetSize.shrinkWrap,
              visualDensity: VisualDensity.compact,
            ),
          ),

          SizedBox(width: info.spacing ?? 8),

          /// Text with links
          Expanded(
            child: RichText(
              text: TextSpan(
                style: textStyle,
                children: info.textSpans,
              ),
            ),
          ),
        ],
      ),
    );
  }
}