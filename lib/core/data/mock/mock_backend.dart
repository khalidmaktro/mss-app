import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:hive_ce/hive_ce.dart';
import 'package:mss_app/core/data/models/activity_model.dart';
import 'package:mss_app/core/data/models/bill_model.dart';
import 'package:mss_app/core/data/models/schedule_model.dart';
import 'package:mss_app/core/data/models/shop_model.dart';
import 'package:mss_app/core/data/models/ticket_model.dart';
import 'package:mss_app/core/data/models/user_model.dart';
import 'package:mss_app/core/logger/app_logger.dart';
import 'package:mss_app/core/network/api_exception.dart';
import 'package:mss_app/core/storage/hive_boxes.dart';
import 'package:mss_app/core/theme/app_assets.dart';

typedef Clock = DateTime Function();

/// Local stand-in for the MSS backend, persisted in Hive.
///
/// Repositories call this through the same `Future<ApiResult<T>>` contract a
/// real API would use, so swapping in Dio-based remote data sources later
/// does not touch any ViewModel or screen.
///
/// Demo accounts (password `123456`, or sign in with the email):
///   * 01712345678 / rain@example.com — both shops due in 7 days.
///   * 01812345678 / rain.locked@example.com — one shop overdue → paused.
class MockBackend extends ChangeNotifier {
  MockBackend({
    required this._users,
    required this._shops,
    required this._bills,
    required this._activities,
    required this._tickets,
    required this._schedules,
    required this._settings,
    Clock? clock,
    this.latency = const Duration(milliseconds: 450),
    this.supportReplyDelay = const Duration(seconds: 20),
  }) : _clock = clock ?? DateTime.now;

  factory MockBackend.fromHive({Clock? clock}) => MockBackend(
    users: Hive.box<UserModel>(HiveBoxes.usersBox),
    shops: Hive.box<ShopModel>(HiveBoxes.shopsBox),
    bills: Hive.box<BillModel>(HiveBoxes.billsBox),
    activities: Hive.box<ActivityModel>(HiveBoxes.activitiesBox),
    tickets: Hive.box<TicketModel>(HiveBoxes.ticketsBox),
    schedules: Hive.box<ScheduleModel>(HiveBoxes.schedulesBox),
    settings: Hive.box<dynamic>(HiveBoxes.settingsBox),
    clock: clock,
  );

  static const int perDeviceFee = 300;
  static const int _seedVersion = 2;
  static const String demoPassword = '123456';

  final Box<UserModel> _users;
  final Box<ShopModel> _shops;
  final Box<BillModel> _bills;
  final Box<ActivityModel> _activities;
  final Box<TicketModel> _tickets;
  final Box<ScheduleModel> _schedules;
  final Box<dynamic> _settings;
  final Clock _clock;

  /// Simulated network delay. Tests set this to zero.
  Duration latency;
  final Duration supportReplyDelay;
  final math.Random _rng = math.Random();
  final List<Timer> _timers = <Timer>[];

  DateTime now() => _clock();

  Future<void> _wait() => latency == Duration.zero
      ? Future<void>.value()
      : Future<void>.delayed(latency);

  static String hash(String password) =>
      sha256.convert(utf8.encode('mss::$password')).toString();

  // ───────────────────────────── Auth ─────────────────────────────

  UserModel? user(String phone) => _users.get(phone);

  /// Until the real auth API is integrated, ANY valid phone number / email
  /// with ANY password signs in: unknown logins get a fresh account on the
  /// spot. Set to false (or delete with the mock) when the API is wired up.
  static bool acceptAnyLogin = true;

  /// [login] is a phone number or an email address.
  Future<UserModel> signIn(String login, String password) async {
    await _wait();
    final key = login.trim().toLowerCase();
    final isEmail = key.contains('@');
    final user = isEmail
        ? _users.values.where((u) => u.email.toLowerCase() == key).firstOrNull
        : _users.get(login);

    if (acceptAnyLogin) {
      if (user != null) return user;
      final phone = isEmail ? _phoneForEmail() : login;
      final created = UserModel(
        phone: phone,
        name: 'Shop Owner',
        email: isEmail ? key : '',
        passwordHash: hash(password),
        memberSince: now(),
      );
      await _users.put(phone, created);
      notifyListeners();
      return created;
    }

    if (user == null || user.passwordHash != hash(password)) {
      throw const ApiException(type: ApiErrorType.invalidCredentials);
    }
    return user;
  }

