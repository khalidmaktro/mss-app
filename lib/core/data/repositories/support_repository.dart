import 'package:flutter/foundation.dart';
import 'package:mss_app/core/data/mock/mock_backend.dart';
import 'package:mss_app/core/data/models/ticket_model.dart';
import 'package:mss_app/core/data/repositories/auth_repository.dart';
import 'package:mss_app/core/data/repositories/repository_utils.dart';
import 'package:mss_app/core/network/api_result.dart';

abstract interface class SupportRepository {
  Listenable get changes;
  DateTime now();
  Future<ApiResult<List<TicketModel>>> getTickets();
  TicketModel? cachedTicket(String id);
  Future<ApiResult<TicketModel>> createTicket({
    required String title,
    required String description,
    required String phone,
    String? attachmentName,
  });
  Future<void> markRead(String id);
}

class SupportRepositoryImpl implements SupportRepository {
  SupportRepositoryImpl({required this._backend, required this._auth});

  final MockBackend _backend;
  final AuthRepository _auth;

  String get _phone => _auth.currentUser!.phone;

  @override
  Listenable get changes => _backend;

  @override
  DateTime now() => _backend.now();

  @override
  Future<ApiResult<List<TicketModel>>> getTickets() =>
      guard(() => _backend.fetchTickets(_phone));

  @override
  TicketModel? cachedTicket(String id) {
    for (final t in _backend.ticketsOf(_phone)) {
      if (t.id == id) return t;
    }
    return null;
  }

  @override
  Future<ApiResult<TicketModel>> createTicket({
    required String title,
    required String description,
    required String phone,
    String? attachmentName,
  }) => guard(
    () => _backend.createTicket(
      ownerPhone: _phone,
      title: title,
      description: description,
      phone: phone,
      attachmentName: attachmentName,
    ),
  );

  @override
  Future<void> markRead(String id) => _backend.markTicketRead(id);
}
