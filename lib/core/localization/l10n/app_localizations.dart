import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_bn.dart';
import 'app_localizations_en.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('bn'),
    Locale('en'),
    Locale('zh'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Maktro'**
  String get appTitle;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading…'**
  String get loading;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navActivity.
  ///
  /// In en, this message translates to:
  /// **'Activity'**
  String get navActivity;

  /// No description provided for @navProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @onboarding1Title.
  ///
  /// In en, this message translates to:
  /// **'Add your device in seconds'**
  String get onboarding1Title;

  /// No description provided for @onboarding1Highlight.
  ///
  /// In en, this message translates to:
  /// **'in seconds'**
  String get onboarding1Highlight;

  /// No description provided for @onboarding1Body.
  ///
  /// In en, this message translates to:
  /// **'Enter the IMEI once and your shop is connected and protected right away.'**
  String get onboarding1Body;

  /// No description provided for @onboarding2Title.
  ///
  /// In en, this message translates to:
  /// **'Thief caught instantly'**
  String get onboarding2Title;

  /// No description provided for @onboarding2Highlight.
  ///
  /// In en, this message translates to:
  /// **'instantly'**
  String get onboarding2Highlight;

  /// No description provided for @onboarding2Body.
  ///
  /// In en, this message translates to:
  /// **'Your device sounds the alarm and alerts you the moment something is wrong.'**
  String get onboarding2Body;

  /// No description provided for @onboarding3Title.
  ///
  /// In en, this message translates to:
  /// **'Caught red-handed!'**
  String get onboarding3Title;

  /// No description provided for @onboarding3Highlight.
  ///
  /// In en, this message translates to:
  /// **'red-handed!'**
  String get onboarding3Highlight;

  /// No description provided for @onboarding3Body.
  ///
  /// In en, this message translates to:
  /// **'Thieves, meet Maktro. Sit back and relax while we keep your shop safe.'**
  String get onboarding3Body;

  /// No description provided for @welcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome'**
  String get welcome;

  /// No description provided for @welcomeTagline.
  ///
  /// In en, this message translates to:
  /// **'Protect your shop, anywhere'**
  String get welcomeTagline;

  /// No description provided for @signInTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signInTitle;

  /// No description provided for @signInHighlight.
  ///
  /// In en, this message translates to:
  /// **'in'**
  String get signInHighlight;

  /// No description provided for @signInSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to protect your shops anywhere'**
  String get signInSubtitle;

  /// No description provided for @phoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get phoneNumber;

  /// No description provided for @phoneHint.
  ///
  /// In en, this message translates to:
  /// **'01XXXXXXXXX'**
  String get phoneHint;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @passwordHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get passwordHint;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get forgotPassword;

  /// No description provided for @forgotPasswordBody.
  ///
  /// In en, this message translates to:
  /// **'Call our support team on 09612-345678 (every day, 9 AM – 9 PM) and we will reset your password after verifying your phone number.'**
  String get forgotPasswordBody;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signIn;

  /// No description provided for @newHere.
  ///
  /// In en, this message translates to:
  /// **'New here?'**
  String get newHere;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get createAccount;

  /// No description provided for @createAccountHighlight.
  ///
  /// In en, this message translates to:
  /// **'account'**
  String get createAccountHighlight;

  /// No description provided for @createAccountSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign up once. Your devices appear here automatically.'**
  String get createAccountSubtitle;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get fullName;

  /// No description provided for @fullNameHint.
  ///
  /// In en, this message translates to:
  /// **'Your full name'**
  String get fullNameHint;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @emailHint.
  ///
  /// In en, this message translates to:
  /// **'you@example.com'**
  String get emailHint;

  /// No description provided for @createPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Create a password'**
  String get createPasswordHint;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get confirmPassword;

  /// No description provided for @confirmPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Repeat your password'**
  String get confirmPasswordHint;

  /// No description provided for @showPassword.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get showPassword;

  /// No description provided for @hidePassword.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get hidePassword;

  /// No description provided for @termsPrefix.
  ///
  /// In en, this message translates to:
  /// **'By continuing you agree to our'**
  String get termsPrefix;

  /// No description provided for @userAgreement.
  ///
  /// In en, this message translates to:
  /// **'User Agreement'**
  String get userAgreement;

  /// No description provided for @and.
  ///
  /// In en, this message translates to:
  /// **'and'**
  String get and;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// No description provided for @termsSuffix.
  ///
  /// In en, this message translates to:
  /// **''**
  String get termsSuffix;

  /// No description provided for @userAgreementBody.
  ///
  /// In en, this message translates to:
  /// **'Maktro Shop Security provides alarm devices, monitoring and alerts for your shop. You agree to keep your account details safe, pay the monthly fee for each installed device on time, and use the app only for shops you own or manage. Service is paused when a bill is overdue and resumes as soon as it is paid.'**
  String get userAgreementBody;

  /// No description provided for @privacyPolicyBody.
  ///
  /// In en, this message translates to:
  /// **'We store your name, phone number, email and the details of your shops and devices to provide the service. Your data is only visible to you and the Maktro support team, is never sold, and you can ask support to delete your account at any time.'**
  String get privacyPolicyBody;

  /// No description provided for @errorRequired.
  ///
  /// In en, this message translates to:
  /// **'This field is required'**
  String get errorRequired;

  /// No description provided for @errorPhoneInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid 11-digit number starting with 01'**
  String get errorPhoneInvalid;

  /// No description provided for @errorEmailInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address'**
  String get errorEmailInvalid;

  /// No description provided for @errorPasswordShort.
  ///
  /// In en, this message translates to:
  /// **'Use at least 6 characters'**
  String get errorPasswordShort;

  /// No description provided for @errorPasswordMismatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords don\'t match'**
  String get errorPasswordMismatch;

  /// No description provided for @errorImeiInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid 15-digit IMEI'**
  String get errorImeiInvalid;

  /// No description provided for @errorFileTooLarge.
  ///
  /// In en, this message translates to:
  /// **'The file is larger than 5 MB'**
  String get errorFileTooLarge;

  /// No description provided for @errorFileType.
  ///
  /// In en, this message translates to:
  /// **'Only PNG, JPG or PDF files are allowed'**
  String get errorFileType;

  /// No description provided for @errorInvalidCredentials.
  ///
  /// In en, this message translates to:
  /// **'Wrong phone number or password.'**
  String get errorInvalidCredentials;

  /// No description provided for @errorAccountExists.
  ///
  /// In en, this message translates to:
  /// **'An account with this phone number already exists.'**
  String get errorAccountExists;

  /// No description provided for @errorDeviceExists.
  ///
  /// In en, this message translates to:
  /// **'This device is already registered.'**
  String get errorDeviceExists;

  /// No description provided for @greetingMorning.
  ///
  /// In en, this message translates to:
  /// **'Good Morning, {name}'**
  String greetingMorning(String name);

  /// No description provided for @greetingAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good Afternoon, {name}'**
  String greetingAfternoon(String name);

  /// No description provided for @greetingEvening.
  ///
  /// In en, this message translates to:
  /// **'Good Evening, {name}'**
  String greetingEvening(String name);

  /// No description provided for @shopsProtected.
  ///
  /// In en, this message translates to:
  /// **'Your shops are protected'**
  String get shopsProtected;

  /// No description provided for @shopsNeedAttention.
  ///
  /// In en, this message translates to:
  /// **'Some devices need attention'**
  String get shopsNeedAttention;

  /// No description provided for @accountLockedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your account is locked'**
  String get accountLockedSubtitle;

  /// No description provided for @addFirstDeviceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Add a device to protect your shop'**
  String get addFirstDeviceSubtitle;

  /// No description provided for @addDeviceTooltip.
  ///
  /// In en, this message translates to:
  /// **'Add device'**
  String get addDeviceTooltip;

  /// No description provided for @protectionStatus.
  ///
  /// In en, this message translates to:
  /// **'Protection status'**
  String get protectionStatus;

  /// No description provided for @allDevicesOnline.
  ///
  /// In en, this message translates to:
  /// **'All devices online'**
  String get allDevicesOnline;

  /// No description provided for @devicesOffline.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 device offline} other{{count} devices offline}}'**
  String devicesOffline(int count);

  /// No description provided for @noDevicesYet.
  ///
  /// In en, this message translates to:
  /// **'No devices yet'**
  String get noDevicesYet;

  /// No description provided for @protectionPaused.
  ///
  /// In en, this message translates to:
  /// **'Protection paused'**
  String get protectionPaused;

  /// No description provided for @statDevices.
  ///
  /// In en, this message translates to:
  /// **'Devices'**
  String get statDevices;

  /// No description provided for @statOnlineNow.
  ///
  /// In en, this message translates to:
  /// **'Online now'**
  String get statOnlineNow;

  /// No description provided for @statAlertsOn.
  ///
  /// In en, this message translates to:
  /// **'Alerts on'**
  String get statAlertsOn;

  /// No description provided for @myShops.
  ///
  /// In en, this message translates to:
  /// **'My Shops'**
  String get myShops;

  /// No description provided for @shopsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 shop} other{{count} shops}}'**
  String shopsCount(int count);

  /// No description provided for @alertsOn.
  ///
  /// In en, this message translates to:
  /// **'Alerts on'**
  String get alertsOn;

  /// No description provided for @alertsOff.
  ///
  /// In en, this message translates to:
  /// **'Alerts off'**
  String get alertsOff;

  /// No description provided for @deviceOnline.
  ///
  /// In en, this message translates to:
  /// **'Device online'**
  String get deviceOnline;

  /// No description provided for @deviceOffline.
  ///
  /// In en, this message translates to:
  /// **'Device offline'**
  String get deviceOffline;

  /// No description provided for @lastSeenAt.
  ///
  /// In en, this message translates to:
  /// **'Last seen {time}'**
  String lastSeenAt(String time);

  /// No description provided for @emptyShopsTitle.
  ///
  /// In en, this message translates to:
  /// **'No shops yet'**
  String get emptyShopsTitle;

  /// No description provided for @emptyShopsBody.
  ///
  /// In en, this message translates to:
  /// **'Tap + to add your first device and start protecting your shop.'**
  String get emptyShopsBody;

  /// No description provided for @paymentDue.
  ///
  /// In en, this message translates to:
  /// **'Payment due'**
  String get paymentDue;

  /// No description provided for @paymentDueMeta.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 device} other{{count} devices}} · Pay by {date}'**
  String paymentDueMeta(int count, String date);

  /// No description provided for @payNow.
  ///
  /// In en, this message translates to:
  /// **'Pay now'**
  String get payNow;

  /// No description provided for @accountLocked.
  ///
  /// In en, this message translates to:
  /// **'Account locked'**
  String get accountLocked;

  /// No description provided for @accountLockedBody.
  ///
  /// In en, this message translates to:
  /// **'{amount} was due on {date}. Pay to unlock your shops.'**
  String accountLockedBody(String amount, String date);

  /// No description provided for @payAmountNow.
  ///
  /// In en, this message translates to:
  /// **'Pay {amount} now'**
  String payAmountNow(String amount);

  /// No description provided for @device.
  ///
  /// In en, this message translates to:
  /// **'Device'**
  String get device;

  /// No description provided for @alarm.
  ///
  /// In en, this message translates to:
  /// **'Alarm'**
  String get alarm;

  /// No description provided for @active.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get active;

  /// No description provided for @inactive.
  ///
  /// In en, this message translates to:
  /// **'Inactive'**
  String get inactive;

  /// No description provided for @on.
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get on;

  /// No description provided for @off.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get off;

  /// No description provided for @status.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get status;

  /// No description provided for @online.
  ///
  /// In en, this message translates to:
  /// **'Online'**
  String get online;

  /// No description provided for @offline.
  ///
  /// In en, this message translates to:
  /// **'Offline'**
  String get offline;

  /// No description provided for @simNumber.
  ///
  /// In en, this message translates to:
  /// **'SIM number'**
  String get simNumber;

  /// No description provided for @lastSeen.
  ///
  /// In en, this message translates to:
  /// **'Last seen'**
  String get lastSeen;

  /// No description provided for @firstSeen.
  ///
  /// In en, this message translates to:
  /// **'First seen {date}'**
  String firstSeen(String date);

  /// No description provided for @editShop.
  ///
  /// In en, this message translates to:
  /// **'Edit shop'**
  String get editShop;

  /// No description provided for @shopUpdated.
  ///
  /// In en, this message translates to:
  /// **'Shop updated'**
  String get shopUpdated;

  /// No description provided for @shopNotFound.
  ///
  /// In en, this message translates to:
  /// **'This shop is no longer available.'**
  String get shopNotFound;

  /// No description provided for @addDevice.
  ///
  /// In en, this message translates to:
  /// **'Add Device'**
  String get addDevice;

  /// No description provided for @addDeviceInfo.
  ///
  /// In en, this message translates to:
  /// **'Enter the IMEI printed on your device box. We link it to your dealer automatically.'**
  String get addDeviceInfo;

  /// No description provided for @shopName.
  ///
  /// In en, this message translates to:
  /// **'Shop name'**
  String get shopName;

  /// No description provided for @shopNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Rain Electronics'**
  String get shopNameHint;

  /// No description provided for @shopAddress.
  ///
  /// In en, this message translates to:
  /// **'Shop address'**
  String get shopAddress;

  /// No description provided for @shopAddressHint.
  ///
  /// In en, this message translates to:
  /// **'Area, city'**
  String get shopAddressHint;

  /// No description provided for @deviceImei.
  ///
  /// In en, this message translates to:
  /// **'Device IMEI'**
  String get deviceImei;

  /// No description provided for @imeiHint.
  ///
  /// In en, this message translates to:
  /// **'15-digit IMEI number'**
  String get imeiHint;

  /// No description provided for @imeiHelper.
  ///
  /// In en, this message translates to:
  /// **'Dial *#06# on the device or check the box label.'**
  String get imeiHelper;

  /// No description provided for @deviceAdded.
  ///
  /// In en, this message translates to:
  /// **'{name} is now protected'**
  String deviceAdded(String name);

  /// No description provided for @scanImei.
  ///
  /// In en, this message translates to:
  /// **'Scan IMEI barcode'**
  String get scanImei;

  /// No description provided for @scanHint.
  ///
  /// In en, this message translates to:
  /// **'Point the camera at the IMEI barcode on the device box.'**
  String get scanHint;

  /// No description provided for @cameraUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Camera is not available. Please type the IMEI instead.'**
  String get cameraUnavailable;

  /// No description provided for @activitySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Alerts, billing and device updates'**
  String get activitySubtitle;

  /// No description provided for @filterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get filterAll;

  /// No description provided for @filterAlerts.
  ///
  /// In en, this message translates to:
  /// **'Alerts'**
  String get filterAlerts;

  /// No description provided for @filterBilling.
  ///
  /// In en, this message translates to:
  /// **'Billing'**
  String get filterBilling;

  /// No description provided for @filterDevices.
  ///
  /// In en, this message translates to:
  /// **'Devices'**
  String get filterDevices;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @yesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get yesterday;

  /// No description provided for @earlier.
  ///
  /// In en, this message translates to:
  /// **'Earlier'**
  String get earlier;

  /// No description provided for @noActivity.
  ///
  /// In en, this message translates to:
  /// **'Nothing here yet'**
  String get noActivity;

  /// No description provided for @actPaymentDueTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment due'**
  String get actPaymentDueTitle;

  /// No description provided for @actPaymentDueBody.
  ///
  /// In en, this message translates to:
  /// **'{amount} for {count, plural, =1{1 device} other{{count} devices}} is due on {date}. Pay to keep your shops protected.'**
  String actPaymentDueBody(String amount, int count, String date);

  /// No description provided for @actAlarmTitle.
  ///
  /// In en, this message translates to:
  /// **'Alarm triggered'**
  String get actAlarmTitle;

  /// No description provided for @actAlarmBody.
  ///
  /// In en, this message translates to:
  /// **'{shop} · Motion detected at the front door.'**
  String actAlarmBody(String shop);

  /// No description provided for @actAlertsOffTitle.
  ///
  /// In en, this message translates to:
  /// **'Alerts turned off'**
  String get actAlertsOffTitle;

  /// No description provided for @actAlertsOffBody.
  ///
  /// In en, this message translates to:
  /// **'{shop} · You turned alerts off.'**
  String actAlertsOffBody(String shop);

  /// No description provided for @actAlertsOnTitle.
  ///
  /// In en, this message translates to:
  /// **'Alerts turned on'**
  String get actAlertsOnTitle;

  /// No description provided for @actAlertsOnBody.
  ///
  /// In en, this message translates to:
  /// **'{shop} · You turned alerts on.'**
  String actAlertsOnBody(String shop);

  /// No description provided for @actPaymentReceivedTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment received'**
  String get actPaymentReceivedTitle;

  /// No description provided for @actPaymentReceivedBody.
  ///
  /// In en, this message translates to:
  /// **'{amount} paid via {method} for {month}.'**
  String actPaymentReceivedBody(String amount, String method, String month);

  /// No description provided for @actDeviceOnlineTitle.
  ///
  /// In en, this message translates to:
  /// **'Device back online'**
  String get actDeviceOnlineTitle;

  /// No description provided for @actDeviceOnlineBody.
  ///
  /// In en, this message translates to:
  /// **'{shop} is online again.'**
  String actDeviceOnlineBody(String shop);

  /// No description provided for @actDeviceAddedTitle.
  ///
  /// In en, this message translates to:
  /// **'Device added'**
  String get actDeviceAddedTitle;

  /// No description provided for @actDeviceAddedBody.
  ///
  /// In en, this message translates to:
  /// **'{shop} is now protected.'**
  String actDeviceAddedBody(String shop);

  /// No description provided for @statShops.
  ///
  /// In en, this message translates to:
  /// **'Shops'**
  String get statShops;

  /// No description provided for @memberSince.
  ///
  /// In en, this message translates to:
  /// **'Member since'**
  String get memberSince;

  /// No description provided for @sectionAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get sectionAccount;

  /// No description provided for @myShopsDevices.
  ///
  /// In en, this message translates to:
  /// **'My Shops & Devices'**
  String get myShopsDevices;

  /// No description provided for @billing.
  ///
  /// In en, this message translates to:
  /// **'Billing'**
  String get billing;

  /// No description provided for @amountDue.
  ///
  /// In en, this message translates to:
  /// **'{amount} due'**
  String amountDue(String amount);

  /// No description provided for @allPaid.
  ///
  /// In en, this message translates to:
  /// **'All paid'**
  String get allPaid;

  /// No description provided for @sectionPreferences.
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get sectionPreferences;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @sectionSupport.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get sectionSupport;

  /// No description provided for @helpSupport.
  ///
  /// In en, this message translates to:
  /// **'Help & Support'**
  String get helpSupport;

  /// No description provided for @aboutMaktro.
  ///
  /// In en, this message translates to:
  /// **'About Maktro'**
  String get aboutMaktro;

  /// No description provided for @logOut.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get logOut;

  /// No description provided for @logOutConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Log out?'**
  String get logOutConfirmTitle;

  /// No description provided for @logOutConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'You will need your phone number and password to sign in again.'**
  String get logOutConfirmBody;

  /// No description provided for @shopOwner.
  ///
  /// In en, this message translates to:
  /// **'Shop owner'**
  String get shopOwner;

  /// No description provided for @phone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get phone;

  /// No description provided for @customerSince.
  ///
  /// In en, this message translates to:
  /// **'Customer since'**
  String get customerSince;

  /// No description provided for @shopsAndDevices.
  ///
  /// In en, this message translates to:
  /// **'Shops & devices'**
  String get shopsAndDevices;

  /// No description provided for @devicesCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 device} other{{count} devices}}'**
  String devicesCount(int count);

  /// No description provided for @imei.
  ///
  /// In en, this message translates to:
  /// **'IMEI'**
  String get imei;

  /// No description provided for @installed.
  ///
  /// In en, this message translates to:
  /// **'Installed'**
  String get installed;

  /// No description provided for @chooseLanguage.
  ///
  /// In en, this message translates to:
  /// **'Choose the language of the app'**
  String get chooseLanguage;

  /// No description provided for @languageDefault.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get languageDefault;

  /// No description provided for @languageBengali.
  ///
  /// In en, this message translates to:
  /// **'Bengali'**
  String get languageBengali;

  /// No description provided for @languageChinese.
  ///
  /// In en, this message translates to:
  /// **'Chinese'**
  String get languageChinese;

  /// No description provided for @languageNote.
  ///
  /// In en, this message translates to:
  /// **'Language changes apply instantly across the app.'**
  String get languageNote;

  /// No description provided for @howCanWeHelp.
  ///
  /// In en, this message translates to:
  /// **'How can we help?'**
  String get howCanWeHelp;

  /// No description provided for @helpSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Send us a message and our team will reply here.'**
  String get helpSubtitle;

  /// No description provided for @newTicket.
  ///
  /// In en, this message translates to:
  /// **'New ticket'**
  String get newTicket;

  /// No description provided for @myTickets.
  ///
  /// In en, this message translates to:
  /// **'My tickets'**
  String get myTickets;

  /// No description provided for @ticketsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 ticket} other{{count} tickets}}'**
  String ticketsCount(int count);

  /// No description provided for @ticketResponse.
  ///
  /// In en, this message translates to:
  /// **'Response: {text}'**
  String ticketResponse(String text);

  /// No description provided for @waitingForResponse.
  ///
  /// In en, this message translates to:
  /// **'Waiting for a response'**
  String get waitingForResponse;

  /// No description provided for @statusAnswered.
  ///
  /// In en, this message translates to:
  /// **'Answered'**
  String get statusAnswered;

  /// No description provided for @statusOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get statusOpen;

  /// No description provided for @noTickets.
  ///
  /// In en, this message translates to:
  /// **'You have no tickets yet.'**
  String get noTickets;

  /// No description provided for @newTicketTitle.
  ///
  /// In en, this message translates to:
  /// **'New Ticket'**
  String get newTicketTitle;

  /// No description provided for @problemTitle.
  ///
  /// In en, this message translates to:
  /// **'Problem title'**
  String get problemTitle;

  /// No description provided for @problemTitleHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Alarm not responding'**
  String get problemTitleHint;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @descriptionHint.
  ///
  /// In en, this message translates to:
  /// **'Tell us what happened…'**
  String get descriptionHint;

  /// No description provided for @enterNumberHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your number...'**
  String get enterNumberHint;

  /// No description provided for @callbackHelper.
  ///
  /// In en, this message translates to:
  /// **'Our team will call you on this number.'**
  String get callbackHelper;

  /// No description provided for @attachment.
  ///
  /// In en, this message translates to:
  /// **'Attachment'**
  String get attachment;

  /// No description provided for @addPhotoOrFile.
  ///
  /// In en, this message translates to:
  /// **'Add photo or file'**
  String get addPhotoOrFile;

  /// No description provided for @attachmentHint.
  ///
  /// In en, this message translates to:
  /// **'PNG, JPG or PDF · up to 5 MB'**
  String get attachmentHint;

  /// No description provided for @removeAttachment.
  ///
  /// In en, this message translates to:
  /// **'Remove attachment'**
  String get removeAttachment;

  /// No description provided for @submitTicket.
  ///
  /// In en, this message translates to:
  /// **'Submit ticket'**
  String get submitTicket;

  /// No description provided for @replyNote.
  ///
  /// In en, this message translates to:
  /// **'We usually reply within a few hours.'**
  String get replyNote;

  /// No description provided for @ticketSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Ticket {id} submitted'**
  String ticketSubmitted(String id);

  /// No description provided for @yourProblem.
  ///
  /// In en, this message translates to:
  /// **'Your problem'**
  String get yourProblem;

  /// No description provided for @supportCompany.
  ///
  /// In en, this message translates to:
  /// **'Y Secure Ltd.'**
  String get supportCompany;

  /// No description provided for @respondedAt.
  ///
  /// In en, this message translates to:
  /// **'Responded · {date}'**
  String respondedAt(String date);

  /// No description provided for @awaitingReply.
  ///
  /// In en, this message translates to:
  /// **'Our team has your ticket and will reply here soon.'**
  String get awaitingReply;

  /// No description provided for @stillNeedHelp.
  ///
  /// In en, this message translates to:
  /// **'Still need help? You can send a new ticket.'**
  String get stillNeedHelp;

  /// No description provided for @dueInDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Due today} =1{Due tomorrow} other{Due in {count} days}}'**
  String dueInDays(int count);

  /// No description provided for @overdue.
  ///
  /// In en, this message translates to:
  /// **'Overdue'**
  String get overdue;

  /// No description provided for @billBreakdown.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 device} other{{count} devices}} × {fee} · Pay by {date}'**
  String billBreakdown(int count, String fee, String date);

  /// No description provided for @paymentHistory.
  ///
  /// In en, this message translates to:
  /// **'Payment history'**
  String get paymentHistory;

  /// No description provided for @monthsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 month} other{{count} months}}'**
  String monthsCount(int count);

  /// No description provided for @paidVia.
  ///
  /// In en, this message translates to:
  /// **'Paid via {method}'**
  String paidVia(String method);

  /// No description provided for @paid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get paid;

  /// No description provided for @methodBkash.
  ///
  /// In en, this message translates to:
  /// **'bKash'**
  String get methodBkash;

  /// No description provided for @methodNagad.
  ///
  /// In en, this message translates to:
  /// **'Nagad'**
  String get methodNagad;

  /// No description provided for @methodCash.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get methodCash;

  /// No description provided for @choosePaymentMethod.
  ///
  /// In en, this message translates to:
  /// **'Choose payment method'**
  String get choosePaymentMethod;

  /// No description provided for @payAmount.
  ///
  /// In en, this message translates to:
  /// **'Pay {amount}'**
  String payAmount(String amount);

  /// No description provided for @paymentSuccess.
  ///
  /// In en, this message translates to:
  /// **'Payment of {amount} received. Thank you!'**
  String paymentSuccess(String amount);

  /// No description provided for @allPaidTitle.
  ///
  /// In en, this message translates to:
  /// **'You\'re all paid up'**
  String get allPaidTitle;

  /// No description provided for @allPaidBody.
  ///
  /// In en, this message translates to:
  /// **'Your next bill will appear here.'**
  String get allPaidBody;

  /// No description provided for @noPayments.
  ///
  /// In en, this message translates to:
  /// **'No payments yet'**
  String get noPayments;

  /// No description provided for @appFullName.
  ///
  /// In en, this message translates to:
  /// **'Maktro Shop Security'**
  String get appFullName;

  /// No description provided for @version.
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String version(String version);

  /// No description provided for @aboutAppTitle.
  ///
  /// In en, this message translates to:
  /// **'About the app'**
  String get aboutAppTitle;

  /// No description provided for @aboutAppBody.
  ///
  /// In en, this message translates to:
  /// **'Control your shop alarms, see device status and pay your monthly bill, all from one place.'**
  String get aboutAppBody;

  /// No description provided for @privacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get privacy;

  /// No description provided for @privacyBody.
  ///
  /// In en, this message translates to:
  /// **'Your shop and device details are only visible to you and the Maktro support team.'**
  String get privacyBody;

  /// No description provided for @needHelp.
  ///
  /// In en, this message translates to:
  /// **'Need help?'**
  String get needHelp;

  /// No description provided for @needHelpBody.
  ///
  /// In en, this message translates to:
  /// **'Open Help & Support from your Profile. We reply every day, 9 AM to 9 PM.'**
  String get needHelpBody;

  /// No description provided for @errorConnectionTimeout.
  ///
  /// In en, this message translates to:
  /// **'The connection timed out. Please try again.'**
  String get errorConnectionTimeout;

  /// No description provided for @errorSendTimeout.
  ///
  /// In en, this message translates to:
  /// **'Sending the request took too long. Please try again.'**
  String get errorSendTimeout;

  /// No description provided for @errorReceiveTimeout.
  ///
  /// In en, this message translates to:
  /// **'The server took too long to respond. Please try again.'**
  String get errorReceiveTimeout;

  /// No description provided for @errorBadCertificate.
  ///
  /// In en, this message translates to:
  /// **'The server\'s security certificate is not trusted.'**
  String get errorBadCertificate;

  /// No description provided for @errorBadResponse.
  ///
  /// In en, this message translates to:
  /// **'Unexpected server response (code {statusCode}).'**
  String errorBadResponse(String statusCode);

  /// No description provided for @errorUnauthorized.
  ///
  /// In en, this message translates to:
  /// **'Your session has expired. Please sign in again.'**
  String get errorUnauthorized;

  /// No description provided for @errorForbidden.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have permission to do this.'**
  String get errorForbidden;

  /// No description provided for @errorNotFound.
  ///
  /// In en, this message translates to:
  /// **'The requested resource was not found.'**
  String get errorNotFound;

  /// No description provided for @errorServer.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong on the server. Please try later.'**
  String get errorServer;

  /// No description provided for @errorCancelled.
  ///
  /// In en, this message translates to:
  /// **'The request was cancelled.'**
  String get errorCancelled;

  /// No description provided for @errorNoConnection.
  ///
  /// In en, this message translates to:
  /// **'No internet connection. Check your network and try again.'**
  String get errorNoConnection;

  /// No description provided for @errorParsing.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t read the server\'s response.'**
  String get errorParsing;

  /// No description provided for @errorUnknown.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get errorUnknown;

  /// No description provided for @loginPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get loginPhone;

  /// No description provided for @loginEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get loginEmail;

  /// No description provided for @emailAddress.
  ///
  /// In en, this message translates to:
  /// **'Email address'**
  String get emailAddress;

  /// No description provided for @shopsHaveDues.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 shop has dues} other{{count} shops have dues}}'**
  String shopsHaveDues(int count);

  /// No description provided for @shopsProtectedCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No shop protected} =1{1 shop protected} other{{count} shops protected}}'**
  String shopsProtectedCount(int count);

  /// No description provided for @shopOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get shopOff;

  /// No description provided for @amountLeft.
  ///
  /// In en, this message translates to:
  /// **'{amount} due'**
  String amountLeft(String amount);

  /// No description provided for @payShort.
  ///
  /// In en, this message translates to:
  /// **'Pay'**
  String get payShort;

  /// No description provided for @shopOffTitle.
  ///
  /// In en, this message translates to:
  /// **'This shop is off now'**
  String get shopOffTitle;

  /// No description provided for @shopOffBody.
  ///
  /// In en, this message translates to:
  /// **'Pay {amount} and the shop turns back on right away.'**
  String shopOffBody(String amount);

  /// No description provided for @payAndTurnOn.
  ///
  /// In en, this message translates to:
  /// **'Pay {amount}, turn on'**
  String payAndTurnOn(String amount);

  /// No description provided for @shopTurnedOn.
  ///
  /// In en, this message translates to:
  /// **'{name} is on again'**
  String shopTurnedOn(String name);

  /// No description provided for @alarmSchedule.
  ///
  /// In en, this message translates to:
  /// **'Alarm schedule'**
  String get alarmSchedule;

  /// No description provided for @scheduleShort.
  ///
  /// In en, this message translates to:
  /// **'ON {on} · OFF {off}'**
  String scheduleShort(String on, String off);

  /// No description provided for @scheduleOnOnly.
  ///
  /// In en, this message translates to:
  /// **'ON {on}'**
  String scheduleOnOnly(String on);

  /// No description provided for @scheduleOffOnly.
  ///
  /// In en, this message translates to:
  /// **'OFF {off}'**
  String scheduleOffOnly(String off);

  /// No description provided for @scheduleNotSet.
  ///
  /// In en, this message translates to:
  /// **'Turn the alarm ON and OFF by itself'**
  String get scheduleNotSet;

  /// No description provided for @chipOn.
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get chipOn;

  /// No description provided for @chipOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get chipOff;

  /// No description provided for @chipAuto.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get chipAuto;

  /// No description provided for @chipNew.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get chipNew;

  /// No description provided for @shopSettings.
  ///
  /// In en, this message translates to:
  /// **'Shop settings'**
  String get shopSettings;

  /// No description provided for @shopInfo.
  ///
  /// In en, this message translates to:
  /// **'Shop info'**
  String get shopInfo;

  /// No description provided for @shopInfoSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Name and location of your shop'**
  String get shopInfoSubtitle;

  /// No description provided for @addressLabel.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get addressLabel;

  /// No description provided for @alarmCallNumbers.
  ///
  /// In en, this message translates to:
  /// **'Alarm call numbers'**
  String get alarmCallNumbers;

  /// No description provided for @alarmCallSubtitle.
  ///
  /// In en, this message translates to:
  /// **'We call all of these if someone enters'**
  String get alarmCallSubtitle;

  /// No description provided for @numbersCount.
  ///
  /// In en, this message translates to:
  /// **'{count} of {max}'**
  String numbersCount(int count, int max);

  /// No description provided for @loginNumber.
  ///
  /// In en, this message translates to:
  /// **'Login number'**
  String get loginNumber;

  /// No description provided for @simN.
  ///
  /// In en, this message translates to:
  /// **'SIM {n}'**
  String simN(int n);

  /// No description provided for @primary.
  ///
  /// In en, this message translates to:
  /// **'Primary'**
  String get primary;

  /// No description provided for @addAnotherNumber.
  ///
  /// In en, this message translates to:
  /// **'Add another number'**
  String get addAnotherNumber;

  /// No description provided for @addNumberTitle.
  ///
  /// In en, this message translates to:
  /// **'Add a call number'**
  String get addNumberTitle;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @removeNumber.
  ///
  /// In en, this message translates to:
  /// **'Remove number'**
  String get removeNumber;

  /// No description provided for @numberAlreadyAdded.
  ///
  /// In en, this message translates to:
  /// **'This number is already added'**
  String get numberAlreadyAdded;

  /// No description provided for @callNumbersNote.
  ///
  /// In en, this message translates to:
  /// **'If someone enters the shop, we call all these numbers. If one phone is off, we still call the others.'**
  String get callNumbersNote;

  /// No description provided for @saveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get saveChanges;

  /// No description provided for @settingsSaved.
  ///
  /// In en, this message translates to:
  /// **'Shop settings saved'**
  String get settingsSaved;

  /// No description provided for @rightNow.
  ///
  /// In en, this message translates to:
  /// **'Right now'**
  String get rightNow;

  /// No description provided for @alarmIsOn.
  ///
  /// In en, this message translates to:
  /// **'Alarm is ON'**
  String get alarmIsOn;

  /// No description provided for @alarmIsOff.
  ///
  /// In en, this message translates to:
  /// **'Alarm is OFF'**
  String get alarmIsOff;

  /// No description provided for @turnsOffIn.
  ///
  /// In en, this message translates to:
  /// **'Turns OFF at {time} · in {left}'**
  String turnsOffIn(String time, String left);

  /// No description provided for @turnsOnIn.
  ///
  /// In en, this message translates to:
  /// **'Turns ON at {time} · in {left}'**
  String turnsOnIn(String time, String left);

  /// No description provided for @durationHm.
  ///
  /// In en, this message translates to:
  /// **'{h} h {m} m'**
  String durationHm(int h, int m);

  /// No description provided for @durationM.
  ///
  /// In en, this message translates to:
  /// **'{m} m'**
  String durationM(int m);

  /// No description provided for @noUpcomingChange.
  ///
  /// In en, this message translates to:
  /// **'No change coming up'**
  String get noUpcomingChange;

  /// No description provided for @pausedByHand.
  ///
  /// In en, this message translates to:
  /// **'Paused · you control the alarm by hand'**
  String get pausedByHand;

  /// No description provided for @useSchedule.
  ///
  /// In en, this message translates to:
  /// **'Use schedule'**
  String get useSchedule;

  /// No description provided for @useScheduleOn.
  ///
  /// In en, this message translates to:
  /// **'Alarm turns ON/OFF by itself'**
  String get useScheduleOn;

  /// No description provided for @useSchedulePaused.
  ///
  /// In en, this message translates to:
  /// **'Paused · alarm works normally'**
  String get useSchedulePaused;

  /// No description provided for @pausedInfo.
  ///
  /// In en, this message translates to:
  /// **'While schedule is OFF, your alarm works as normal. Switch it ON/OFF by hand from the shop page.'**
  String get pausedInfo;

  /// No description provided for @yourDay.
  ///
  /// In en, this message translates to:
  /// **'Your day'**
  String get yourDay;

  /// No description provided for @alarmOnLabel.
  ///
  /// In en, this message translates to:
  /// **'Alarm ON'**
  String get alarmOnLabel;

  /// No description provided for @alarmOffLabel.
  ///
  /// In en, this message translates to:
  /// **'Alarm OFF'**
  String get alarmOffLabel;

  /// No description provided for @mySchedules.
  ///
  /// In en, this message translates to:
  /// **'My schedules'**
  String get mySchedules;

  /// No description provided for @schedulesCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 schedule} other{{count} schedules}}'**
  String schedulesCount(int count);

  /// No description provided for @everyDay.
  ///
  /// In en, this message translates to:
  /// **'Every day'**
  String get everyDay;

  /// No description provided for @addSchedule.
  ///
  /// In en, this message translates to:
  /// **'Add schedule'**
  String get addSchedule;

  /// No description provided for @nightGuard.
  ///
  /// In en, this message translates to:
  /// **'Night guard'**
  String get nightGuard;

  /// No description provided for @scheduleN.
  ///
  /// In en, this message translates to:
  /// **'Schedule {n}'**
  String scheduleN(int n);

  /// No description provided for @noScheduleTitle.
  ///
  /// In en, this message translates to:
  /// **'No schedule yet'**
  String get noScheduleTitle;

  /// No description provided for @noScheduleBody.
  ///
  /// In en, this message translates to:
  /// **'Set a time and your alarm will turn ON and OFF by itself. You do not need to remember.'**
  String get noScheduleBody;

  /// No description provided for @noScheduleHint.
  ///
  /// In en, this message translates to:
  /// **'Set a time and the alarm turns ON and OFF by itself.'**
  String get noScheduleHint;

  /// No description provided for @example.
  ///
  /// In en, this message translates to:
  /// **'Example'**
  String get example;

  /// No description provided for @createFirstSchedule.
  ///
  /// In en, this message translates to:
  /// **'Create my first schedule'**
  String get createFirstSchedule;

  /// No description provided for @howScheduleWorks.
  ///
  /// In en, this message translates to:
  /// **'How schedule works'**
  String get howScheduleWorks;

  /// No description provided for @alarmOnDesc.
  ///
  /// In en, this message translates to:
  /// **'Your shop is guarded. If someone enters, the alarm rings and you get an alert.'**
  String get alarmOnDesc;

  /// No description provided for @alarmOffDesc.
  ///
  /// In en, this message translates to:
  /// **'The alarm stays quiet. You will NOT get any alert.'**
  String get alarmOffDesc;

  /// No description provided for @goodForNight.
  ///
  /// In en, this message translates to:
  /// **'Good for: night, when your shop is closed'**
  String get goodForNight;

  /// No description provided for @goodForDay.
  ///
  /// In en, this message translates to:
  /// **'Good for: daytime, when you are in the shop'**
  String get goodForDay;

  /// No description provided for @shopClosesAt.
  ///
  /// In en, this message translates to:
  /// **'{time} · Shop closes'**
  String shopClosesAt(String time);

  /// No description provided for @shopOpensAt.
  ///
  /// In en, this message translates to:
  /// **'{time} · Shop opens'**
  String shopOpensAt(String time);

  /// No description provided for @turnsOnByItself.
  ///
  /// In en, this message translates to:
  /// **'Alarm turns ON by itself'**
  String get turnsOnByItself;

  /// No description provided for @turnsOffByItself.
  ///
  /// In en, this message translates to:
  /// **'Alarm turns OFF by itself'**
  String get turnsOffByItself;

  /// No description provided for @manualTip.
  ///
  /// In en, this message translates to:
  /// **'You can still switch the alarm by hand at any time.'**
  String get manualTip;

  /// No description provided for @setUpSchedule.
  ///
  /// In en, this message translates to:
  /// **'Set up my schedule'**
  String get setUpSchedule;

  /// No description provided for @newSchedule.
  ///
  /// In en, this message translates to:
  /// **'New schedule'**
  String get newSchedule;

  /// No description provided for @editSchedule.
  ///
  /// In en, this message translates to:
  /// **'Edit schedule'**
  String get editSchedule;

  /// No description provided for @turnOnAt.
  ///
  /// In en, this message translates to:
  /// **'Turn the alarm ON at'**
  String get turnOnAt;

  /// No description provided for @turnOffAt.
  ///
  /// In en, this message translates to:
  /// **'Turn the alarm OFF at'**
  String get turnOffAt;

  /// No description provided for @change.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get change;

  /// No description provided for @repeatOn.
  ///
  /// In en, this message translates to:
  /// **'Repeat on'**
  String get repeatOn;

  /// No description provided for @dayInitials.
  ///
  /// In en, this message translates to:
  /// **'S S M T W T F'**
  String get dayInitials;

  /// No description provided for @summaryBoth.
  ///
  /// In en, this message translates to:
  /// **'{days}: alarm ON at {on}, OFF at {off}.'**
  String summaryBoth(String days, String on, String off);

  /// No description provided for @summaryOnOnly.
  ///
  /// In en, this message translates to:
  /// **'{days}: alarm ON at {on}.'**
  String summaryOnOnly(String days, String on);

  /// No description provided for @summaryOffOnly.
  ///
  /// In en, this message translates to:
  /// **'{days}: alarm OFF at {off}.'**
  String summaryOffOnly(String days, String off);

  /// No description provided for @chooseDayAndTime.
  ///
  /// In en, this message translates to:
  /// **'Choose at least one day and one time'**
  String get chooseDayAndTime;

  /// No description provided for @saveSchedule.
  ///
  /// In en, this message translates to:
  /// **'Save schedule'**
  String get saveSchedule;

  /// No description provided for @deleteSchedule.
  ///
  /// In en, this message translates to:
  /// **'Delete schedule'**
  String get deleteSchedule;

  /// No description provided for @deleteScheduleBody.
  ///
  /// In en, this message translates to:
  /// **'The alarm will no longer switch by itself at these times.'**
  String get deleteScheduleBody;

  /// No description provided for @alarmTurnsOnAt.
  ///
  /// In en, this message translates to:
  /// **'Alarm turns ON at'**
  String get alarmTurnsOnAt;

  /// No description provided for @alarmTurnsOffAt.
  ///
  /// In en, this message translates to:
  /// **'Alarm turns OFF at'**
  String get alarmTurnsOffAt;

  /// No description provided for @nightShopClosed.
  ///
  /// In en, this message translates to:
  /// **'Night · Shop is closed'**
  String get nightShopClosed;

  /// No description provided for @dayShopOpen.
  ///
  /// In en, this message translates to:
  /// **'Day · Shop is open'**
  String get dayShopOpen;

  /// No description provided for @setTime.
  ///
  /// In en, this message translates to:
  /// **'Set time'**
  String get setTime;

  /// No description provided for @offDaytimeTitle.
  ///
  /// In en, this message translates to:
  /// **'Alarm will be OFF in the daytime'**
  String get offDaytimeTitle;

  /// No description provided for @offWindowBody.
  ///
  /// In en, this message translates to:
  /// **'From {from} to {to} your alarm stays OFF. You will NOT get any alert in this time.'**
  String offWindowBody(String from, String to);

  /// No description provided for @goBack.
  ///
  /// In en, this message translates to:
  /// **'Go back'**
  String get goBack;

  /// No description provided for @yesSave.
  ///
  /// In en, this message translates to:
  /// **'Yes, save'**
  String get yesSave;

  /// No description provided for @scheduleSaved.
  ///
  /// In en, this message translates to:
  /// **'Schedule saved'**
  String get scheduleSaved;

  /// No description provided for @worksEveryDay.
  ///
  /// In en, this message translates to:
  /// **'Your alarm will work by itself every day.'**
  String get worksEveryDay;

  /// No description provided for @worksOnDays.
  ///
  /// In en, this message translates to:
  /// **'Your alarm will work by itself on the days you chose.'**
  String get worksOnDays;

  /// No description provided for @everyNightGuarded.
  ///
  /// In en, this message translates to:
  /// **'Every night, your shop is guarded'**
  String get everyNightGuarded;

  /// No description provided for @everyMorningQuiet.
  ///
  /// In en, this message translates to:
  /// **'Every morning, alarm stays quiet'**
  String get everyMorningQuiet;

  /// No description provided for @nextSwitch.
  ///
  /// In en, this message translates to:
  /// **'Next: Alarm turns {state} {day} at {time}'**
  String nextSwitch(String state, String day, String time);

  /// No description provided for @stateOn.
  ///
  /// In en, this message translates to:
  /// **'ON'**
  String get stateOn;

  /// No description provided for @stateOff.
  ///
  /// In en, this message translates to:
  /// **'OFF'**
  String get stateOff;

  /// No description provided for @todayLower.
  ///
  /// In en, this message translates to:
  /// **'today'**
  String get todayLower;

  /// No description provided for @tomorrowLower.
  ///
  /// In en, this message translates to:
  /// **'tomorrow'**
  String get tomorrowLower;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @changeLanguageLabel.
  ///
  /// In en, this message translates to:
  /// **'Change language'**
  String get changeLanguageLabel;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['bn', 'en', 'zh'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'bn':
      return AppLocalizationsBn();
    case 'en':
      return AppLocalizationsEn();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