  /// Unused 017… number for an account created from an email login.
  String _phoneForEmail() {
    String p;
    do {
      p = '017${_digits(8)}';
    } while (_users.containsKey(p));
    return p;
  }

  Future<UserModel> signUp({
    required String name,
    required String phone,
    required String email,
    required String password,
  }) async {
    await _wait();
    final emailTaken = _users.values.any(
      (u) => u.email.toLowerCase() == email.trim().toLowerCase(),
    );
    if (_users.containsKey(phone) || emailTaken) {
      throw const ApiException(type: ApiErrorType.accountExists);
    }
    final user = UserModel(
      phone: phone,
      name: name.trim(),
      email: email.trim(),
      passwordHash: hash(password),
      memberSince: now(),
    );
    await _users.put(phone, user);
    notifyListeners();
    return user;
  }

  // ───────────────────────────── Shops ─────────────────────────────

  List<ShopModel> shopsOf(String phone) =>
      _shops.values.where((s) => s.ownerPhone == phone).toList()
        ..sort((a, b) => a.installedAt.compareTo(b.installedAt));

  ShopModel? shop(String id) => _shops.get(id);

  Future<List<ShopModel>> fetchShops(String phone) async {
    await _wait();
    await applySchedules();
    return shopsOf(phone);
  }

  Future<ShopModel> updateShop(ShopModel shop) async {
    await _wait();
    final old = _shops.get(shop.id);
    if (old == null) throw const ApiException(type: ApiErrorType.notFound);
    var next = shop;
    if (old.alarmOn != shop.alarmOn) {
      // A manual switch holds until the schedule's next ON/OFF time.
      next = shop.copyWith(alarmChangedAt: now());
    }
    await _shops.put(next.id, next);
    if (old.alertsOn != next.alertsOn) {
      await _addActivity(
        next.ownerPhone,
        next.alertsOn ? ActivityType.alertsOn : ActivityType.alertsOff,
        read: true,
        shopName: next.name,
      );
    }
    notifyListeners();
    return next;
  }

  Future<ShopModel> addDevice({
    required String phone,
    required String name,
    required String address,
    required String imei,
  }) async {
    await _wait();
    if (_shops.values.any((s) => s.imei == imei)) {
      throw const ApiException(type: ApiErrorType.deviceExists);
    }
    final existing = shopsOf(phone);
    final t = now();
    final shop = ShopModel(
      id: 'shop_${t.microsecondsSinceEpoch}',
      ownerPhone: phone,
      name: name.trim(),
      address: address.trim(),
      imei: imei,
      simNumber: '01${3 + _rng.nextInt(7)}${_digits(8)}',
      installedAt: t,
      firstSeenAt: t,
      lastSeenAt: t,
      online: true,
      deviceActive: true,
      alarmOn: true,
      alertsOn: true,
      colorIndex: existing.length % 2,
      // First month's fee for the new device, due in a week.
      dueAmount: perDeviceFee,
      dueDate: DateTime(t.year, t.month, t.day + 7),
    );
    await _shops.put(shop.id, shop);
    await _addActivity(phone, ActivityType.deviceAdded, shopName: shop.name);
    notifyListeners();
    return shop;
  }

  // ──────────────────────────── Billing ────────────────────────────
  //
  // Each shop carries its own monthly due. The Billing screen shows the
  // combined open amount; a shop whose own due is overdue is paused.

  /// Paid bills (history), newest first.
  List<BillModel> billsOf(String phone) =>
      _bills.values.where((b) => b.ownerPhone == phone && b.isPaid).toList()
        ..sort((a, b) {
          final m = b.month.compareTo(a.month);
          return m != 0 ? m : b.paidAt!.compareTo(a.paidAt!);
        });

