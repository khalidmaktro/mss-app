import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:mss_app/core/data/mock/mock_backend.dart';
import 'package:mss_app/core/data/models/activity_model.dart';
import 'package:mss_app/core/data/models/bill_model.dart';
import 'package:mss_app/core/data/models/user_model.dart';
import 'package:mss_app/core/data/repositories/auth_repository.dart';
import 'package:mss_app/core/data/repositories/billing_repository.dart';
import 'package:mss_app/core/data/repositories/shop_repository.dart';
import 'package:mss_app/core/network/api_exception.dart';
import 'package:mss_app/core/network/api_result.dart';
import 'package:mss_app/features/home/view_model/home_view_model.dart';

import '../../test_helpers.dart';

void main() {
  final now = DateTime(2026, 10, 29, 9, 41);
  late MockBackend backend;
  late AuthRepositoryImpl auth;
  late ShopRepository shops;
  late BillingRepository billing;
  late Directory dir;

  setUp(() async {
    final (b, storage, d) = await openTestBackend(() => now);
    backend = b;
    dir = d;
    auth = AuthRepositoryImpl(backend: backend, storage: storage);
    shops = ShopRepositoryImpl(backend: backend, auth: auth);
    billing = BillingRepositoryImpl(backend: backend, auth: auth);
  });

  tearDown(() => closeTestBackend(dir));

  HomeViewModel home() =>
      HomeViewModel(auth: auth, shops: shops, billing: billing);

  group('auth', () {
    test('signs in with email as well as phone', () async {
      final r = await auth.signIn(
        phone: 'rain@example.com',
        password: MockBackend.demoPassword,
      );
      expect(r, isA<Success<Object?>>());
      expect(auth.currentUser!.phone, '01712345678');
    });

    test('demo account signs in and persists the session', () async {
      final r = await auth.signIn(
        phone: '01712345678',
        password: MockBackend.demoPassword,
      );
      expect(r, isA<Success<Object?>>());
      expect(auth.isSignedIn, isTrue);
      expect(auth.currentUser!.name, 'Rain Altmann');
    });

    test(
      'until the API is integrated, any phone and password sign in',
      () async {
        final known = await auth.signIn(
          phone: '01712345678',
          password: 'anything',
        );
        expect((known as Success<UserModel>).data.name, 'Rain Altmann');

        await auth.signOut();
        final fresh = await auth.signIn(phone: '01999888777', password: 'x');
        expect(fresh, isA<Success<UserModel>>());
        expect(auth.currentUser!.phone, '01999888777');
        expect(backend.shopsOf('01999888777'), isEmpty);

        await auth.signOut();
        final byEmail = await auth.signIn(phone: 'new@shop.com', password: 'x');
        expect((byEmail as Success<UserModel>).data.email, 'new@shop.com');
      },
    );

    test('strict mode: wrong password fails with invalidCredentials', () async {
      MockBackend.acceptAnyLogin = false;
      addTearDown(() => MockBackend.acceptAnyLogin = true);
      final r = await auth.signIn(phone: '01712345678', password: 'nope00');
      expect(
        (r as Failure<Object?>).exception.type,
        ApiErrorType.invalidCredentials,
      );
      expect(auth.isSignedIn, isFalse);
    });

    test('sign-up rejects an existing phone number', () async {
      final r = await auth.signUp(
        name: 'Someone',
        phone: '01712345678',
        email: 'a@b.co',
        password: 'secret1',
      );
      expect(
        (r as Failure<Object?>).exception.type,
        ApiErrorType.accountExists,
      );
    });

    test('new account starts with no shops and no bill', () async {
      await auth.signUp(
        name: 'New Owner',
        phone: '01911111111',
        email: 'n@o.co',
        password: 'secret1',
      );
      final vm = home();
      await vm.load();
      expect(vm.shops, isEmpty);
      expect(vm.dueBill, isNull);
      expect(vm.hasLocked, isFalse);
    });
  });

  group('home + billing', () {
    test(
      'both shops due in 7 days → payment banner; paying all clears it',
      () async {
        await auth.signIn(phone: '01712345678', password: '123456');
        final vm = home();
        await vm.load();
        expect(vm.hasLocked, isFalse);
        expect(vm.dueBill!.amount, 600);
        expect(vm.dueBill!.daysLeft(now), 7);
        expect(vm.deviceCount, 2);
        expect(vm.alertsOnCount, 1);

        final paid = await billing.payAll(PaymentMethod.nagad);
        expect(paid, isA<Success<BillModel>>());
        await vm.load();
        expect(vm.dueBill, isNull);
        expect(billing.cachedOpenBill(), isNull);
        final received = backend
            .activitiesOf('01712345678')
            .where((a) => a.type == ActivityType.paymentReceived);
        expect(received.first.method, PaymentMethod.nagad);
      },
    );

    test(
      'an overdue shop is paused on its own until that shop is paid',
      () async {
        await auth.signIn(phone: '01812345678', password: '123456');
        final vm = home();
        await vm.load();
        expect(vm.hasLocked, isTrue);
        expect(vm.lockedShops.map((s) => s.name), <String>[
          'Rain Mobile Point',
        ]);
        expect(vm.protectedCount, 1);
        expect(vm.onlineCount, 1);
        expect(vm.dueBill, isNull);

        final err = await vm.payShop(vm.lockedShops.single, PaymentMethod.cash);
        expect(err, isNull);
        await vm.load();
        expect(vm.hasLocked, isFalse);
        expect(vm.protectedCount, 2);
      },
    );

    test('toggling alerts persists and logs activity', () async {
      await auth.signIn(phone: '01712345678', password: '123456');
      final vm = home();
      await vm.load();
      final off = vm.shops.firstWhere((s) => !s.alertsOn);
      await vm.toggleAlerts(off, true);
      expect(shops.cachedShop(off.id)!.alertsOn, isTrue);
      expect(vm.alertsOnCount, 2);
      expect(
        backend.activitiesOf('01712345678').first.type,
        ActivityType.alertsOn,
      );
    });

    test('adding a device adds a shop and raises the open bill', () async {
      await auth.signIn(phone: '01712345678', password: '123456');
      final r = await shops.addDevice(
        name: 'Rain Tech',
        address: 'Uttara, Dhaka',
        imei: '356938035643809',
      );
      expect(r, isA<Success<Object?>>());
      expect(backend.shopsOf('01712345678'), hasLength(3));
      expect(backend.openBill('01712345678')!.amount, 900);

      final dup = await shops.addDevice(
        name: 'Copy',
        address: 'X, Y',
        imei: '356938035643809',
      );
      expect(
        (dup as Failure<Object?>).exception.type,
        ApiErrorType.deviceExists,
      );
    });
  });
}
