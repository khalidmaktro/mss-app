import 'package:mss_app/core/base/live_view_model.dart';
import 'package:mss_app/core/data/models/schedule_model.dart';
import 'package:mss_app/core/data/models/shop_model.dart';
import 'package:mss_app/core/data/repositories/schedule_repository.dart';
import 'package:mss_app/core/network/api_exception.dart';
import 'package:mss_app/core/network/api_result.dart';

/// Alarm schedule overview for one shop (normal / paused / empty).
class ScheduleOverviewViewModel extends LiveViewModel {
  ScheduleOverviewViewModel({required this.shopId, required this._repo})
    : super(_repo.changes);

  final String shopId;
  final ScheduleRepository _repo;

  ShopModel? _shop;
  List<ScheduleModel> _schedules = const <ScheduleModel>[];

  ShopModel? get shop => _shop;
  List<ScheduleModel> get schedules => _schedules;
  DateTime get now => _repo.now();

  bool get isEmpty => _schedules.isEmpty;
  bool get useSchedule => _shop?.scheduleEnabled ?? false;
  bool get alarmOn => _shop?.alarmOn ?? false;

  List<ScheduleModel> get _active =>
      _schedules.where((s) => s.enabled).toList();

  /// Next automatic switch (only while "Use schedule" is on).
  ScheduleEvent? get nextEvent =>
      useSchedule ? ScheduleMath.nextEvent(_active, now) : null;

  List<DaySegment> get daySegments => ScheduleMath.daySegments(_schedules);

  @override
  Future<void> load({bool silent = false}) async {
    if (!silent && _schedules.isEmpty) setLoading();
    final result = await _repo.getSchedules(shopId);
    if (isDisposed) return;
    _shop = _repo.cachedShop(shopId);
    switch (result) {
      case Success(:final data):
        _schedules = data;
        if (_shop == null) {
          setError(
            'not found',
            error: const ApiException(type: ApiErrorType.notFound),
          );
        } else {
          setSuccess();
        }
      case Failure(:final exception):
        setError(exception.toString(), error: exception);
    }
  }

  Future<void> setUseSchedule(bool value) async {
    _shop = _shop?.copyWith(scheduleEnabled: value);
    refreshUi();
    await _repo.setUseSchedule(shopId, value);
  }

  Future<void> setActive(ScheduleModel s, bool value) async {
    _schedules = <ScheduleModel>[
      for (final x in _schedules) x.id == s.id ? x.copyWith(enabled: value) : x,
    ];
    refreshUi();
    await _repo.setActive(s.id, value);
  }
}