  /// All unpaid shop dues combined, or null when everything is paid.
  BillModel? openBill(String phone) {
    final due = shopsOf(phone).where((s) => s.hasDue()).toList();
    if (due.isEmpty) return null;
    final t = now();
    final earliest = due
        .map((s) => s.dueDate!)
        .reduce((a, b) => a.isBefore(b) ? a : b);
    return BillModel(
      id: 'open_$phone',
      ownerPhone: phone,
      month: DateTime(t.year, t.month),
      devices: due.length,
      perDevice: due.fold<int>(0, (sum, s) => sum + s.dueAmount) ~/ due.length,
      dueDate: earliest,
    );
  }

  Future<List<BillModel>> fetchBills(String phone) async {
    await _wait();
    return billsOf(phone);
  }

  /// Pays every open shop due of [phone].
  Future<BillModel> payAll(String phone, PaymentMethod method) async {
    await _wait();
    await _wait();
    final due = shopsOf(phone).where((s) => s.hasDue()).toList();
    if (due.isEmpty) throw const ApiException(type: ApiErrorType.notFound);
    return _settle(phone, due, method);
  }

  /// Pays one shop's due — unlocks it if it was paused.
  Future<BillModel> payShop(String shopId, PaymentMethod method) async {
    await _wait();
    await _wait();
    final s = _shops.get(shopId);
    if (s == null || !s.hasDue()) {
      throw const ApiException(type: ApiErrorType.notFound);
    }
    return _settle(s.ownerPhone, <ShopModel>[s], method);
  }

  Future<BillModel> _settle(
    String phone,
    List<ShopModel> shops,
    PaymentMethod method,
  ) async {
    final t = now();
    final amount = shops.fold<int>(0, (sum, s) => sum + s.dueAmount);
    final bill = BillModel(
      id: 'bill_${t.microsecondsSinceEpoch}',
      ownerPhone: phone,
      month: DateTime(t.year, t.month),
      devices: shops.length,
      perDevice: amount ~/ shops.length,
      dueDate: shops.first.dueDate ?? t,
      paidAt: t,
      method: method,
    );
    await _bills.put(bill.id, bill);
    for (final s in shops) {
      await _shops.put(s.id, s.copyWith(clearDue: true));
    }
    if (openBill(phone) == null) {
      // Payment-due reminders are resolved once everything is paid.
      for (final a in _activities.values.toList()) {
        if (a.ownerPhone == phone &&
            a.type == ActivityType.paymentDue &&
            !a.read) {
          await _activities.put(a.id, a.markRead());
        }
      }
    }
    await _addActivity(
      phone,
      ActivityType.paymentReceived,
      read: true,
      amount: amount,
      method: method,
      month: bill.month,
    );
    notifyListeners();
    return bill;
  }

  // ─────────────────────────── Schedules ───────────────────────────

  List<ScheduleModel> schedulesOf(String shopId) =>
      _schedules.values.where((s) => s.shopId == shopId).toList()
        ..sort((a, b) => a.createdAt.compareTo(b.createdAt));

  Future<List<ScheduleModel>> fetchSchedules(String shopId) async {
    await _wait();
    return schedulesOf(shopId);
  }

  Future<ScheduleModel> saveSchedule(ScheduleModel schedule) async {
    await _wait();
    await _schedules.put(schedule.id, schedule);
    final s = _shops.get(schedule.shopId);
    if (s != null && !s.scheduleEnabled) {
      await _shops.put(s.id, s.copyWith(scheduleEnabled: true));
    }
    await applySchedules(force: true);
    notifyListeners();
    return schedule;
  }

  Future<void> deleteSchedule(String id) async {
    await _wait();
    await _schedules.delete(id);
    notifyListeners();
  }

  Future<ScheduleModel> setScheduleActive(String id, bool enabled) async {
    final s = _schedules.get(id);
    if (s == null) throw const ApiException(type: ApiErrorType.notFound);
    final next = s.copyWith(enabled: enabled);
    await _schedules.put(id, next);
    await applySchedules(force: true);
    notifyListeners();
    return next;
  }

  Future<ShopModel> setUseSchedule(String shopId, bool enabled) async {
    final s = _shops.get(shopId);
    if (s == null) throw const ApiException(type: ApiErrorType.notFound);
    final next = s.copyWith(scheduleEnabled: enabled);
    await _shops.put(shopId, next);
    if (enabled) await applySchedules(force: true);
    notifyListeners();
    return _shops.get(shopId)!;
  }

