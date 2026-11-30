import 'package:flutter/foundation.dart';

enum PaymentMethod { bkash, nagad, cash }

enum BillStatus { paid, due, overdue }

@immutable
class BillModel {
  const BillModel({
    required this.id,
    required this.ownerPhone,
    required this.month,
    required this.devices,
    required this.perDevice,
    required this.dueDate,
    this.paidAt,
    this.method,
  });

  final String id;
  final String ownerPhone;

  /// First day of the billed month.
  final DateTime month;
  final int devices;
  final int perDevice;
  final DateTime dueDate;
  final DateTime? paidAt;
  final PaymentMethod? method;

  int get amount => devices * perDevice;

  bool get isPaid => paidAt != null;

  BillStatus statusAt(DateTime now) {
    if (isPaid) return BillStatus.paid;
    final endOfDue = DateTime(dueDate.year, dueDate.month, dueDate.day + 1);
    return now.isBefore(endOfDue) ? BillStatus.due : BillStatus.overdue;
  }

  /// Whole days until the due date (0 = due today).
  int daysLeft(DateTime now) {
    final today = DateTime(now.year, now.month, now.day);
    final due = DateTime(dueDate.year, dueDate.month, dueDate.day);
    return due.difference(today).inDays;
  }

  BillModel markPaid(DateTime at, PaymentMethod via) => BillModel(
    id: id,
    ownerPhone: ownerPhone,
    month: month,
    devices: devices,
    perDevice: perDevice,
    dueDate: dueDate,
    paidAt: at,
    method: via,
  );
}
