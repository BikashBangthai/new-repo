import 'package:flutter/material.dart';
import 'phonefield_info.dart';

class PhoneField extends StatefulWidget {
  // ← changed to StatefulWidget
  final PhoneFieldInfo phoneFieldInfo;

  const PhoneField({super.key, required this.phoneFieldInfo});

  @override
  State<PhoneField> createState() => _PhoneFieldState();
}

class _PhoneFieldState extends State<PhoneField> {
  @override
  void initState() {
    super.initState();
    widget.phoneFieldInfo.focusNode?.addListener(() {
      // ← listen to focus
      setState(() {}); // ← rebuild on focus change
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool isFocused = widget.phoneFieldInfo.focusNode?.hasFocus ?? false;

    return Container(
      width: widget.phoneFieldInfo.width,
      height: widget.phoneFieldInfo.height,
      padding: widget.phoneFieldInfo.padding,
      decoration: BoxDecoration(
        color: widget.phoneFieldInfo.backgroundColor,
        borderRadius: widget.phoneFieldInfo.borderRadius != null
            ? BorderRadius.circular(widget.phoneFieldInfo.borderRadius!)
            : null,
        border: Border.all(
          color: isFocused
              ? (widget.phoneFieldInfo.focusedBorderColor ??
                    widget.phoneFieldInfo.borderColor ??
                    Colors.transparent)
              : (widget.phoneFieldInfo.borderColor ?? Colors.transparent),
          width: widget.phoneFieldInfo.borderWidth ?? 0,
        ),
      ),
      child: Row(
        children: [
          /// FLAG
          if (widget.phoneFieldInfo.flagEmoji != null)
            Text(
              widget.phoneFieldInfo.flagEmoji ?? "",
              style: widget.phoneFieldInfo.flagStyle,
            ),

          /// COUNTRY CODE
          if (widget.phoneFieldInfo.countryCode != null) ...[
            const SizedBox(width: 6),
            Text(
              widget.phoneFieldInfo.countryCode ?? "",
              style: widget.phoneFieldInfo.countryCodeStyle,
            ),
          ],

          const SizedBox(width: 8),

          /// DIVIDER
          if (widget.phoneFieldInfo.dividerWidth != null)
            Container(
              height: 22,
              width: widget.phoneFieldInfo.dividerWidth,
              color: widget.phoneFieldInfo.dividerColor,
            ),

          const SizedBox(width: 12),

          /// TEXT FIELD
          Expanded(
            child: TextFormField(
              controller: widget.phoneFieldInfo.controller,
              focusNode: widget.phoneFieldInfo.focusNode,
              keyboardType: widget.phoneFieldInfo.keyboardType,
              cursorColor: widget.phoneFieldInfo.cursorColor,
              style: widget.phoneFieldInfo.textStyle,
              maxLength: widget.phoneFieldInfo.maxLength,
              decoration: InputDecoration(
                hintText: widget.phoneFieldInfo.hintText,
                hintStyle: widget.phoneFieldInfo.hintStyle,
                counterText: "",
                border: InputBorder.none,
                isCollapsed: true,
              ),
              onChanged: widget.phoneFieldInfo.onChanged,
              validator: widget.phoneFieldInfo.validator,
            ),
          ),
        ],
      ),
    );
  }
}
