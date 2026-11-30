import 'package:mss_app/core/base/live_view_model.dart';
import 'package:mss_app/core/data/models/bill_model.dart';
import 'package:mss_app/core/data/models/shop_model.dart';
import 'package:mss_app/core/data/models/user_model.dart';
import 'package:mss_app/core/data/repositories/auth_repository.dart';
import 'package:mss_app/core/data/repositories/billing_repository.dart';
import 'package:mss_app/core/data/repositories/shop_repository.dart';
import 'package:mss_app/core/network/api_exception.dart';
import 'package:mss_app/core/network/api_result.dart';

class HomeViewModel extends LiveViewModel {
  HomeViewModel({
    required this._auth,
    required this._shops,
    required this._billing,
  }) : super(_shops.changes);

  final AuthRepository _auth;
  final ShopRepository _shops;
  final BillingRepository _billing;

  List<ShopModel> _shopList = const <ShopModel>[];
  String? payingShopId;

  UserModel? get user => _auth.currentUser;
  List<ShopModel> get shops => _shopList;
  DateTime get now => _billing.now();

  bool isLocked(ShopModel s) => s.isLockedAt(now);

  /// Shops paused because their own due is overdue.
  List<ShopModel> get lockedShops => _shopList.where(isLocked).toList();
  bool get hasLocked => _shopList.any(isLocked);

  /// Dues that are not yet overdue → "Payment due" banner.
  BillModel? get dueBill {
    final due = _shopList.where((s) => s.hasDue() && !isLocked(s)).toList();
    if (due.isEmpty) return null;
    final earliest = due
        .map((s) => s.dueDate!)
        .reduce((a, b) => a.isBefore(b) ? a : b);
    final total = due.fold<int>(0, (sum, s) => sum + s.dueAmount);
    return BillModel(
      id: 'due',
      ownerPhone: user?.phone ?? '',
      month: DateTime(now.year, now.month),
      devices: due.length,
      perDevice: total ~/ due.length,
      dueDate: earliest,
    );
  }

  int get deviceCount => _shopList.length;
  int get protectedCount => _shopList.where((s) => !isLocked(s)).length;
  int get onlineCount =>
      _shopList.where((s) => s.online && s.deviceActive && !isLocked(s)).length;
  int get alertsOnCount =>
      _shopList.where((s) => s.alertsOn && !isLocked(s)).length;
  bool get allOnline => deviceCount > 0 && onlineCount == deviceCount;

  @override
  Future<void> load({bool silent = false}) async {
    if (!silent && _shopList.isEmpty) setLoading();
    final result = await _shops.getShops();
    if (isDisposed) return;
    switch (result) {
      case Success(:final data):
        _shopList = data;
        setSuccess();
      case Failure(:final exception):
        if (_shopList.isEmpty) setError(exception.toString(), error: exception);
    }
  }

  Future<void> refresh() => load(silent: true);

  /// Optimistically flips a shop's alert toggle.
  Future<void> toggleAlerts(ShopModel shop, bool value) async {
    _replace(shop.copyWith(alertsOn: value));
    final result = await _shops.updateShop(shop.copyWith(alertsOn: value));
    if (result is Failure<ShopModel>) _replace(shop);
  }

  /// Pays one paused shop. Returns null on success, or the error.
  Future<ApiException?> payShop(ShopModel shop, PaymentMethod method) async {
    payingShopId = shop.id;
    refreshUi();
    final result = await _billing.payShop(shop.id, method);
    payingShopId = null;
    refreshUi();
    return switch (result) {
      Success() => null,
      Failure(:final exception) => exception,
    };
  }

  void _replace(ShopModel shop) {
    _shopList = <ShopModel>[
      for (final s in _shopList) s.id == shop.id ? shop : s,
    ];
    refreshUi();
  }
}
