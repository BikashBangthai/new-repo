import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:design_kit/design_kit.dart';

import '../../../../../../core/constants/app_strings.dart';
import '../../../../../../core/utils/input_formatters.dart';
import '../../../../../../core/constants/colors.dart';
import 'dob_picker_dialog.dart';

class DobInputField extends StatelessWidget {
  final TextEditingController controller;
  final bool isDob;
  final ValueChanged<String>? onChanged;
  final String? errorText;

  const DobInputField({
    super.key,
    required this.controller,
    required this.isDob,
    this.onChanged,
    this.errorText,
  });

  @override
  Widget build(BuildContext context) {
    final bool hasError = errorText != null && errorText!.isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          alignment: Alignment.centerRight,
          children: [
            TextFieldWidget(
              textFieldWidgetInfo: TextFieldWidgetInfo(
                controller: controller,
                hintText: isDob ? AppStrings.dobHint : AppStrings.panHint,

                readOnly: false,
                keyboardType: isDob ? TextInputType.number : TextInputType.text,

                textCapitalization: isDob
                    ? TextCapitalization.none
                    : TextCapitalization.characters,

                inputFormatters: isDob
                    ? [DobInputFormatter()]
                    : [
                        UpperCaseFormatter(),
                        LengthLimitingTextInputFormatter(10),
                      ],

                enabledBorderColor: hasError
                    ? Colors.red
                    : Colors.grey.shade300,
                focusedBorderColor: hasError ? Colors.red : AppColors.hdfcBlue,

                suffixIcon: null,
                onTap: null,
              ),
            ),

            if (isDob)
              Positioned(
                right: 12,
                child: GestureDetector(
                  onTap: () async {
                    final picked = await showDialog<DateTime>(
                      context: context,
                      builder: (context) => DobPickerDialog(
                        initialDate: controller.text.isNotEmpty
                            ? _parseDate(controller.text)
                            : DateTime(1990),
                      ),
                    );

                    if (picked != null) {
                      final formatted =
                          '${picked.day.toString().padLeft(2, '0')}/${picked.month.toString().padLeft(2, '0')}/${picked.year}';

                      controller.text = formatted;
                      onChanged?.call(formatted);
                    }
                  },
                  child: const Icon(
                    Icons.calendar_today,
                    size: 20,
                    color: Colors.grey,
                  ),
                ),
              ),
          ],
        ),

        if (hasError) ...[
          const SizedBox(height: 4),
          Text(
            errorText!,
            style: const TextStyle(fontSize: 11, color: Colors.red),
          ),
        ],
      ],
    );
  }

  DateTime _parseDate(String text) {
    try {
      final parts = text.split('/');
      return DateTime(
        int.parse(parts[2]),
        int.parse(parts[1]),
        int.parse(parts[0]),
      );
    } catch (_) {
      return DateTime(1990);
    }
  }
}
