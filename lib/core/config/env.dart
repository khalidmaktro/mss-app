import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:mss_app/core/config/app_constants.dart';

/// Typed access to values loaded from the `.env` asset.
///
/// `dotenv.load()` must have completed before these getters are used.
abstract final class Env {
  static const String _baseUrlKey = 'BASE_URL';
  static const String _socketUrlKey = 'SOCKET_URL';

  static String get baseUrl => _read(_baseUrlKey, AppConstants.defaultBaseUrl);

  static String get socketUrl =>
      _read(_socketUrlKey, AppConstants.defaultSocketUrl);

  static String _read(String key, String fallback) {
    if (!dotenv.isInitialized) return fallback;
    final value = dotenv.maybeGet(key);
    return (value == null || value.isEmpty) ? fallback : value;
  }
}
