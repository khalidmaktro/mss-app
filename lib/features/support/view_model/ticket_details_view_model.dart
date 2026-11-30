import 'package:mss_app/core/base/live_view_model.dart';
import 'package:mss_app/core/data/models/ticket_model.dart';
import 'package:mss_app/core/data/repositories/support_repository.dart';
import 'package:mss_app/core/network/api_exception.dart';

class TicketDetailsViewModel extends LiveViewModel {
  TicketDetailsViewModel({
    required this.ticketId,
    required SupportRepository repo,
  }) : _repo = repo,
       super(repo.changes);

  final String ticketId;
  final SupportRepository _repo;
  TicketModel? _ticket;

  TicketModel? get ticket => _ticket;

  @override
  Future<void> load({bool silent = false}) async {
    _ticket = _repo.cachedTicket(ticketId);
    if (_ticket == null) {
      setError(
        'not found',
        error: const ApiException(type: ApiErrorType.notFound),
      );
      return;
    }
    setSuccess();
    if (!_ticket!.read) await _repo.markRead(ticketId);
  }
}
