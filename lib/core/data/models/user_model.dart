import 'package:flutter/foundation.dart';

@immutable
class UserModel {
  const UserModel({
    required this.phone,
    required this.name,
    required this.email,
    required this.passwordHash,
    required this.memberSince,
    this.avatarAsset,
  });

  /// Normalised 11-digit Bangladeshi number, e.g. `01712345678`.
  final String phone;
  final String name;
  final String email;
  final String passwordHash;
  final DateTime memberSince;
  final String? avatarAsset;

  String get firstName => name.trim().split(RegExp(r'\s+')).first;

  String get initials {
    final parts = name.trim().split(RegExp(r'\s+'));
    return parts.take(2).map((p) => p.isEmpty ? '' : p[0]).join().toUpperCase();
  }
}
