import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mss_app/core/data/mock/mock_backend.dart';
import 'package:mss_app/core/data/models/schedule_model.dart';
import 'package:mss_app/core/data/repositories/auth_repository.dart';
import 'package:mss_app/core/data/repositories/schedule_repository.dart';
import 'package:mss_app/core/data/repositories/shop_repository.dart';
import 'package:mss_app/core/localization/l10n/app_localizations.dart';
import 'package:mss_app/features/schedule/view_model/schedule_editor_view_model.dart';
import 'package:mss_app/features/shop/view_model/shop_settings_view_model.dart';

import '../../test_helpers.dart';

ScheduleModel _night({List<int> days = const <int>[1, 2, 3, 4, 5, 6, 7]}) =>
    ScheduleModel(
      id: 's',
      shopId: 'x',
      name: 'Night guard',
      onEnabled: true,
      onMinute: 21 * 60,
      offEnabled: true,
      offMinute: 9 * 60,
      days: days,
      enabled: true,
      createdAt: DateTime(2026),
    );

void main() {
  group('ScheduleMath', () {
    test('at 2:40 AM the night schedule is ON and turns OFF at 9:00', () {
      final now = DateTime(2026, 10, 29, 2, 40);
      final last = ScheduleMath.lastEvent(<ScheduleModel>[_night()], now)!;
      final next = ScheduleMath.nextEvent(<ScheduleModel>[_night()], now)!;
      expect(last.on, isTrue);
      expect(last.at, DateTime(2026, 10, 28, 21));
      expect(next.on, isFalse);
      expect(next.at, DateTime(2026, 10, 29, 9));
      expect(next.at.difference(now), const Duration(hours: 6, minutes: 20));
    });

    test('day bar: ON 0–9h, OFF 9–21h, ON 21–24h', () {
      final segs = ScheduleMath.daySegments(<ScheduleModel>[_night()]);
      expect(segs.map((s) => s.on), <bool>[true, false, true]);
      expect(segs[0].end, closeTo(9 / 24, 1e-9));
      expect(segs[2].start, closeTo(21 / 24, 1e-9));
    });

    test('respects repeat days', () {
      // Only Fridays (weekday 5). 2026-10-29 is a Thursday.
      final s = _night(days: const <int>[5]);
      final next = ScheduleMath.nextEvent(<ScheduleModel>[
        s,
      ], DateTime(2026, 10, 29, 10))!;
      expect(next.at, DateTime(2026, 10, 30, 9));
    });
  });

  group('backend schedules', () {
    var now = DateTime(2026, 10, 29, 2, 40);
    late MockBackend backend;
    late ScheduleRepository repo;
    late AuthRepositoryImpl auth;
    late Directory dir;

    setUp(() async {
      now = DateTime(2026, 10, 29, 2, 40);
      final (b, storage, d) = await openTestBackend(() => now);
      backend = b;
      dir = d;
      repo = ScheduleRepositoryImpl(backend: backend);
      auth = AuthRepositoryImpl(backend: backend, storage: storage);
      await auth.signIn(phone: '01712345678', password: '123456');
    });

    tearDown(() => closeTestBackend(dir));

    test(
      'applies the schedule and honours a manual switch until next time',
      () async {
        // Seeded "Night guard" on shop_A1: at 2:40 AM the alarm is ON.
        await backend.applySchedules();
        expect(backend.shop('shop_A1')!.alarmOn, isTrue);

        // Manual OFF at 2:41 holds…
        now = DateTime(2026, 10, 29, 2, 41);
        final s = backend.shop('shop_A1')!;
        await backend.updateShop(s.copyWith(alarmOn: false));
        await backend.applySchedules();
        expect(backend.shop('shop_A1')!.alarmOn, isFalse);

        // …until the next scheduled switch (9:00 OFF, then 21:00 ON).
        now = DateTime(2026, 10, 29, 21, 1);
        await backend.applySchedules();
        expect(backend.shop('shop_A1')!.alarmOn, isTrue);
      },
    );

    test('editor saves a new schedule and turns "Use schedule" on', () async {
      final vm = ScheduleEditorViewModel(shopId: 'shop_A2', repo: repo)
        ..setOnMinute(22 * 60)
        ..setOffMinute(8 * 60)
        ..toggleDay(5); // drop Friday
      expect(vm.offWindowMinutes, 14 * 60);
      final saved = await vm.save();
      expect(saved, isNotNull);
      expect(saved!.days, isNot(contains(5)));
      expect(repo.cachedSchedules('shop_A2'), hasLength(1));
      expect(backend.shop('shop_A2')!.scheduleEnabled, isTrue);
      // 2:40 AM is inside 22:00→08:00, so the alarm is switched ON.
      expect(backend.shop('shop_A2')!.alarmOn, isTrue);
    });

    test('shop settings: max 3 numbers, no duplicates, saves', () async {
      final l10n = lookupAppLocalizations(const Locale('en'));
      final vm = ShopSettingsViewModel(
        shopId: 'shop_A1',
        shops: ShopRepositoryImpl(backend: backend, auth: auth),
        auth: auth,
      );
      expect(vm.totalNumbers, 2); // login + seeded SIM 2
      expect(vm.addNumber('01712345678', l10n), l10n.numberAlreadyAdded);
      expect(vm.addNumber('017', l10n), l10n.errorPhoneInvalid);
      expect(vm.addNumber('01555555555', l10n), isNull);
      expect(vm.canAddNumber, isFalse);
      final ok = await vm.save(
        name: 'Rain Electronics 2',
        address: 'Mirpur 11, Dhaka',
        l10n: l10n,
      );
      expect(ok, isTrue);
      final shop = backend.shop('shop_A1')!;
      expect(shop.name, 'Rain Electronics 2');
      expect(shop.callNumbers, <String>['01911223344', '01555555555']);
    });
  });
}
