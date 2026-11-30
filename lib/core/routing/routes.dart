/// Route paths used with go_router.
abstract final class Routes {
  static const String onboarding = '/onboarding';
  static const String signIn = '/sign-in';
  static const String createAccount = '/create-account';

  static const String home = '/home';
  static const String activity = '/activity';
  static const String profile = '/profile';

  static const String addDevice = '/add-device';
  static const String scanImei = '/add-device/scan';
  static const String billing = '/billing';
  static const String myShops = '/my-shops';
  static const String language = '/language';
  static const String about = '/about';
  static const String help = '/help';
  static const String newTicket = '/help/new';

  static String shop(String id) => '/shop/$id';
  static String shopSettings(String id) => '/shop/$id/settings';
  static String schedule(String shopId) => '/shop/$shopId/schedule';
  static String scheduleHow(String shopId) => '/shop/$shopId/schedule/how';
  static String scheduleNew(String shopId) => '/shop/$shopId/schedule/new';
  static String scheduleEdit(String shopId, String id) =>
      '/shop/$shopId/schedule/edit/$id';
  static String scheduleSaved(String shopId, String id) =>
      '/shop/$shopId/schedule/saved/$id';
  static String ticket(String id) => '/help/ticket/$id';

  /// Billing, opening the payment sheet straight away.
  static const String billingPay = '/billing?pay=1';
}
