import 'package:hive_ce_flutter/hive_ce_flutter.dart';
import 'package:mss_app/core/data/models/activity_model.dart';
import 'package:mss_app/core/data/models/bill_model.dart';
import 'package:mss_app/core/data/models/schedule_model.dart';
import 'package:mss_app/core/data/models/shop_model.dart';
import 'package:mss_app/core/data/models/ticket_model.dart';
import 'package:mss_app/core/data/models/user_model.dart';
import 'package:mss_app/core/logger/app_logger.dart';
import 'package:mss_app/core/storage/hive_boxes.dart';
import 'package:mss_app/core/storage/hive_registrar.g.dart';

abstract final class HiveService {
  /// Initializes Hive, registers generated adapters and opens all boxes.
  /// Must be awaited before `setupLocator()`.
  static Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapters();
    await openBoxes();
    AppLogger.i('Hive initialized');
  }

  static Future<void> openBoxes() async {
    await Future.wait(<Future<Box<dynamic>>>[
      Hive.openBox<dynamic>(HiveBoxes.settingsBox),
      Hive.openBox<dynamic>(HiveBoxes.cacheBox),
      Hive.openBox<UserModel>(HiveBoxes.usersBox),
      Hive.openBox<ShopModel>(HiveBoxes.shopsBox),
      Hive.openBox<BillModel>(HiveBoxes.billsBox),
      Hive.openBox<ActivityModel>(HiveBoxes.activitiesBox),
      Hive.openBox<TicketModel>(HiveBoxes.ticketsBox),
      Hive.openBox<ScheduleModel>(HiveBoxes.schedulesBox),
    ]);
  }
}