  /// Switches each scheduled shop's alarm to what its schedule says now.
  /// A manual switch wins until the next scheduled ON/OFF time; [force]
  /// applies the schedule immediately (after it was edited or turned on).
  Future<void> applySchedules({bool force = false}) async {
    final t = now();
    var changed = false;
    for (final shop in _shops.values.toList()) {
      if (!shop.scheduleEnabled) continue;
      final active = schedulesOf(shop.id).where((s) => s.enabled).toList();
      final last = ScheduleMath.lastEvent(active, t);
      if (last == null) continue;
      final manualAfter =
          shop.alarmChangedAt != null && shop.alarmChangedAt!.isAfter(last.at);
      if ((force || !manualAfter) && shop.alarmOn != last.on) {
        await _shops.put(
          shop.id,
          shop.copyWith(alarmOn: last.on, alarmChangedAt: force ? t : last.at),
        );
        changed = true;
      }
    }
    if (changed) notifyListeners();
  }

  /// Re-checks schedules every minute while the app runs.
  void startScheduler() {
    _timers.add(
      Timer.periodic(const Duration(minutes: 1), (_) => applySchedules()),
    );
  }

  // ─────────────────────────── Activity ───────────────────────────

  List<ActivityModel> activitiesOf(String phone) =>
      _activities.values.where((a) => a.ownerPhone == phone).toList()
        ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

  Future<List<ActivityModel>> fetchActivities(String phone) async {
    await _wait();
    return activitiesOf(phone);
  }

  Future<void> markActivityRead(String id) async {
    final a = _activities.get(id);
    if (a == null || a.read) return;
    await _activities.put(id, a.markRead());
    notifyListeners();
  }

  Future<void> _addActivity(
    String phone,
    ActivityType type, {
    bool read = false,
    String? shopName,
    int? amount,
    int? devices,
    DateTime? dueDate,
    DateTime? month,
    PaymentMethod? method,
  }) async {
    final t = now();
    final id = 'act_${t.microsecondsSinceEpoch}_${_rng.nextInt(9999)}';
    await _activities.put(
      id,
      ActivityModel(
        id: id,
        ownerPhone: phone,
        type: type,
        createdAt: t,
        read: read,
        shopName: shopName,
        amount: amount,
        devices: devices,
        dueDate: dueDate,
        month: month,
        method: method,
      ),
    );
  }

  // ─────────────────────────── Support ───────────────────────────

