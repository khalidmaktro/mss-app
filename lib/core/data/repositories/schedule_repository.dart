import 'package:flutter/foundation.dart';
import 'package:mss_app/core/data/mock/mock_backend.dart';
import 'package:mss_app/core/data/models/schedule_model.dart';
import 'package:mss_app/core/data/models/shop_model.dart';
import 'package:mss_app/core/data/repositories/repository_utils.dart';
import 'package:mss_app/core/network/api_result.dart';

/// Alarm schedules of a shop, and the shop's "Use schedule" switch.
abstract interface class ScheduleRepository {
  Listenable get changes;
  DateTime now();
  ShopModel? cachedShop(String shopId);
  List<ScheduleModel> cachedSchedules(String shopId);
  Future<ApiResult<List<ScheduleModel>>> getSchedules(String shopId);
  Future<ApiResult<ScheduleModel>> save(ScheduleModel schedule);
  Future<ApiResult<void>> delete(String scheduleId);
  Future<ApiResult<ScheduleModel>> setActive(String scheduleId, bool enabled);
  Future<ApiResult<ShopModel>> setUseSchedule(String shopId, bool enabled);
}

class ScheduleRepositoryImpl implements ScheduleRepository {
  ScheduleRepositoryImpl({required this._backend});

  final MockBackend _backend;

  @override
  Listenable get changes => _backend;

  @override
  DateTime now() => _backend.now();

  @override
  ShopModel? cachedShop(String shopId) => _backend.shop(shopId);

  @override
  List<ScheduleModel> cachedSchedules(String shopId) =>
      _backend.schedulesOf(shopId);

  @override
  Future<ApiResult<List<ScheduleModel>>> getSchedules(String shopId) =>
      guard(() => _backend.fetchSchedules(shopId));

  @override
  Future<ApiResult<ScheduleModel>> save(ScheduleModel schedule) =>
      guard(() => _backend.saveSchedule(schedule));

  @override
  Future<ApiResult<void>> delete(String scheduleId) =>
      guard(() => _backend.deleteSchedule(scheduleId));

  @override
  Future<ApiResult<ScheduleModel>> setActive(String scheduleId, bool enabled) =>
      guard(() => _backend.setScheduleActive(scheduleId, enabled));

  @override
  Future<ApiResult<ShopModel>> setUseSchedule(String shopId, bool enabled) =>
      guard(() => _backend.setUseSchedule(shopId, enabled));
}
