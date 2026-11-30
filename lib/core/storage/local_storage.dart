import 'package:hive_ce/hive_ce.dart';
import 'package:material_ui/material_ui.dart' show ThemeMode;
import 'package:mss_app/core/storage/hive_boxes.dart';

/// Typed key-value access to persisted settings.
class LocalStorage {
  LocalStorage({
    required Box<dynamic> settingsBox,
    required Box<dynamic> cacheBox,
  }) : _settings = settingsBox,
       _cache = cacheBox;

  final Box<dynamic> _settings;
  final Box<dynamic> _cache;

  String? get token => _settings.get(HiveKeys.token) as String?;

  Future<void> setToken(String? value) => value == null || value.isEmpty
      ? _settings.delete(HiveKeys.token)
      : _settings.put(HiveKeys.token, value);

  Future<void> clearToken() => _settings.delete(HiveKeys.token);

  String? get sessionPhone => _settings.get(HiveKeys.sessionPhone) as String?;

  Future<void> setSessionPhone(String? phone) => phone == null
      ? _settings.delete(HiveKeys.sessionPhone)
      : _settings.put(HiveKeys.sessionPhone, phone);

  bool get onboardingSeen =>
      (_settings.get(HiveKeys.onboardingSeen) as bool?) ?? false;

  Future<void> setOnboardingSeen() =>
      _settings.put(HiveKeys.onboardingSeen, true);

  String? get localeCode => _settings.get(HiveKeys.localeCode) as String?;

  Future<void> setLocaleCode(String code) =>
      _settings.put(HiveKeys.localeCode, code);

  ThemeMode get themeMode {
    final name = _settings.get(HiveKeys.themeMode) as String?;
    return ThemeMode.values.firstWhere(
      (mode) => mode.name == name,
      orElse: () => ThemeMode.system,
    );
  }

  Future<void> setThemeMode(ThemeMode mode) =>
      _settings.put(HiveKeys.themeMode, mode.name);

  /// Wipes settings and cache (e.g. on logout).
  Future<void> clearAll() async {
    await _settings.clear();
    await _cache.clear();
  }
}
