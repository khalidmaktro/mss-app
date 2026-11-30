import 'package:flutter/foundation.dart';
import 'package:mss_app/core/data/models/bill_model.dart';

enum ActivityType {
  paymentDue,
  alarmTriggered,
  alertsOff,
  alertsOn,
  paymentReceived,
  deviceOnline,
  deviceAdded,
}

enum ActivityCategory { alerts, billing, devices }

/// One entry in the Activity feed. Text is built from [type] + params at
/// render time so it follows the current language.
@immutable
class ActivityModel {
  const ActivityModel({
    required this.id,
    required this.ownerPhone,
    required this.type,
    required this.createdAt,
    required this.read,
    this.shopName,
    this.amount,
    this.devices,
    this.dueDate,
    this.month,
    this.method,
  });

  final String id;
  final String ownerPhone;
  final ActivityType type;
  final DateTime createdAt;
  final bool read;
  final String? shopName;
  final int? amount;
  final int? devices;
  final DateTime? dueDate;
  final DateTime? month;
  final PaymentMethod? method;

  ActivityCategory get category => switch (type) {
    ActivityType.alarmTriggered ||
    ActivityType.alertsOff ||
    ActivityType.alertsOn => ActivityCategory.alerts,
    ActivityType.paymentDue ||
    ActivityType.paymentReceived => ActivityCategory.billing,
    ActivityType.deviceOnline ||
    ActivityType.deviceAdded => ActivityCategory.devices,
  };

  ActivityModel markRead() => ActivityModel(
    id: id,
    ownerPhone: ownerPhone,
    type: type,
    createdAt: createdAt,
    read: true,
    shopName: shopName,
    amount: amount,
    devices: devices,
    dueDate: dueDate,
    month: month,
    method: method,
  );
}