  List<TicketModel> ticketsOf(String phone) =>
      _tickets.values.where((t) => t.ownerPhone == phone).toList()
        ..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));

  Future<List<TicketModel>> fetchTickets(String phone) async {
    await _wait();
    return ticketsOf(phone);
  }

  Future<TicketModel> createTicket({
    required String ownerPhone,
    required String title,
    required String description,
    required String phone,
    String? attachmentName,
  }) async {
    await _wait();
    final ids = _tickets.values
        .map((t) => int.tryParse(t.id.replaceAll('TKT-', '')) ?? 1000)
        .fold<int>(1000, math.max);
    final ticket = TicketModel(
      id: 'TKT-${ids + 1}',
      ownerPhone: ownerPhone,
      title: title.trim(),
      description: description.trim(),
      phone: phone,
      createdAt: now(),
      status: TicketStatus.open,
      read: true,
      attachmentName: attachmentName,
    );
    await _tickets.put(ticket.id, ticket);
    notifyListeners();
    _scheduleSupportReply(ticket.id);
    return ticket;
  }

  Future<void> markTicketRead(String id) async {
    final t = _tickets.get(id);
    if (t == null || t.read) return;
    await _tickets.put(id, t.markRead());
    notifyListeners();
  }

  void _scheduleSupportReply(String id) {
    if (supportReplyDelay == Duration.zero) return;
    _timers.add(
      Timer(supportReplyDelay, () async {
        final t = _tickets.get(id);
        if (t == null || t.status == TicketStatus.answered) return;
        final user = _users.get(t.ownerPhone);
        await _tickets.put(
          id,
          t.answer(
            'Hi ${user?.firstName ?? 'there'}, thanks for reaching out. '
            'Our team has received "${t.title}" and will call you on '
            '${t.phone} shortly.',
            now(),
          ),
        );
        AppLogger.i('Support replied to $id');
        notifyListeners();
      }),
    );
  }

  // ───────────────────────────── Seed ─────────────────────────────

  /// Creates the demo accounts the first time the app runs (or when the
  /// demo data format changes).
  Future<void> seedIfNeeded() async {
    if (_settings.get(HiveKeys.seedVersion) == _seedVersion) return;
    await _users.clear();
    await _shops.clear();
    await _bills.clear();
    await _activities.clear();
    await _tickets.clear();
    await _schedules.clear();
    await _seedAccount('01712345678', locked: false);
    await _seedAccount('01812345678', locked: true);
    await _settings.put(HiveKeys.seedVersion, _seedVersion);
    await applySchedules();
    AppLogger.i('Mock backend seeded with demo accounts');
  }

  Future<void> _seedAccount(String phone, {required bool locked}) async {
    final t = now();
    final today = DateTime(t.year, t.month, t.day);
    final joined = DateTime(t.year, t.month - 4, 2);

    await _users.put(
      phone,
      UserModel(
        phone: phone,
        name: 'Rain Altmann',
        email: locked ? 'rain.locked@example.com' : 'rain@example.com',
        passwordHash: hash(demoPassword),
        memberSince: joined,
        avatarAsset: AppImages.avatarDemo,
      ),
    );

    // Account A: both shops due in 7 days → "Payment due ৳600".
    // Account L: shop 1 paid; shop 2 overdue → that shop is paused.
    final dueSoon = today.add(const Duration(days: 7));
    final overdue = today.subtract(const Duration(days: 3));
    final prefix = locked ? 'L' : 'A';
    final shops = <ShopModel>[
      ShopModel(
        id: 'shop_${prefix}1',
        ownerPhone: phone,
        name: 'Rain Electronics',
        address: 'Mirpur 10, Dhaka',
        imei: locked ? '865432109876550' : '865432109876543',
        simNumber: '01284648466',
        installedAt: joined,
        firstSeenAt: DateTime(t.year, t.month - 1, 7, 18, 40),
        lastSeenAt: today.add(const Duration(hours: 15, minutes: 19)),
        online: true,
        deviceActive: true,
        alarmOn: true,
        alertsOn: true,
        colorIndex: 0,
        dueAmount: locked ? 0 : perDeviceFee,
        dueDate: locked ? null : dueSoon,
        scheduleEnabled: true,
        callNumbers: const <String>['01911223344'],
      ),
      ShopModel(
        id: 'shop_${prefix}2',
        ownerPhone: phone,
        name: 'Rain Mobile Point',
        address: 'Banani, Dhaka',
        imei: locked ? '865432109871130' : '865432109871122',
        simNumber: locked ? '01911223344' : '01398765432',
        installedAt: joined.add(const Duration(days: 8)),
        firstSeenAt: DateTime(t.year, t.month - 1, 7, 18, 40),
        lastSeenAt: today.add(const Duration(hours: 15, minutes: 17)),
        online: true,
        deviceActive: true,
        alarmOn: true,
        alertsOn: false,
        colorIndex: 1,
        dueAmount: perDeviceFee,
        dueDate: locked ? overdue : dueSoon,
      ),
    ];
    for (final s in shops) {
      await _shops.put(s.id, s);
    }

    // "Night guard": alarm ON 9:00 PM, OFF 9:00 AM, every day.
    final schedule = ScheduleModel(
      id: 'sch_${prefix}1',
      shopId: 'shop_${prefix}1',
      name: 'Night guard',
      onEnabled: true,
      onMinute: 21 * 60,
      offEnabled: true,
      offMinute: 9 * 60,
      days: const <int>[1, 2, 3, 4, 5, 6, 7],
      enabled: true,
      createdAt: joined,
    );
    await _schedules.put(schedule.id, schedule);

    // Four paid months of history.
    const methods = <PaymentMethod>[
      PaymentMethod.bkash,
      PaymentMethod.nagad,
      PaymentMethod.cash,
      PaymentMethod.bkash,
    ];
    for (var i = 4; i >= 1; i--) {
      final m = DateTime(t.year, t.month - i);
      final id = 'bill_${phone}_${m.year}_${m.month}';
      await _bills.put(
        id,
        BillModel(
          id: id,
          ownerPhone: phone,
          month: m,
          devices: 2,
          perDevice: perDeviceFee,
          dueDate: DateTime(m.year, m.month, 5),
          paidAt: DateTime(m.year, m.month, 3, 11, 5),
          method: methods[i - 1],
        ),
      );
    }

    final yesterday = today.subtract(const Duration(days: 1));
    final lastMonth = DateTime(t.year, t.month - 1);
    final acts = <ActivityModel>[
      ActivityModel(
        id: 'act_${prefix}1',
        ownerPhone: phone,
        type: ActivityType.paymentDue,
        createdAt: today.add(const Duration(hours: 9)),
        read: false,
        amount: locked ? perDeviceFee : perDeviceFee * 2,
        devices: locked ? 1 : 2,
        dueDate: locked ? overdue : dueSoon,
      ),
      ActivityModel(
        id: 'act_${prefix}2',
        ownerPhone: phone,
        type: ActivityType.alarmTriggered,
        createdAt: today.add(const Duration(hours: 2, minutes: 14)),
        read: false,
        shopName: 'Rain Electronics',
      ),
      ActivityModel(
        id: 'act_${prefix}3',
        ownerPhone: phone,
        type: ActivityType.alertsOff,
        createdAt: yesterday.add(const Duration(hours: 9, minutes: 20)),
        read: true,
        shopName: 'Rain Mobile Point',
      ),
      ActivityModel(
        id: 'act_${prefix}4',
        ownerPhone: phone,
        type: ActivityType.paymentReceived,
        createdAt: yesterday.add(const Duration(hours: 11, minutes: 5)),
        read: true,
        amount: perDeviceFee * 2,
        method: PaymentMethod.bkash,
        month: lastMonth,
      ),
      ActivityModel(
        id: 'act_${prefix}5',
        ownerPhone: phone,
        type: ActivityType.deviceOnline,
        createdAt: today.subtract(const Duration(days: 5)),
        read: true,
        shopName: 'Rain Electronics',
      ),
    ];
    for (final a in acts) {
      await _activities.put(a.id, a);
    }

    final tickets = <TicketModel>[
      TicketModel(
        id: locked ? 'TKT-1043' : 'TKT-1042',
        ownerPhone: phone,
        title: 'Alarm not responding',
        description:
            'My alarm is not responding since last night. I tried turning it '
            'on and off but nothing happens.',
        phone: phone,
        createdAt: today.subtract(const Duration(hours: 2)),
        status: TicketStatus.answered,
        read: false,
        attachmentName: 'device-photo.jpg',
        response:
            'Hi Rain, we restarted your device from our side. Please check '
            'the alarm now. If the problem continues, send a new ticket and '
            'we will visit your shop.',
        respondedAt: today.subtract(const Duration(hours: 1)),
      ),
      TicketModel(
        id: locked ? 'TKT-1032' : 'TKT-1031',
        ownerPhone: phone,
        title: 'SIM balance issue',
        description: 'The device SIM shows low balance.',
        phone: phone,
        createdAt: today.subtract(const Duration(days: 10)),
        status: TicketStatus.answered,
        read: true,
        response: 'Resolved. Thanks for your patience.',
        respondedAt: today.subtract(const Duration(days: 9)),
      ),
      TicketModel(
        id: locked ? 'TKT-1019' : 'TKT-1018',
        ownerPhone: phone,
        title: 'Change shop name',
        description: 'Please rename Rain Mobile Point to Rain Mobile Plaza.',
        phone: phone,
        createdAt: today.subtract(const Duration(days: 18)),
        status: TicketStatus.open,
        read: true,
      ),
    ];
    for (final tk in tickets) {
      await _tickets.put(tk.id, tk);
    }
  }

  String _digits(int n) =>
      List<String>.generate(n, (_) => _rng.nextInt(10).toString()).join();

  @override
  void dispose() {
    for (final t in _timers) {
      t.cancel();
    }
    super.dispose();
  }
}
