import 'dart:io';

import 'package:hive_ce/hive_ce.dart';
import 'package:mss_app/core/data/mock/mock_backend.dart';
import 'package:mss_app/core/storage/hive_registrar.g.dart';
import 'package:mss_app/core/storage/hive_service.dart';
import 'package:mss_app/core/storage/hive_boxes.dart';
import 'package:mss_app/core/storage/local_storage.dart';

/// Opens Hive in a temp dir and returns a seeded backend with [now].
Future<(MockBackend, LocalStorage, Directory)> openTestBackend(
  DateTime Function() now,
) async {
  final dir = Directory.systemTemp.createTempSync('mss_test_');
  Hive.init(dir.path);
  try {
    Hive.registerAdapters();
  } on HiveError {
    // Registered by an earlier test in this isolate.
  }
  await HiveService.openBoxes();
  final backend = MockBackend.fromHive(clock: now)..latency = Duration.zero;
  await backend.seedIfNeeded();
  final storage = LocalStorage(
    settingsBox: Hive.box<dynamic>(HiveBoxes.settingsBox),
    cacheBox: Hive.box<dynamic>(HiveBoxes.cacheBox),
  );
  return (backend, storage, dir);
}

Future<void> closeTestBackend(Directory dir) async {
  await Hive.close();
  dir.deleteSync(recursive: true);
}
