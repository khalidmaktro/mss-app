import 'package:flutter/foundation.dart';

enum TicketStatus { open, answered }

@immutable
class TicketModel {
  const TicketModel({
    required this.id,
    required this.ownerPhone,
    required this.title,
    required this.description,
    required this.phone,
    required this.createdAt,
    required this.status,
    required this.read,
    this.attachmentName,
    this.response,
    this.respondedAt,
  });

  /// Display id, e.g. `TKT-1042`.
  final String id;
  final String ownerPhone;
  final String title;
  final String description;
  final String phone;
  final DateTime createdAt;
  final TicketStatus status;

  /// False while there is an unseen support response.
  final bool read;
  final String? attachmentName;
  final String? response;
  final DateTime? respondedAt;

  DateTime get updatedAt => respondedAt ?? createdAt;

  TicketModel answer(String text, DateTime at) => TicketModel(
    id: id,
    ownerPhone: ownerPhone,
    title: title,
    description: description,
    phone: phone,
    createdAt: createdAt,
    status: TicketStatus.answered,
    read: false,
    attachmentName: attachmentName,
    response: text,
    respondedAt: at,
  );

  TicketModel markRead() => TicketModel(
    id: id,
    ownerPhone: ownerPhone,
    title: title,
    description: description,
    phone: phone,
    createdAt: createdAt,
    status: status,
    read: true,
    attachmentName: attachmentName,
    response: response,
    respondedAt: respondedAt,
  );
}
