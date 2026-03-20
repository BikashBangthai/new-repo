import 'package:flutter/material.dart';
import 'package:design_kit/design_kit.dart';
import '../../../../../../core/constants/colors.dart';
import '../../../../../../core/constants/app_strings.dart';
import '../../../../../../core/utils/input_formatters.dart';

class MobileInputField extends StatefulWidget {
  // ← changed
  final TextEditingController controller;
  final FocusNode focusNode;
  final ValueChanged<String>? onChanged;
  final String? errorText;

  const MobileInputField({
    super.key,
    required this.controller,
    required this.focusNode,
    this.onChanged,
    this.errorText,
  });

  @override
  State<MobileInputField> createState() => _MobileInputFieldState();
}

class _MobileInputFieldState extends State<MobileInputField> {
  @override
  void initState() {
    super.initState();
    widget.focusNode.addListener(() {
      // ← added
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    final isFocused = widget.focusNode.hasFocus; // ← added

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Phone field with green tick overlay ───────────
        Stack(
          alignment: Alignment.centerRight,
          children: [
            PhoneField(
              phoneFieldInfo: PhoneFieldInfo(
                width: double.infinity,
                height: 52,
                controller: widget.controller,
                focusNode: widget.focusNode,
                hintText: AppStrings.otpHint,
                countryCode: '91+',
                flagEmoji: '🇮🇳',
                backgroundColor: const Color(0xFFEEF2FF),
                borderColor: widget.errorText != null
                    ? Colors.red
                    : isFocused
                    ? AppColors.hdfcBlue
                    : Colors.grey.shade300, // ← grey when not focused
                focusedBorderColor: widget.errorText != null
                    ? Colors.red
                    : AppColors.hdfcBlue,
                dividerColor: Colors.grey.shade300,
                dividerWidth: 1,
                borderRadius: 10,
                borderWidth: isFocused ? 2 : 1.5, // ← thicker when focused
                padding: const EdgeInsets.symmetric(horizontal: 12),
                keyboardType: TextInputType.phone,
                textStyle: const TextStyle(fontSize: 15, color: Colors.black87),
                countryCodeStyle: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                ),
                flagStyle: const TextStyle(fontSize: 18),
                maxLength: 10,
                onChanged: (val) {
                  final clean = DigitsOnlyFormatter()
                      .formatEditUpdate(
                        TextEditingValue.empty,
                        TextEditingValue(text: val),
                      )
                      .text;
                  if (clean != val) {
                    widget.controller.text = clean;
                    widget.controller.selection = TextSelection.collapsed(
                      offset: clean.length,
                    );
                  }
                  widget.onChanged?.call(clean);
                },
              ),
            ),

            // ── Green tick when 10 digits and no error ─────
            if (widget.controller.text.length == 10 && widget.errorText == null)
              Positioned(
                right: 12,
                child: Container(
                  width: 24,
                  height: 24,
                  decoration: const BoxDecoration(
                    color: Color(0xFF2DB84B),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.check, color: Colors.white, size: 14),
                ),
              ),
          ],
        ),

        // ── Error message OR hint text ────────────────────
        if (widget.errorText != null) ...[
          const SizedBox(height: 4),
          Text(
            widget.errorText!,
            style: const TextStyle(fontSize: 11, color: Colors.red),
          ),
        ] else ...[
          const SizedBox(height: 6),
          Text(
            AppStrings.otpNote,
            style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
          ),
        ],
      ],
    );
  }
}
