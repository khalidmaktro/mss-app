import 'package:mss_app/core/base/base_view_model.dart';
import 'package:mss_app/core/data/models/schedule_model.dart';
import 'package:mss_app/core/data/repositories/schedule_repository.dart';
import 'package:mss_app/core/network/api_result.dart';

/// Create or edit one schedule.
class ScheduleEditorViewModel extends BaseViewModel {
  ScheduleEditorViewModel({
    required this.shopId,
    required this._repo,
    this.scheduleId,
    this.defaultName = 'Night guard',
  }) {
    ScheduleModel? existing;
    if (scheduleId != null) {
      for (final s in _repo.cachedSchedules(shopId)) {
        if (s.id == scheduleId) existing = s;
      }
    }
    _original = existing;
    onEnabled = existing?.onEnabled ?? true;
    onMinute = existing?.onMinute ?? 21 * 60;
    offEnabled = existing?.offEnabled ?? true;
    offMinute = existing?.offMinute ?? 9 * 60;
    days = <int>{...?existing?.days};
    if (existing == null) days.addAll(const <int>[1, 2, 3, 4, 5, 6, 7]);
  }

  final String shopId;
  final String? scheduleId;
  final String defaultName;
  final ScheduleRepository _repo;

  ScheduleModel? _original;
  late bool onEnabled;
  late int onMinute;
  late bool offEnabled;
  late int offMinute;
  late Set<int> days;

  bool get isEditing => _original != null;
  bool get everyDay => days.length == 7;

  /// Needs at least one action and one day.
  bool get canSave => (onEnabled || offEnabled) && days.isNotEmpty;

  /// Length of the daily OFF window in minutes (for the daytime warning).
  int get offWindowMinutes {
    if (!onEnabled || !offEnabled) return 0;
    return (onMinute - offMinute + 1440) % 1440;
  }

  void setOnEnabled(bool v) {
    onEnabled = v;
    refreshUi();
  }

  void setOffEnabled(bool v) {
    offEnabled = v;
    refreshUi();
  }

  void setOnMinute(int m) {
    onMinute = m;
    refreshUi();
  }

  void setOffMinute(int m) {
    offMinute = m;
    refreshUi();
  }

  void toggleDay(int weekday) {
    if (days.contains(weekday)) {
      days.remove(weekday);
    } else {
      days.add(weekday);
    }
    refreshUi();
  }

  /// The schedule as it would be saved (for previews).
  ScheduleModel get draft {
    final t = _repo.now();
    final base =
        _original ??
        ScheduleModel(
          id: 'sch_${t.microsecondsSinceEpoch}',
          shopId: shopId,
          name: defaultName,
          onEnabled: onEnabled,
          onMinute: onMinute,
          offEnabled: offEnabled,
          offMinute: offMinute,
          days: const <int>[],
          enabled: true,
          createdAt: t,
        );
    final ordered = ScheduleModel.weekOrder.where(days.contains).toList();
    return base.copyWith(
      onEnabled: onEnabled,
      onMinute: onMinute,
      offEnabled: offEnabled,
      offMinute: offMinute,
      days: ordered,
      enabled: true,
    );
  }

  /// Saves and returns the schedule, or null on failure.
  Future<ScheduleModel?> save() async {
    if (!canSave) return null;
    setLoading();
    final result = await _repo.save(draft);
    switch (result) {
      case Success(:final data):
        setSuccess();
        return data;
      case Failure(:final exception):
        setError(exception.toString(), error: exception);
        return null;
    }
  }

  Future<bool> delete() async {
    if (_original == null) return false;
    setLoading();
    final result = await _repo.delete(_original!.id);
    setSuccess();
    return result is Success<void>;
  }
}
