import 'package:mss_app/core/base/live_view_model.dart';
import 'package:mss_app/core/data/models/bill_model.dart';
import 'package:mss_app/core/data/models/shop_model.dart';
import 'package:mss_app/core/data/models/user_model.dart';
import 'package:mss_app/core/data/repositories/auth_repository.dart';
import 'package:mss_app/core/data/repositories/billing_repository.dart';
import 'package:mss_app/core/data/repositories/shop_repository.dart';
import 'package:mss_app/core/network/api_result.dart';

/// Backs both Profile and My Shops & Devices.
class ProfileViewModel extends LiveViewModel {
  ProfileViewModel({
    required this._auth,
    required this._shops,
    required this._billing,
  }) : super(_shops.changes);

  final AuthRepository _auth;
  final ShopRepository _shops;
  final BillingRepository _billing;

  List<ShopModel> _shopList = const <ShopModel>[];
  BillModel? _openBill;

  UserModel? get user => _auth.currentUser;
  List<ShopModel> get shops => _shopList;
  BillModel? get openBill => _openBill;

  @override
  Future<void> load({bool silent = false}) async {
    if (!silent && _shopList.isEmpty) setLoading();
    final result = await _shops.getShops();
    if (isDisposed) return;
    _openBill = _billing.cachedOpenBill();
    switch (result) {
      case Success(:final data):
        _shopList = data;
        setSuccess();
      case Failure(:final exception):
        if (_shopList.isEmpty) setError(exception.toString(), error: exception);
    }
  }

  Future<void> signOut() => _auth.signOut();
}
