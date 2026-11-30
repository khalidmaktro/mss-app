import 'package:mss_app/core/base/live_view_model.dart';
import 'package:mss_app/core/data/models/bill_model.dart';
import 'package:mss_app/core/data/models/schedule_model.dart';
import 'package:mss_app/core/data/models/shop_model.dart';
import 'package:mss_app/core/data/repositories/billing_repository.dart';
import 'package:mss_app/core/data/repositories/schedule_repository.dart';
import 'package:mss_app/core/data/repositories/shop_repository.dart';
import 'package:mss_app/core/network/api_exception.dart';
import 'package:mss_app/core/network/api_result.dart';

class ShopDetailsViewModel extends LiveViewModel {
  ShopDetailsViewModel({
    required this.shopId,
    required this._shops,
    required this._billing,
    required this._schedules,
  }) : super(_shops.changes);

  final String shopId;
  final ShopRepository _shops;
  final BillingRepository _billing;
  final ScheduleRepository _schedules;

  ShopModel? _shop;
  BillModel? _openBill;
  List<ScheduleModel> _scheduleList = const <ScheduleModel>[];
  bool paying = false;

  ShopModel? get shop => _shop;
  DateTime get now => _billing.now();
  bool get isLocked => _shop?.isLockedAt(now) ?? false;

  /// Account-wide open dues (the "Payment due" banner).
  BillModel? get openBill => _openBill;

  /// First active schedule (shown on the "Alarm schedule" card).
  ScheduleModel? get primarySchedule {
    for (final s in _scheduleList) {
      if (s.enabled) return s;
    }
    return _scheduleList.isEmpty ? null : _scheduleList.first;
  }

  bool get scheduleOn =>
      (_shop?.scheduleEnabled ?? false) && _scheduleList.any((s) => s.enabled);

  @override
  Future<void> load({bool silent = false}) async {
    _openBill = _billing.cachedOpenBill();
    _shop = _shops.cachedShop(shopId);
    _scheduleList = _schedules.cachedSchedules(shopId);
    if (_shop == null) {
      setError(
        'not found',
        error: const ApiException(type: ApiErrorType.notFound),
      );
    } else {
      setSuccess();
    }
  }

  Future<void> setDeviceActive(bool value) =>
      _update(_shop!.copyWith(deviceActive: value));

  Future<void> setAlarm(bool value) => _update(_shop!.copyWith(alarmOn: value));

  /// Pays this shop's own due (unpauses it).
  Future<ApiException?> payThisShop(PaymentMethod method) async {
    paying = true;
    refreshUi();
    final result = await _billing.payShop(shopId, method);
    paying = false;
    refreshUi();
    return switch (result) {
      Success() => null,
      Failure(:final exception) => exception,
    };
  }

  Future<void> _update(ShopModel next) async {
    final previous = _shop!;
    _shop = next;
    refreshUi();
    final result = await _shops.updateShop(next);
    if (result is Failure<ShopModel>) {
      _shop = previous;
      refreshUi();
    }
  }
}
