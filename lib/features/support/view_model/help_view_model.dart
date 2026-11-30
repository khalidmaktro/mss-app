import 'package:mss_app/core/base/live_view_model.dart';
import 'package:mss_app/core/data/models/ticket_model.dart';
import 'package:mss_app/core/data/repositories/support_repository.dart';
import 'package:mss_app/core/network/api_result.dart';

class HelpViewModel extends LiveViewModel {
  HelpViewModel(this._repo) : super(_repo.changes);

  final SupportRepository _repo;
  List<TicketModel> _tickets = const <TicketModel>[];

  List<TicketModel> get tickets => _tickets;
  DateTime get now => _repo.now();

  @override
  Future<void> load({bool silent = false}) async {
    if (!silent && _tickets.isEmpty) setLoading();
    final result = await _repo.getTickets();
    if (isDisposed) return;
    switch (result) {
      case Success(:final data):
        _tickets = data;
        setSuccess();
      case Failure(:final exception):
        if (_tickets.isEmpty) setError(exception.toString(), error: exception);
    }
  }

  Future<void> refresh() => load(silent: true);
}
