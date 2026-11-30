import 'package:flutter/foundation.dart';

/// A shop with its single installed alarm device.
@immutable
class ShopModel {
  const ShopModel({
    required this.id,
    required this.ownerPhone,
    required this.name,
    required this.address,
    required this.imei,
    required this.simNumber,
    required this.installedAt,
    required this.firstSeenAt,
    required this.lastSeenAt,
    required this.online,
    required this.deviceActive,
    required this.alarmOn,
    required this.alertsOn,
    required this.colorIndex,
    this.dueAmount = 0,
    this.dueDate,
    this.scheduleEnabled = false,
    this.alarmChangedAt,
    this.callNumbers = const <String>[],
  });

  final String id;
  final String ownerPhone;
  final String name;

  /// Full address, e.g. "Mirpur 10, Dhaka".
  final String address;
  final String imei;
  final String simNumber;
  final DateTime installedAt;
  final DateTime firstSeenAt;
  final DateTime lastSeenAt;
  final bool online;
  final bool deviceActive;
  final bool alarmOn;
  final bool alertsOn;

  /// 0 = blue shop icon, 1 = orange shop icon.
  final int colorIndex;

  /// Unpaid monthly fee for this shop's device (৳), 0 when paid up.
  final int dueAmount;
  final DateTime? dueDate;

  /// "Use schedule" — the alarm follows this shop's schedules.
  final bool scheduleEnabled;

  /// When the alarm was last switched (by hand or by a schedule).
  final DateTime? alarmChangedAt;

  /// Extra numbers called when the alarm fires (the login number is always
  /// called first and isn't stored here). Max 2 → "3 of 3".
  final List<String> callNumbers;

  /// Short area shown on Home, e.g. "Mirpur 10".
  String get area => address.split(',').first.trim();

  bool hasDue() => dueAmount > 0 && dueDate != null;

  /// Overdue → service paused for this shop until paid.
  bool isLockedAt(DateTime now) {
    if (!hasDue()) return false;
    final d = dueDate!;
    return !now.isBefore(DateTime(d.year, d.month, d.day + 1));
  }

  ShopModel copyWith({
    String? name,
    String? address,
    DateTime? lastSeenAt,
    bool? online,
    bool? deviceActive,
    bool? alarmOn,
    bool? alertsOn,
    int? dueAmount,
    DateTime? dueDate,
    bool clearDue = false,
    bool? scheduleEnabled,
    DateTime? alarmChangedAt,
    List<String>? callNumbers,
  }) => ShopModel(
    id: id,
    ownerPhone: ownerPhone,
    name: name ?? this.name,
    address: address ?? this.address,
    imei: imei,
    simNumber: simNumber,
    installedAt: installedAt,
    firstSeenAt: firstSeenAt,
    lastSeenAt: lastSeenAt ?? this.lastSeenAt,
    online: online ?? this.online,
    deviceActive: deviceActive ?? this.deviceActive,
    alarmOn: alarmOn ?? this.alarmOn,
    alertsOn: alertsOn ?? this.alertsOn,
    colorIndex: colorIndex,
    dueAmount: clearDue ? 0 : (dueAmount ?? this.dueAmount),
    dueDate: clearDue ? null : (dueDate ?? this.dueDate),
    scheduleEnabled: scheduleEnabled ?? this.scheduleEnabled,
    alarmChangedAt: alarmChangedAt ?? this.alarmChangedAt,
    callNumbers: callNumbers ?? this.callNumbers,
  );
}
