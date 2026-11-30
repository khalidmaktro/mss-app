import 'package:mss_app/core/base/live_view_model.dart';
import 'package:mss_app/core/data/models/activity_model.dart';
import 'package:mss_app/core/data/repositories/activity_repository.dart';
import 'package:mss_app/core/network/api_result.dart';

enum ActivityFilter { all, alerts, billing, devices }

enum ActivityGroup { today, yesterday, earlier }

class ActivityViewModel extends LiveViewModel {
  ActivityViewModel(this._repo) : super(_repo.changes);

  final ActivityRepository _repo;

  List<ActivityModel> _all = const <ActivityModel>[];
  ActivityFilter _filter = ActivityFilter.all;

  ActivityFilter get filter => _filter;
  DateTime get now => _repo.now();

  void setFilter(ActivityFilter f) {
    if (f == _filter) return;
    _filter = f;
    refreshUi();
  }

  List<ActivityModel> get visible => switch (_filter) {
    ActivityFilter.all => _all,
    ActivityFilter.alerts =>
      _all.where((a) => a.category == ActivityCategory.alerts).toList(),
    ActivityFilter.billing =>
      _all.where((a) => a.category == ActivityCategory.billing).toList(),
    ActivityFilter.devices =>
      _all.where((a) => a.category == ActivityCategory.devices).toList(),
  };

  /// Visible items grouped into Today / Yesterday / Earlier (in order).
  Map<ActivityGroup, List<ActivityModel>> get grouped {
    final n = now;
    final today = DateTime(n.year, n.month, n.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final map = <ActivityGroup, List<ActivityModel>>{};
    for (final a in visible) {
      final g = !a.createdAt.isBefore(today)
          ? ActivityGroup.today
          : (!a.createdAt.isBefore(yesterday)
                ? ActivityGroup.yesterday
                : ActivityGroup.earlier);
      (map[g] ??= <ActivityModel>[]).add(a);
    }
    return <ActivityGroup, List<ActivityModel>>{
      for (final g in ActivityGroup.values)
        if (map[g] != null) g: map[g]!,
    };
  }

  @override
  Future<void> load({bool silent = false}) async {
    if (!silent && _all.isEmpty) setLoading();
    final result = await _repo.getActivities();
    if (isDisposed) return;
    switch (result) {
      case Success(:final data):
        _all = data;
        setSuccess();
      case Failure(:final exception):
        if (_all.isEmpty) setError(exception.toString(), error: exception);
    }
  }

  Future<void> refresh() => load(silent: true);

  Future<void> markRead(ActivityModel a) async {
    if (!a.read) await _repo.markRead(a.id);
  }
}
