import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_ce/hive_ce.dart';
import 'package:mss_app/core/config/env.dart';
import 'package:mss_app/core/data/mock/mock_backend.dart';
import 'package:mss_app/core/data/repositories/activity_repository.dart';
import 'package:mss_app/core/data/repositories/auth_repository.dart';
import 'package:mss_app/core/data/repositories/billing_repository.dart';
import 'package:mss_app/core/data/repositories/schedule_repository.dart';
import 'package:mss_app/core/data/repositories/shop_repository.dart';
import 'package:mss_app/core/data/repositories/support_repository.dart';
import 'package:mss_app/core/localization/locale_provider.dart';
import 'package:mss_app/core/network/dio_client.dart';
import 'package:mss_app/core/routing/app_router.dart';
import 'package:mss_app/core/socket/socket_service.dart';
import 'package:mss_app/core/storage/hive_boxes.dart';
import 'package:mss_app/core/storage/local_storage.dart';
import 'package:mss_app/features/activity/view_model/activity_view_model.dart';
import 'package:mss_app/features/auth/view_model/create_account_view_model.dart';
import 'package:mss_app/features/auth/view_model/sign_in_view_model.dart';
import 'package:mss_app/features/billing/view_model/billing_view_model.dart';
import 'package:mss_app/features/home/view_model/home_view_model.dart';
import 'package:mss_app/features/onboarding/view_model/onboarding_view_model.dart';
import 'package:mss_app/features/profile/view_model/profile_view_model.dart';
import 'package:mss_app/features/shop/view_model/add_device_view_model.dart';
import 'package:mss_app/features/schedule/view_model/schedule_editor_view_model.dart';
import 'package:mss_app/features/schedule/view_model/schedule_overview_view_model.dart';
import 'package:mss_app/features/shop/view_model/shop_details_view_model.dart';
import 'package:mss_app/features/shop/view_model/shop_settings_view_model.dart';
import 'package:mss_app/features/support/view_model/help_view_model.dart';
import 'package:mss_app/features/support/view_model/new_ticket_view_model.dart';
import 'package:mss_app/features/support/view_model/ticket_details_view_model.dart';

final GetIt locator = GetIt.instance;

/// Registers all services, repositories and ViewModels.
/// Call after `dotenv.load()` and `HiveService.init()`.
///
/// [backend] lets tests inject a [MockBackend] with a fixed clock.
void setupLocator({MockBackend Function()? backend}) {
  // ── Core services ──
  locator
    ..registerLazySingleton<LocalStorage>(
      () => LocalStorage(
        settingsBox: Hive.box<dynamic>(HiveBoxes.settingsBox),
        cacheBox: Hive.box<dynamic>(HiveBoxes.cacheBox),
      ),
    )
    ..registerLazySingleton<LocaleProvider>(
      () => LocaleProvider(locator<LocalStorage>()),
    )
    ..registerLazySingleton<DioClient>(
      () => DioClient(baseUrl: Env.baseUrl, storage: locator<LocalStorage>()),
    )
    ..registerLazySingleton<SocketService>(
      () => SocketService(url: Env.socketUrl, storage: locator<LocalStorage>()),
      dispose: (service) => service.dispose(),
    )
    // Local stand-in for the backend. Swap for Dio-based remote data
    // sources inside the repositories when the API is ready.
    ..registerLazySingleton<MockBackend>(
      backend ?? MockBackend.fromHive,
      dispose: (backend) => backend.dispose(),
    );

  // ── Repositories ──
  locator
    ..registerLazySingleton<AuthRepository>(
      () => AuthRepositoryImpl(
        backend: locator<MockBackend>(),
        storage: locator<LocalStorage>(),
      ),
    )
    ..registerLazySingleton<ShopRepository>(
      () => ShopRepositoryImpl(
        backend: locator<MockBackend>(),
        auth: locator<AuthRepository>(),
      ),
    )
    ..registerLazySingleton<BillingRepository>(
      () => BillingRepositoryImpl(
        backend: locator<MockBackend>(),
        auth: locator<AuthRepository>(),
      ),
    )
    ..registerLazySingleton<ActivityRepository>(
      () => ActivityRepositoryImpl(
        backend: locator<MockBackend>(),
        auth: locator<AuthRepository>(),
      ),
    )
    ..registerLazySingleton<SupportRepository>(
      () => SupportRepositoryImpl(
        backend: locator<MockBackend>(),
        auth: locator<AuthRepository>(),
      ),
    )
    ..registerLazySingleton<ScheduleRepository>(
      () => ScheduleRepositoryImpl(backend: locator<MockBackend>()),
    )
    ..registerLazySingleton<GoRouter>(
      () => createRouter(locator<AuthRepository>()),
    );

  // ── ViewModels (factories: one per screen, disposed with it) ──
  locator
    ..registerFactory<OnboardingViewModel>(
      () => OnboardingViewModel(locator<AuthRepository>()),
    )
    ..registerFactory<SignInViewModel>(
      () => SignInViewModel(locator<AuthRepository>()),
    )
    ..registerFactory<CreateAccountViewModel>(
      () => CreateAccountViewModel(locator<AuthRepository>()),
    )
    ..registerFactory<HomeViewModel>(
      () => HomeViewModel(
        auth: locator<AuthRepository>(),
        shops: locator<ShopRepository>(),
        billing: locator<BillingRepository>(),
      ),
    )
    ..registerFactoryParam<ShopDetailsViewModel, String, void>(
      (shopId, _) => ShopDetailsViewModel(
        shopId: shopId,
        shops: locator<ShopRepository>(),
        billing: locator<BillingRepository>(),
        schedules: locator<ScheduleRepository>(),
      ),
    )
    ..registerFactoryParam<ShopSettingsViewModel, String, void>(
      (shopId, _) => ShopSettingsViewModel(
        shopId: shopId,
        shops: locator<ShopRepository>(),
        auth: locator<AuthRepository>(),
      ),
    )
    ..registerFactoryParam<ScheduleOverviewViewModel, String, void>(
      (shopId, _) => ScheduleOverviewViewModel(
        shopId: shopId,
        repo: locator<ScheduleRepository>(),
      ),
    )
    // param2: (scheduleId to edit or null, default name for a new one).
    ..registerFactoryParam<ScheduleEditorViewModel, String, (String?, String)>(
      (shopId, args) => ScheduleEditorViewModel(
        shopId: shopId,
        repo: locator<ScheduleRepository>(),
        scheduleId: args.$1,
        defaultName: args.$2,
      ),
    )
    ..registerFactory<AddDeviceViewModel>(
      () => AddDeviceViewModel(locator<ShopRepository>()),
    )
    ..registerFactory<ActivityViewModel>(
      () => ActivityViewModel(locator<ActivityRepository>()),
    )
    ..registerFactory<ProfileViewModel>(
      () => ProfileViewModel(
        auth: locator<AuthRepository>(),
        shops: locator<ShopRepository>(),
        billing: locator<BillingRepository>(),
      ),
    )
    ..registerFactory<BillingViewModel>(
      () => BillingViewModel(locator<BillingRepository>()),
    )
    ..registerFactory<HelpViewModel>(
      () => HelpViewModel(locator<SupportRepository>()),
    )
    ..registerFactory<NewTicketViewModel>(
      () => NewTicketViewModel(
        repo: locator<SupportRepository>(),
        auth: locator<AuthRepository>(),
      ),
    )
    ..registerFactoryParam<TicketDetailsViewModel, String, void>(
      (ticketId, _) => TicketDetailsViewModel(
        ticketId: ticketId,
        repo: locator<SupportRepository>(),
      ),
    );
}
