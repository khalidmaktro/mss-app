import 'package:flutter_test/flutter_test.dart';
import 'package:mss_app/core/localization/l10n/app_localizations.dart';
import 'package:mss_app/core/utils/phone_input_formatter.dart';
import 'package:mss_app/core/utils/validators.dart';
import 'package:flutter/widgets.dart';

void main() {
  final f = BdPhoneInputFormatter();

  String type(String text) => f
      .formatEditUpdate(
        TextEditingValue.empty,
        TextEditingValue(
          text: text,
          selection: TextSelection.collapsed(offset: text.length),
        ),
      )
      .text;

  test('groups as 01712 345 678', () {
    expect(type('01712345678'), '01712 345 678');
    expect(type('0171'), '0171');
    expect(type('017123'), '01712 3');
  });

  test('adds the leading 0', () => expect(type('1712345678'), '01712 345 678'));

  test('strips +880 / 880 and junk', () {
    expect(type('+8801712345678'), '01712 345 678');
    expect(type('8801712345678'), '01712 345 678');
    expect(type('017-1234 5678'), '01712 345 678');
  });

  test(
    'caps at 11 digits',
    () => expect(type('017123456789999'), '01712 345 678'),
  );

  test('formatted value passes validation', () {
    final l10n = lookupAppLocalizations(const Locale('en'));
    expect(Validators.phone(type('1712345678'), l10n), isNull);
  });

  test('keeps the caret after the edited digit', () {
    // Delete the "7" in "01712 345 678" (caret was after it, offset 3).
    final r = f.formatEditUpdate(
      const TextEditingValue(text: '01712 345 678'),
      const TextEditingValue(
        text: '0112 345 678',
        selection: TextSelection.collapsed(offset: 2),
      ),
    );
    expect(r.text, '01123 456 78');
    expect(r.selection.baseOffset, 2);
  });
}
