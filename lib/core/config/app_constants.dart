import 'package:flutter/widgets.dart';

/// App-wide constants. Keep values here instead of scattering magic numbers.
abstract final class AppConstants {
  static const String appName = 'Maktro';
  static const String appVersion = '1.0.0';

  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
  static const Duration sendTimeout = Duration(seconds: 30);

  /// Used when `.env` is missing or a key is not defined.
  static const String defaultBaseUrl = 'https://jsonplaceholder.typicode.com';
  static const String defaultSocketUrl = 'http://10.0.2.2:3000';

  static const Locale defaultLocale = Locale('en');
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('bn'),
    Locale('zh'),
  ];
}
