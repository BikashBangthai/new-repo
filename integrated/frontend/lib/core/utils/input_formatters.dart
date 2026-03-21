import 'package:flutter/services.dart';

/// Allows only digits (0-9)
class DigitsOnlyFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final digitsOnly = newValue.text.replaceAll(RegExp(r'[^0-9]'), '');
    return newValue.copyWith(
      text: digitsOnly,
      selection: TextSelection.collapsed(offset: digitsOnly.length),
    );
  }
}

/// Auto formats DOB as DD/MM/YYYY
/// - Typing "4" for day → "04/"
/// - Typing "5" for month → "05/"
class DobInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final isDeleting = newValue.text.length < oldValue.text.length;
    if (isDeleting) {
      return newValue;
    }

    // Strip everything except digits
    String digits = newValue.text.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.length > 8) digits = digits.substring(0, 8);

    // ── Day: auto-prefix zero if first digit > 3 ──────────
    if (digits.length == 1) {
      final d1 = int.parse(digits[0]);
      if (d1 > 3) digits = '0$digits';
    }

    if (digits.length >= 2) {
      final day = int.parse(digits.substring(0, 2));
      if (day == 0) digits = '01${digits.substring(2)}';
      if (day > 31) digits = '31${digits.substring(2)}';
    }

    // ── Month: auto-prefix zero if first month digit > 1 ──
    if (digits.length == 3) {
      final m1 = int.parse(digits[2]);
      if (m1 > 1) digits = '${digits.substring(0, 2)}0${digits[2]}';
    }

    if (digits.length >= 4) {
      final month = int.parse(digits.substring(2, 4));
      if (month == 0) {
        digits = '${digits.substring(0, 2)}01${digits.substring(4)}';
      }
      if (month > 12) {
        digits = '${digits.substring(0, 2)}12${digits.substring(4)}';
      }
    }

    // ── Build formatted string with / separators ───────────
    String formatted = '';
    for (int i = 0; i < digits.length; i++) {
      if (i == 2 || i == 4) formatted += '/';
      formatted += digits[i];
    }

    return newValue.copyWith(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}

/// Auto converts text to uppercase — use for PAN field
class UpperCaseFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    return newValue.copyWith(
      text: newValue.text.toUpperCase(),
      selection: newValue.selection,
    );
  }
}
