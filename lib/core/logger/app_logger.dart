import 'package:flutter/foundation.dart';
import 'package:logger/logger.dart';

/// Single logging entry point for the whole app. Never use `print`.
///
/// Logs at [Level.debug] and above in debug/profile builds and at
/// [Level.warning] and above in release builds.
class AppLogger {
  AppLogger._()
    : _logger = Logger(
        // ProductionFilter honours [level] in every build mode. The default
        // DevelopmentFilter would drop *everything* in release builds.
        filter: ProductionFilter(),
        level: kReleaseMode ? Level.warning : Level.debug,
        printer: PrettyPrinter(
          methodCount: 0,
          errorMethodCount: 8,
          colors: true,
          printEmojis: true,
          dateTimeFormat: DateTimeFormat.onlyTimeAndSinceStart,
        ),
      );

  static final AppLogger instance = AppLogger._();

  final Logger _logger;

  static void d(Object? message) => instance._logger.d(message);

  static void i(Object? message) => instance._logger.i(message);

  static void w(Object? message, [Object? error, StackTrace? stackTrace]) =>
      instance._logger.w(message, error: error, stackTrace: stackTrace);

  static void e(Object? message, [Object? error, StackTrace? stackTrace]) =>
      instance._logger.e(message, error: error, stackTrace: stackTrace);
}
