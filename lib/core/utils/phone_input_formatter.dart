import 'dart:math' as math;

import 'package:flutter/services.dart';

/// Makes Bangladeshi mobile numbers easy to enter:
///
/// * keeps digits only and caps at 11 (`01XXXXXXXXX`);
/// * strips a pasted/autofilled `+880` / `880` country code;
/// * adds the leading `0` when typing starts with `1` (`1712…` → `01712…`);
/// * shows the number grouped as `01712 345 678`, keeping the cursor in place.
///
/// The stored value still validates after `Validators.normalizePhone`,
/// which removes the spaces.
class BdPhoneInputFormatter extends TextInputFormatter {
  static const int maxDigits = 11;

  /// Digits only, country code removed, leading 0 ensured, capped at 11.
  static String digitsOf(String input) {
    var d = input.replaceAll(RegExp(r'\D'), '');
    if (d.startsWith('880') && d.length > 10) d = d.substring(2);
    if (d.startsWith('1')) d = '0$d';
    return d.substring(0, math.min(d.length, maxDigits));
  }

  /// `01712345678` → `01712 345 678` (partial input grouped the same way).
  static String format(String digits) {
    final b = StringBuffer();
    for (var i = 0; i < digits.length; i++) {
      if (i == 5 || i == 8) b.write(' ');
      b.write(digits[i]);
    }
    return b.toString();
  }

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final digits = digitsOf(newValue.text);
    final formatted = format(digits);

    // Keep the caret after the same number of digits it followed before.
    final cursor = newValue.selection.baseOffset.clamp(0, newValue.text.length);
    var digitsBefore = digitsOf(newValue.text.substring(0, cursor)).length;
    if (digitsBefore > digits.length) digitsBefore = digits.length;
    var offset = 0;
    var seen = 0;
    while (offset < formatted.length && seen < digitsBefore) {
      if (formatted[offset] != ' ') seen++;
      offset++;
    }
    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: offset),
    );
  }
}
