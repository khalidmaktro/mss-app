import 'package:flutter/widgets.dart';
import 'package:mss_app/core/config/app_constants.dart';
import 'package:mss_app/core/logger/app_logger.dart';
import 'package:mss_app/core/storage/local_storage.dart';

/// Holds the current app [Locale] and persists changes to Hive.
class LocaleProvider extends ChangeNotifier {
  LocaleProvider(this._storage) : _locale = _restore(_storage.localeCode);

  final LocalStorage _storage;
  Locale _locale;

  Locale get locale => _locale;

  static Locale _restore(String? code) {
    return AppConstants.supportedLocales.firstWhere(
      (l) => l.languageCode == code,
      orElse: () => AppConstants.defaultLocale,
    );
  }

  Future<void> setLocale(Locale locale) async {
    final supported = AppConstants.supportedLocales.any(
      (l) => l.languageCode == locale.languageCode,
    );
    if (!supported || locale.languageCode == _locale.languageCode) return;
    _locale = locale;
    notifyListeners();
    await _storage.setLocaleCode(locale.languageCode);
    AppLogger.i('Locale changed to ${locale.languageCode}');
  }
}
