/// Hive box names.
abstract final class HiveBoxes {
  /// User settings: token, locale, theme, session.
  static const String settingsBox = 'settingsBox';

  /// Offline cache for API data.
  static const String cacheBox = 'cacheBox';

  // Local data store used by the mock backend.
  static const String usersBox = 'usersBox';
  static const String shopsBox = 'shopsBox';
  static const String billsBox = 'billsBox';
  static const String activitiesBox = 'activitiesBox';
  static const String ticketsBox = 'ticketsBox';
  static const String schedulesBox = 'schedulesBox';
}

/// Keys used inside the boxes.
abstract final class HiveKeys {
  static const String token = 'token';
  static const String localeCode = 'localeCode';
  static const String themeMode = 'themeMode';
  static const String sessionPhone = 'sessionPhone';
  static const String onboardingSeen = 'onboardingSeen';
  static const String seedVersion = 'seedVersion';
}
