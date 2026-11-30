import 'package:mss_app/core/base/live_view_model.dart';
import 'package:mss_app/core/data/models/bill_model.dart';
import 'package:mss_app/core/data/repositories/billing_repository.dart';
import 'package:mss_app/core/network/api_exception.dart';
import 'package:mss_app/core/network/api_result.dart';

class BillingViewModel extends LiveViewModel {
  BillingViewModel(this._repo) : super(_repo.changes);

  final BillingRepository _repo;

  List<BillModel> _bills = const <BillModel>[];
  BillModel? _open;
  bool paying = false;

  DateTime get now => _repo.now();

  /// All unpaid shop dues combined, if any.
  BillModel? get openBill => _open;

  /// Paid bills, newest first.
  List<BillModel> get history => _bills;

  @override
  Future<void> load({bool silent = false}) async {
    if (!silent && _bills.isEmpty) setLoading();
    final result = await _repo.getBills();
    if (isDisposed) return;
    _open = _repo.cachedOpenBill();
    switch (result) {
      case Success(:final data):
        _bills = data;
        setSuccess();
      case Failure(:final exception):
        if (_bills.isEmpty) setError(exception.toString(), error: exception);
    }
  }

  /// Returns the paid bill, or throws the [ApiException] for the view.
  Future<BillModel> pay(PaymentMethod method) async {
    if (openBill == null) {
      throw const ApiException(type: ApiErrorType.notFound);
    }
    paying = true;
    refreshUi();
    final result = await _repo.payAll(method);
    paying = false;
    refreshUi();
    return switch (result) {
      Success(:final data) => data,
      Failure(:final exception) => throw exception,
    };
  }
}
