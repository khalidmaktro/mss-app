import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mss_app/core/data/repositories/auth_repository.dart';
import 'package:mss_app/core/routing/routes.dart';
import 'package:mss_app/features/activity/view/activity_screen.dart';
import 'package:mss_app/features/auth/view/create_account_screen.dart';
import 'package:mss_app/features/auth/view/sign_in_screen.dart';
import 'package:mss_app/features/billing/view/billing_screen.dart';
import 'package:mss_app/features/home/view/home_screen.dart';
import 'package:mss_app/features/onboarding/view/onboarding_screen.dart';
import 'package:mss_app/features/profile/view/about_screen.dart';
import 'package:mss_app/features/profile/view/language_screen.dart';
import 'package:mss_app/features/profile/view/my_shops_screen.dart';
import 'package:mss_app/features/profile/view/profile_screen.dart';
import 'package:mss_app/features/schedule/view/schedule_editor_screen.dart';
import 'package:mss_app/features/schedule/view/schedule_how_screen.dart';
import 'package:mss_app/features/schedule/view/schedule_overview_screen.dart';
import 'package:mss_app/features/schedule/view/schedule_saved_screen.dart';
import 'package:mss_app/features/shell/view/main_shell.dart';
import 'package:mss_app/features/shop/view/add_device_screen.dart';
import 'package:mss_app/features/shop/view/scan_imei_screen.dart';
import 'package:mss_app/features/shop/view/shop_details_screen.dart';
import 'package:mss_app/features/shop/view/shop_settings_screen.dart';
import 'package:mss_app/features/support/view/help_screen.dart';
import 'package:mss_app/features/support/view/new_ticket_screen.dart';
import 'package:mss_app/features/support/view/ticket_details_screen.dart';

/// App navigation. Redirects follow the session:
/// onboarding (first run) → sign in → tabs.
GoRouter createRouter(AuthRepository auth) {
  return GoRouter(
    initialLocation: Routes.home,
    refreshListenable: auth,
    redirect: (context, state) {
      final loc = state.matchedLocation;
      final onOnboarding = loc == Routes.onboarding;
      final onAuth = loc == Routes.signIn || loc == Routes.createAccount;
      if (!auth.onboardingSeen) return onOnboarding ? null : Routes.onboarding;
      if (!auth.isSignedIn) return onAuth ? null : Routes.signIn;
      if (onOnboarding || onAuth) return Routes.home;
      return null;
    },
    routes: <RouteBase>[
      GoRoute(
        path: Routes.onboarding,
        builder: (_, _) => const OnboardingScreen(),
      ),
      GoRoute(path: Routes.signIn, builder: (_, _) => const SignInScreen()),
      GoRoute(
        path: Routes.createAccount,
        builder: (_, _) => const CreateAccountScreen(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (_, _, shell) => MainShell(navigationShell: shell),
        branches: <StatefulShellBranch>[
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(path: Routes.home, builder: (_, _) => const HomeScreen()),
            ],
          ),
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: Routes.activity,
                builder: (_, _) => const ActivityScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: Routes.profile,
                builder: (_, _) => const ProfileScreen(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '/shop/:id',
        builder: (_, state) =>
            ShopDetailsScreen(shopId: state.pathParameters['id']!),
        routes: <RouteBase>[
          GoRoute(
            path: 'settings',
            builder: (_, state) =>
                ShopSettingsScreen(shopId: state.pathParameters['id']!),
          ),
          GoRoute(
            path: 'schedule',
            builder: (_, state) =>
                ScheduleOverviewScreen(shopId: state.pathParameters['id']!),
            routes: <RouteBase>[
              GoRoute(
                path: 'how',
                builder: (_, state) =>
                    ScheduleHowScreen(shopId: state.pathParameters['id']!),
              ),
              GoRoute(
                path: 'new',
                builder: (_, state) =>
                    ScheduleEditorScreen(shopId: state.pathParameters['id']!),
              ),
              GoRoute(
                path: 'edit/:sid',
                builder: (_, state) => ScheduleEditorScreen(
                  shopId: state.pathParameters['id']!,
                  scheduleId: state.pathParameters['sid'],
                ),
              ),
              GoRoute(
                path: 'saved/:sid',
                builder: (_, state) => ScheduleSavedScreen(
                  shopId: state.pathParameters['id']!,
                  scheduleId: state.pathParameters['sid']!,
                ),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: Routes.addDevice,
        builder: (_, _) => const AddDeviceScreen(),
        routes: <RouteBase>[
          GoRoute(path: 'scan', builder: (_, _) => const ScanImeiScreen()),
        ],
      ),
      GoRoute(
        path: Routes.billing,
        builder: (_, state) =>
            BillingScreen(openPayment: state.uri.queryParameters['pay'] == '1'),
      ),
      GoRoute(path: Routes.myShops, builder: (_, _) => const MyShopsScreen()),
      GoRoute(path: Routes.language, builder: (_, _) => const LanguageScreen()),
      GoRoute(path: Routes.about, builder: (_, _) => const AboutScreen()),
      GoRoute(
        path: Routes.help,
        builder: (_, _) => const HelpScreen(),
        routes: <RouteBase>[
          GoRoute(path: 'new', builder: (_, _) => const NewTicketScreen()),
          GoRoute(
            path: 'ticket/:id',
            builder: (_, state) =>
                TicketDetailsScreen(ticketId: state.pathParameters['id']!),
          ),
        ],
      ),
    ],
    errorBuilder: (_, _) => const SizedBox.shrink(),
  );
}
