import 'dart:ui';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mss_app/app.dart';
import 'package:mss_app/core/data/mock/mock_backend.dart';
import 'package:mss_app/core/di/locator.dart';
import 'package:mss_app/core/localization/locale_provider.dart';
import 'package:mss_app/core/logger/app_logger.dart';
import 'package:mss_app/core/storage/hive_service.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  // 1. Flutter bindings
  WidgetsFlutterBinding.ensureInitialized();

  // 2. Environment (.env). If it is missing, Env falls back to defaults.
  await dotenv.load(isOptional: true);

  // 3. Local storage
  await HiveService.init();

  // 4. Dependency injection (+ demo data for the local backend).

  setupLocator();
  await locator<MockBackend>().seedIfNeeded();
  locator<MockBackend>().startScheduler();

  // 5. Global error handlers
  FlutterError.onError = (details) {
    AppLogger.e(
      'Flutter error: ${details.exceptionAsString()}',
      details.exception,
      details.stack,
    );
  };
  PlatformDispatcher.instance.onError = (error, stack) {
    AppLogger.e('Uncaught platform error', error, stack);
    return true;
  };

  // 6. App
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider<LocaleProvider>.value(
          value: locator<LocaleProvider>(),
        ),
      ],
      child: const App(),
    ),
  );
}
