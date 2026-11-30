import 'package:flutter/foundation.dart';

/// One alarm schedule for a shop: turn ON at [onMinute], OFF at [offMinute]
/// (minutes after midnight) on [days] (DateTime.weekday: 1 = Mon … 7 = Sun).
@immutable
class ScheduleModel {
  const ScheduleModel({
    required this.id,
    required this.shopId,
    required this.name,
    required this.onEnabled,
    required this.onMinute,
    required this.offEnabled,
    required this.offMinute,
    required this.days,
    required this.enabled,
    required this.createdAt,
  });

  final String id;
  final String shopId;
  final String name;
  final bool onEnabled;
  final int onMinute;
  final bool offEnabled;
  final int offMinute;
  final List<int> days;
  final bool enabled;
  final DateTime createdAt;

  /// Week order used in the UI (Bangladesh): Sat Sun Mon Tue Wed Thu Fri.
  static const List<int> weekOrder = <int>[6, 7, 1, 2, 3, 4, 5];

  bool get everyDay => days.toSet().length == 7;

  ScheduleModel copyWith({
    String? name,
    bool? onEnabled,
    int? onMinute,
    bool? offEnabled,
    int? offMinute,
    List<int>? days,
    bool? enabled,
  }) => ScheduleModel(
    id: id,
    shopId: shopId,
    name: name ?? this.name,
    onEnabled: onEnabled ?? this.onEnabled,
    onMinute: onMinute ?? this.onMinute,
    offEnabled: offEnabled ?? this.offEnabled,
    offMinute: offMinute ?? this.offMinute,
    days: days ?? this.days,
    enabled: enabled ?? this.enabled,
    createdAt: createdAt,
  );

  /// All switch events (true = ON) of this schedule between [from] and [to].
  Iterable<ScheduleEvent> eventsBetween(DateTime from, DateTime to) sync* {
    if (!enabled) return;
    var day = DateTime(from.year, from.month, from.day);
    final end = DateTime(to.year, to.month, to.day + 1);
    while (day.isBefore(end)) {
      if (days.contains(day.weekday)) {
        if (onEnabled) {
          final t = day.add(Duration(minutes: onMinute));
          if (!t.isBefore(from) && !t.isAfter(to)) {
            yield ScheduleEvent(t, true);
          }
        }
        if (offEnabled) {
          final t = day.add(Duration(minutes: offMinute));
          if (!t.isBefore(from) && !t.isAfter(to)) {
            yield ScheduleEvent(t, false);
          }
        }
      }
      day = DateTime(day.year, day.month, day.day + 1);
    }
  }
}

@immutable
class ScheduleEvent {
  const ScheduleEvent(this.at, this.on);

  final DateTime at;
  final bool on;
}

/// Pure helpers over a set of schedules.
abstract final class ScheduleMath {
  /// Latest switch event at or before [now] (looks back 8 days).
  static ScheduleEvent? lastEvent(List<ScheduleModel> list, DateTime now) {
    ScheduleEvent? best;
    for (final s in list) {
      for (final e in s.eventsBetween(
        now.subtract(const Duration(days: 8)),
        now,
      )) {
        if (best == null || e.at.isAfter(best.at)) best = e;
      }
    }
    return best;
  }

  /// Next switch event after [now] (looks ahead 8 days).
  static ScheduleEvent? nextEvent(List<ScheduleModel> list, DateTime now) {
    ScheduleEvent? best;
    final from = now.add(const Duration(seconds: 1));
    for (final s in list) {
      for (final e in s.eventsBetween(from, now.add(const Duration(days: 8)))) {
        if (best == null || e.at.isBefore(best.at)) best = e;
      }
    }
    return best;
  }

  /// ON/OFF segments across a day as fractions 0..1 (for the "Your day" bar).
  /// Uses an every-day view of the enabled schedules.
  static List<DaySegment> daySegments(List<ScheduleModel> list) {
    final events = <(int, bool)>[];
    for (final s in list.where((s) => s.enabled)) {
      if (s.onEnabled) events.add((s.onMinute, true));
      if (s.offEnabled) events.add((s.offMinute, false));
    }
    if (events.isEmpty) return const <DaySegment>[];
    events.sort((a, b) => a.$1.compareTo(b.$1));
    // State at midnight = state after the last event of the day.
    var state = events.last.$2;
    var start = 0;
    final out = <DaySegment>[];
    for (final (minute, on) in events) {
      if (minute > start) {
        out.add(DaySegment(start / 1440, minute / 1440, state));
      }
      state = on;
      start = minute;
    }
    if (start < 1440) out.add(DaySegment(start / 1440, 1, state));
    return out;
  }
}

@immutable
class DaySegment {
  const DaySegment(this.start, this.end, this.on);

  final double start;
  final double end;
  final bool on;
}
