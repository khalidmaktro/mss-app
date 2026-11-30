import 'package:mss_app/core/localization/l10n/app_localizations.dart';

/// Pure validation helpers. Each returns a localized error or null.
abstract final class Validators {
  static final RegExp _phone = RegExp(r'^01[3-9]\d{8}$');
  static final RegExp _email = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]{2,}$');

  /// Strips spaces/dashes and a leading +88 / 88.
  static String normalizePhone(String input) {
    var d = input.replaceAll(RegExp(r'[\s-]'), '');
    if (d.startsWith('+88')) d = d.substring(3);
    if (d.startsWith('88') && d.length == 13) d = d.substring(2);
    return d;
  }

  static String? required(String v, AppLocalizations l10n) =>
      v.trim().isEmpty ? l10n.errorRequired : null;

  static String? phone(String v, AppLocalizations l10n) {
    if (v.trim().isEmpty) return l10n.errorRequired;
    return _phone.hasMatch(normalizePhone(v)) ? null : l10n.errorPhoneInvalid;
  }

  static String? email(String v, AppLocalizations l10n) {
    if (v.trim().isEmpty) return l10n.errorRequired;
    return _email.hasMatch(v.trim()) ? null : l10n.errorEmailInvalid;
  }

  static String? password(String v, AppLocalizations l10n) {
    if (v.isEmpty) return l10n.errorRequired;
    return v.length < 6 ? l10n.errorPasswordShort : null;
  }

  static String? imei(String v, AppLocalizations l10n) {
    final d = v.replaceAll(RegExp(r'\s'), '');
    if (d.isEmpty) return l10n.errorRequired;
    return isValidImei(d) ? null : l10n.errorImeiInvalid;
  }

  /// IMEIs are exactly 15 digits.
  static bool isValidImei(String imei) => RegExp(r'^\d{15}$').hasMatch(imei);
}
