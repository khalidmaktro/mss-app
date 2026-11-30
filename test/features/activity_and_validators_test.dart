import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:mss_app/core/data/models/activity_model.dart';
import 'package:mss_app/core/data/repositories/activity_repository.dart';
import 'package:mss_app/core/localization/l10n/app_localizations.dart';
import 'package:mss_app/core/network/api_result.dart';
import 'package:mss_app/core/utils/validators.dart';
import 'package:mss_app/features/activity/view_model/activity_view_model.dart';

class _MockActivityRepo extends Mock implements ActivityRepository {}

void main() {
  final now = DateTime(2026, 10, 29, 9, 41);

  ActivityModel a(String id, ActivityType t, DateTime at) => ActivityModel(
    id: id,
    ownerPhone: 'p',
    type: t,
    createdAt: at,
    read: false,
  );

  group('ActivityViewModel', () {
    late _MockActivityRepo repo;
    late ActivityViewModel vm;

    setUp(() async {
      repo = _MockActivityRepo();
      when(() => repo.changes).thenReturn(ChangeNotifier());
      when(() => repo.now()).thenReturn(now);
      when(() => repo.getActivities()).thenAnswer(
        (_) async => Success<List<ActivityModel>>(<ActivityModel>[
          a('1', ActivityType.paymentDue, DateTime(2026, 10, 29, 9)),
          a('2', ActivityType.alarmTriggered, DateTime(2026, 10, 29, 2)),
          a('3', ActivityType.alertsOff, DateTime(2026, 10, 28, 9)),
          a('4', ActivityType.deviceOnline, DateTime(2026, 10, 24)),
        ]),
      );
      vm = ActivityViewModel(repo);
      await vm.load();
    });

    test('groups into Today / Yesterday / Earlier', () {
      final g = vm.grouped;
      expect(g.keys, <ActivityGroup>[
        ActivityGroup.today,
        ActivityGroup.yesterday,
        ActivityGroup.earlier,
      ]);
      expect(g[ActivityGroup.today], hasLength(2));
    });

    test('filters by category', () {
      vm.setFilter(ActivityFilter.billing);
      expect(vm.visible.map((e) => e.id), <String>['1']);
      vm.setFilter(ActivityFilter.alerts);
      expect(vm.visible.map((e) => e.id), <String>['2', '3']);
      vm.setFilter(ActivityFilter.devices);
      expect(vm.visible.map((e) => e.id), <String>['4']);
    });
  });

  group('Validators', () {
    final l10n = lookupAppLocalizations(const Locale('en'));

    test('phone', () {
      expect(Validators.phone('01712345678', l10n), isNull);
      expect(Validators.phone('+8801712345678', l10n), isNull);
      expect(Validators.phone('0171234567', l10n), l10n.errorPhoneInvalid);
      expect(Validators.phone('', l10n), l10n.errorRequired);
    });

    test('imei is exactly 15 digits', () {
      expect(Validators.imei('865432109876543', l10n), isNull);
      expect(Validators.imei('86543210987654', l10n), l10n.errorImeiInvalid);
    });

    test('email and password', () {
      expect(Validators.email('rain@example.com', l10n), isNull);
      expect(Validators.email('rain@', l10n), l10n.errorEmailInvalid);
      expect(Validators.password('12345', l10n), l10n.errorPasswordShort);
    });
  });
}
