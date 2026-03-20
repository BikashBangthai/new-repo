import 'package:flutter/material.dart';
import 'amount_field_info.dart';

class AmountField extends StatelessWidget {
  final AmountFieldInfo? amountFieldInfo;

  const AmountField({
    super.key,
    this.amountFieldInfo,
  });

  @override
  Widget build(BuildContext context) {
    final bool isFocused =
        amountFieldInfo?.focusNode?.hasFocus ?? false;

    return Container(
      width: amountFieldInfo?.width,
      height: amountFieldInfo?.height,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: amountFieldInfo?.backgroundColor,
        borderRadius: BorderRadius.circular(
          amountFieldInfo?.borderRadius ?? 0,
        ),
        border: Border.all(
          color: isFocused
              ? amountFieldInfo?.focusedBorderColor ??
                  amountFieldInfo?.borderColor ??
                  Colors.transparent
              : amountFieldInfo?.borderColor ??
                  Colors.transparent,
          width: amountFieldInfo?.borderWidth ?? 0,
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextFormField(
              controller: amountFieldInfo?.controller,
              focusNode: amountFieldInfo?.focusNode,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              style: TextStyle(
                color: amountFieldInfo?.textColor,
              ),
              decoration: InputDecoration(
                hintText: amountFieldInfo?.hintText,
                border: InputBorder.none,
                isCollapsed: true,
              ),
              onChanged: amountFieldInfo?.onChanged,
              validator: amountFieldInfo?.validator,
            ),
          ),

          if (amountFieldInfo?.currencyText != null)
            Text(
              amountFieldInfo!.currencyText!,
              style: TextStyle(
                color: amountFieldInfo?.currencyTextColor,
              ),
            ),
        ],
      ),
    );
  }
}