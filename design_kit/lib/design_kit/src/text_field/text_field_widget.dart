import 'package:flutter/material.dart';
import 'text_field_widget_info.dart';

class TextFieldWidget extends StatelessWidget {
  final TextFieldWidgetInfo? textFieldWidgetInfo;

  const TextFieldWidget({super.key, this.textFieldWidgetInfo});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: textFieldWidgetInfo?.width,
      height: textFieldWidgetInfo?.height,
      child: TextField(
        inputFormatters: textFieldWidgetInfo?.inputFormatters,
        controller: textFieldWidgetInfo?.controller,
        keyboardType: textFieldWidgetInfo?.keyboardType,
        readOnly: textFieldWidgetInfo?.readOnly ?? false,
        textCapitalization:
            textFieldWidgetInfo?.textCapitalization ?? TextCapitalization.none,
        onTap: textFieldWidgetInfo?.onTap,
        decoration: InputDecoration(
          filled: true,
          fillColor: textFieldWidgetInfo?.fillColor ?? const Color(0xFFEEF2FF),

          labelText: textFieldWidgetInfo?.hintText, // ← changed from hintText
          floatingLabelStyle: const TextStyle(
            // ← added
            fontWeight: FontWeight.w500,
          ),

          prefixIcon: textFieldWidgetInfo?.prefixIcon != null
              ? Icon(textFieldWidgetInfo?.prefixIcon)
              : null,

          suffixIcon: textFieldWidgetInfo?.suffixIcon != null
              ? Icon(textFieldWidgetInfo?.suffixIcon)
              : null,

          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),

          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(
              color:
                  textFieldWidgetInfo?.enabledBorderColor ??
                  Colors.grey.shade300,
            ),
          ),

          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(
              color:
                  textFieldWidgetInfo?.focusedBorderColor ??
                  const Color(0xFF004C8F),
              width: 2,
            ),
          ),

          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Colors.red),
          ),

          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Colors.red, width: 2),
          ),
        ),
      ),
    );
  }
}
