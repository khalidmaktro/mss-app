import 'package:flutter/foundation.dart';
import 'package:mss_app/core/data/mock/mock_backend.dart';
import 'package:mss_app/core/data/models/bill_model.dart';
import 'package:mss_app/core/data/repositories/auth_repository.dart';
import 'package:mss_app/core/data/repositories/repository_utils.dart';
import 'package:mss_app/core/network/api_result.dart';

abstract interface class BillingRepository {
  Listenable get changes;
  DateTime now();

  /// Paid bills (payment history), newest first.
  Future<ApiResult<List<BillModel>>> getBills();

  /// All unpaid shop dues combined (null when everything is paid).
  BillModel? cachedOpenBill();

  /// Pays every open due.
  Future<ApiResult<BillModel>> payAll(PaymentMethod method);

  /// Pays one shop's due (unpauses it when it was overdue).
  Future<ApiResult<BillModel>> payShop(String shopId, PaymentMethod method);
}

class BillingRepositoryImpl implements BillingRepository {
  BillingRepositoryImpl({required this._backend, required this._auth});

  final MockBackend _backend;
  final AuthRepository _auth;

  String get _phone => _auth.currentUser!.phone;

  @override
  Listenable get changes => _backend;

  @override
  DateTime now() => _backend.now();

  @override
  Future<ApiResult<List<BillModel>>> getBills() =>
      guard(() => _backend.fetchBills(_phone));

  @override
  BillModel? cachedOpenBill() => _backend.openBill(_phone);

  @override
  Future<ApiResult<BillModel>> payAll(PaymentMethod method) =>
      guard(() => _backend.payAll(_phone, method));

  @override
  Future<ApiResult<BillModel>> payShop(String shopId, PaymentMethod method) =>
      guard(() => _backend.payShop(shopId, method));
}
