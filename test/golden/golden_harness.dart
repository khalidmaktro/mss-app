import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_ce/hive_ce.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mss_app/app.dart';
import 'package:mss_app/core/data/mock/mock_backend.dart';
import 'package:mss_app/core/data/repositories/auth_repository.dart';
import 'package:mss_app/core/di/locator.dart';
import 'package:mss_app/core/localization/locale_provider.dart';
import 'package:mss_app/core/storage/hive_service.dart';
import 'package:mss_app/core/storage/hive_registrar.g.dart';
import 'package:provider/provider.dart';

/// Design frame: iPhone 14 Pro Max (428×926 logical, 54pt status bar,
/// 34pt home indicator).
const Size kDesignSize = Size(428, 926);

/// Fixed "now" so greetings, due dates and feed groups are stable.
final DateTime kNow = DateTime(2026, 10, 29, 9, 41);

Future<void> loadAppFonts() async {
  Future<void> family(String name, List<String> files) async {
    final loader = FontLoader(name);
    for (final f in files) {
      loader.addFont(
        Future<ByteData>.value(ByteData.view(File(f).readAsBytesSync().buffer)),
      );
    }
    await loader.load();
  }

  await family('HindSiliguri', <String>[
    for (final w in <int>[400, 500, 600]) 'assets/fonts/HindSiliguri-$w.ttf',
  ]);

  await family('Outfit', <String>[
    for (final w in <int>[400, 500, 600, 700]) 'assets/fonts/Outfit-$w.ttf',
  ]);
  await family('NotoSansBengali', <String>[
    for (final w in <int>[400, 500, 600]) 'assets/fonts/NotoSansBengali-$w.ttf',
  ]);
  await family('Urbanist', <String>[
    for (final w in <int>[400, 500, 600, 700]) 'assets/fonts/Urbanist-$w.ttf',
  ]);
}

Directory? _hiveDir;

/// Fresh Hive + DI + seeded demo data for each test.
Future<void> bootApp({
  String? phone,
  bool onboardingSeen = true,
  DateTime? now,
}) async {
  await locator.reset();
  await Hive.close();
  _hiveDir = Directory.systemTemp.createTempSync('mss_golden_');
  Hive.init(_hiveDir!.path);
  try {
    Hive.registerAdapters();
  } on HiveError {
    // Already registered in a previous test.
  }
  await HiveService.openBoxes();
  setupLocator(
    backend: () =>
        MockBackend.fromHive(clock: () => now ?? kNow)..latency = Duration.zero,
  );
  final backend = locator<MockBackend>();
  await backend.seedIfNeeded();
  final auth = locator<AuthRepository>();
  if (onboardingSeen) await auth.completeOnboarding();
  if (phone != null) {
    await auth.signIn(phone: phone, password: MockBackend.demoPassword);
  }
}

Future<void> pumpApp(WidgetTester tester, {String? location}) async {
  // flutter_test draws shadows without blur by default; render them as on
  // a device so the captures match the design.
  debugDisableShadows = false;
  addTearDown(() => debugDisableShadows = true);
  tester.view
    ..physicalSize = kDesignSize * 3
    ..devicePixelRatio = 3
    ..padding = const FakeViewPadding(top: 54 * 3, bottom: 34 * 3);
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    ChangeNotifierProvider<LocaleProvider>.value(
      value: locator<LocaleProvider>(),
      child: const App(),
    ),
  );
  if (location != null) locator<GoRouter>().go(location);
  await settle(tester);
}

/// Lets async asset loads (SVG, images) complete, then settles frames.
Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 6; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 60)),
    );
    await tester.pump(const Duration(milliseconds: 400));
  }
  // Pre-decode raster images so they appear in the capture.
  for (final element in find.byType(Image).evaluate()) {
    final image = (element.widget as Image).image;
    await tester.runAsync(() => precacheImage(image, element));
  }
  await tester.pump(const Duration(milliseconds: 400));
}

Future<void> cleanupHive() async {
  await Hive.close();
  _hiveDir?.deleteSync(recursive: true);
}
