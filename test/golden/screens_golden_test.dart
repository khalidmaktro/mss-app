@Tags(<String>['golden'])
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mss_app/core/data/mock/mock_backend.dart';
import 'package:mss_app/core/data/models/bill_model.dart';
import 'package:mss_app/core/di/locator.dart';
import 'package:mss_app/core/localization/locale_provider.dart';
import 'package:mss_app/core/routing/routes.dart';

import 'golden_harness.dart';

/// Renders every Figma screen at 428×926 for side-by-side comparison with
/// the design. Regenerate with:
///   flutter test --update-goldens --tags golden
void main() {
  const due = '01712345678'; // payment due in 7 days
  const locked = '01812345678'; // overdue → locked

  setUpAll(loadAppFonts);
  tearDown(cleanupHive);

  Future<void> shot(
    WidgetTester tester,
    String name, {
    String? phone,
    String? location,
    bool onboardingSeen = true,
    Future<void> Function()? before,
    Future<void> Function(WidgetTester tester)? interact,
    DateTime? now,
  }) async {
    await tester.runAsync(
      () => bootApp(phone: phone, onboardingSeen: onboardingSeen, now: now),
    );
    if (before != null) await tester.runAsync(before);
    await pumpApp(tester, location: location);
    if (interact != null) {
      await interact(tester);
      await settle(tester);
    }
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('goldens/$name.png'),
    );
  }

  testWidgets(
    'onboarding_1',
    (t) => shot(t, 'onboarding_1', onboardingSeen: false),
  );
  testWidgets('sign_in', (t) => shot(t, 'sign_in'));
  testWidgets(
    'create_account',
    (t) => shot(t, 'create_account', location: Routes.createAccount),
  );

  testWidgets('home_payment', (t) => shot(t, 'home_payment', phone: due));
  testWidgets('home_locked', (t) => shot(t, 'home_locked', phone: locked));
  testWidgets(
    'home',
    (t) => shot(
      t,
      'home',
      phone: due,
      before: () async {
        await locator<MockBackend>().payAll(due, PaymentMethod.bkash);
      },
    ),
  );
  testWidgets(
    'shop_details',
    (t) =>
        shot(t, 'shop_details', phone: due, location: Routes.shop('shop_A1')),
  );
  testWidgets(
    'shop_details_locked',
    (t) => shot(
      t,
      'shop_details_locked',
      phone: locked,
      location: Routes.shop('shop_L1'),
    ),
  );
  testWidgets(
    'add_device',
    (t) => shot(t, 'add_device', phone: due, location: Routes.addDevice),
  );
  testWidgets(
    'activity',
    (t) => shot(t, 'activity', phone: due, location: Routes.activity),
  );
  testWidgets(
    'profile',
    (t) => shot(t, 'profile', phone: due, location: Routes.profile),
  );
  testWidgets(
    'my_shops',
    (t) => shot(t, 'my_shops', phone: due, location: Routes.myShops),
  );
  testWidgets(
    'language',
    (t) => shot(t, 'language', phone: due, location: Routes.language),
  );
  testWidgets(
    'help',
    (t) => shot(t, 'help', phone: due, location: Routes.help),
  );
  testWidgets(
    'new_ticket',
    (t) => shot(t, 'new_ticket', phone: due, location: Routes.newTicket),
  );
  testWidgets(
    'ticket_details',
    (t) => shot(
      t,
      'ticket_details',
      phone: due,
      location: Routes.ticket('TKT-1042'),
      // Opening a ticket marks it read (a Hive write); do it up-front so no
      // real I/O is pending inside the fake-async test zone.
      before: () => locator<MockBackend>().markTicketRead('TKT-1042'),
    ),
  );
  testWidgets(
    'billing',
    (t) => shot(t, 'billing', phone: due, location: Routes.billing),
  );
  testWidgets(
    'about',
    (t) => shot(t, 'about', phone: due, location: Routes.about),
  );

  // ── V2 screens ──
  testWidgets(
    'sign_in_bn',
    (t) => shot(
      t,
      'sign_in_bn',
      before: () => locator<LocaleProvider>().setLocale(const Locale('bn')),
    ),
  );
  testWidgets(
    'shop_details_locked_v2',
    (t) => shot(
      t,
      'shop_details_locked_v2',
      phone: locked,
      location: Routes.shop('shop_L2'),
    ),
  );
  testWidgets(
    'shop_settings',
    (t) => shot(
      t,
      'shop_settings',
      phone: due,
      location: Routes.shopSettings('shop_A1'),
    ),
  );
  testWidgets(
    'schedule_overview',
    (t) => shot(
      t,
      'schedule_overview',
      phone: due,
      now: DateTime(2026, 10, 29, 2, 40),
      location: Routes.schedule('shop_A1'),
    ),
  );
  testWidgets(
    'schedule_paused',
    (t) => shot(
      t,
      'schedule_paused',
      phone: due,
      now: DateTime(2026, 10, 29, 2, 40),
      before: () => locator<MockBackend>().setUseSchedule('shop_A1', false),
      location: Routes.schedule('shop_A1'),
    ),
  );
  testWidgets(
    'schedule_empty',
    (t) => shot(
      t,
      'schedule_empty',
      phone: due,
      location: Routes.schedule('shop_A2'),
    ),
  );
  testWidgets(
    'schedule_how',
    (t) => shot(
      t,
      'schedule_how',
      phone: due,
      location: Routes.scheduleHow('shop_A2'),
    ),
  );
  testWidgets(
    'schedule_new',
    (t) => shot(
      t,
      'schedule_new',
      phone: due,
      location: Routes.scheduleNew('shop_A2'),
    ),
  );
  testWidgets(
    'schedule_pick_time_on',
    (t) => shot(
      t,
      'schedule_pick_time_on',
      phone: due,
      location: Routes.scheduleNew('shop_A2'),
      interact: (t) => t.tap(find.text('Change').first),
    ),
  );
  testWidgets(
    'schedule_pick_time_off',
    (t) => shot(
      t,
      'schedule_pick_time_off',
      phone: due,
      location: Routes.scheduleNew('shop_A2'),
      interact: (t) => t.tap(find.text('Change').last),
    ),
  );
  testWidgets(
    'schedule_off_warning',
    (t) => shot(
      t,
      'schedule_off_warning',
      phone: due,
      location: Routes.scheduleNew('shop_A2'),
      interact: (t) => t.tap(find.text('Save schedule')),
    ),
  );
  testWidgets(
    'schedule_saved',
    (t) => shot(
      t,
      'schedule_saved',
      phone: due,
      now: DateTime(2026, 10, 29, 2, 40),
      location: Routes.scheduleSaved('shop_A1', 'sch_A1'),
    ),
  );
}
