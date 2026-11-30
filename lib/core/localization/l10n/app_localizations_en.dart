// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Maktro';

  @override
  String get retry => 'Retry';

  @override
  String get loading => 'Loading…';

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get close => 'Close';

  @override
  String get navHome => 'Home';

  @override
  String get navActivity => 'Activity';

  @override
  String get navProfile => 'Profile';

  @override
  String get skip => 'Skip';

  @override
  String get next => 'Next';

  @override
  String get onboarding1Title => 'Add your device in seconds';

  @override
  String get onboarding1Highlight => 'in seconds';

  @override
  String get onboarding1Body =>
      'Enter the IMEI once and your shop is connected and protected right away.';

  @override
  String get onboarding2Title => 'Thief caught instantly';

  @override
  String get onboarding2Highlight => 'instantly';

  @override
  String get onboarding2Body =>
      'Your device sounds the alarm and alerts you the moment something is wrong.';

  @override
  String get onboarding3Title => 'Caught red-handed!';

  @override
  String get onboarding3Highlight => 'red-handed!';

  @override
  String get onboarding3Body =>
      'Thieves, meet Maktro. Sit back and relax while we keep your shop safe.';

  @override
  String get welcome => 'Welcome';

  @override
  String get welcomeTagline => 'Protect your shop, anywhere';

  @override
  String get signInTitle => 'Sign in';

  @override
  String get signInHighlight => 'in';

  @override
  String get signInSubtitle => 'Sign in to protect your shops anywhere';

  @override
  String get phoneNumber => 'Phone number';

  @override
  String get phoneHint => '01XXXXXXXXX';

  @override
  String get password => 'Password';

  @override
  String get passwordHint => 'Enter your password';

  @override
  String get forgotPassword => 'Forgot password?';

  @override
  String get forgotPasswordBody =>
      'Call our support team on 09612-345678 (every day, 9 AM – 9 PM) and we will reset your password after verifying your phone number.';

  @override
  String get signIn => 'Sign in';

  @override
  String get newHere => 'New here?';

  @override
  String get createAccount => 'Create account';

  @override
  String get createAccountHighlight => 'account';

  @override
  String get createAccountSubtitle =>
      'Sign up once. Your devices appear here automatically.';

  @override
  String get fullName => 'Full name';

  @override
  String get fullNameHint => 'Your full name';

  @override
  String get email => 'Email';

  @override
  String get emailHint => 'you@example.com';

  @override
  String get createPasswordHint => 'Create a password';

  @override
  String get confirmPassword => 'Confirm password';

  @override
  String get confirmPasswordHint => 'Repeat your password';

  @override
  String get showPassword => 'Show password';

  @override
  String get hidePassword => 'Hide password';

  @override
  String get termsPrefix => 'By continuing you agree to our';

  @override
  String get userAgreement => 'User Agreement';

  @override
  String get and => 'and';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String get termsSuffix => '';

  @override
  String get userAgreementBody =>
      'Maktro Shop Security provides alarm devices, monitoring and alerts for your shop. You agree to keep your account details safe, pay the monthly fee for each installed device on time, and use the app only for shops you own or manage. Service is paused when a bill is overdue and resumes as soon as it is paid.';

  @override
  String get privacyPolicyBody =>
      'We store your name, phone number, email and the details of your shops and devices to provide the service. Your data is only visible to you and the Maktro support team, is never sold, and you can ask support to delete your account at any time.';

  @override
  String get errorRequired => 'This field is required';

  @override
  String get errorPhoneInvalid =>
      'Enter a valid 11-digit number starting with 01';

  @override
  String get errorEmailInvalid => 'Enter a valid email address';

  @override
  String get errorPasswordShort => 'Use at least 6 characters';

  @override
  String get errorPasswordMismatch => 'Passwords don\'t match';

  @override
  String get errorImeiInvalid => 'Enter a valid 15-digit IMEI';

  @override
  String get errorFileTooLarge => 'The file is larger than 5 MB';

  @override
  String get errorFileType => 'Only PNG, JPG or PDF files are allowed';

  @override
  String get errorInvalidCredentials => 'Wrong phone number or password.';

  @override
  String get errorAccountExists =>
      'An account with this phone number already exists.';

  @override
  String get errorDeviceExists => 'This device is already registered.';

  @override
  String greetingMorning(String name) {
    return 'Good Morning, $name';
  }

  @override
  String greetingAfternoon(String name) {
    return 'Good Afternoon, $name';
  }

  @override
  String greetingEvening(String name) {
    return 'Good Evening, $name';
  }

  @override
  String get shopsProtected => 'Your shops are protected';

  @override
  String get shopsNeedAttention => 'Some devices need attention';

  @override
  String get accountLockedSubtitle => 'Your account is locked';

  @override
  String get addFirstDeviceSubtitle => 'Add a device to protect your shop';

  @override
  String get addDeviceTooltip => 'Add device';

  @override
  String get protectionStatus => 'Protection status';

  @override
  String get allDevicesOnline => 'All devices online';

  @override
  String devicesOffline(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count devices offline',
      one: '1 device offline',
    );
    return '$_temp0';
  }

  @override
  String get noDevicesYet => 'No devices yet';

  @override
  String get protectionPaused => 'Protection paused';

  @override
  String get statDevices => 'Devices';

  @override
  String get statOnlineNow => 'Online now';

  @override
  String get statAlertsOn => 'Alerts on';

  @override
  String get myShops => 'My Shops';

  @override
  String shopsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count shops',
      one: '1 shop',
    );
    return '$_temp0';
  }

  @override
  String get alertsOn => 'Alerts on';

  @override
  String get alertsOff => 'Alerts off';

  @override
  String get deviceOnline => 'Device online';

  @override
  String get deviceOffline => 'Device offline';

  @override
  String lastSeenAt(String time) {
    return 'Last seen $time';
  }

  @override
  String get emptyShopsTitle => 'No shops yet';

  @override
  String get emptyShopsBody =>
      'Tap + to add your first device and start protecting your shop.';

  @override
  String get paymentDue => 'Payment due';

  @override
  String paymentDueMeta(int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count devices',
      one: '1 device',
    );
    return '$_temp0 · Pay by $date';
  }

  @override
  String get payNow => 'Pay now';

  @override
  String get accountLocked => 'Account locked';

  @override
  String accountLockedBody(String amount, String date) {
    return '$amount was due on $date. Pay to unlock your shops.';
  }

  @override
  String payAmountNow(String amount) {
    return 'Pay $amount now';
  }

  @override
  String get device => 'Device';

  @override
  String get alarm => 'Alarm';

  @override
  String get active => 'Active';

  @override
  String get inactive => 'Inactive';

  @override
  String get on => 'On';

  @override
  String get off => 'Off';

  @override
  String get status => 'Status';

  @override
  String get online => 'Online';

  @override
  String get offline => 'Offline';

  @override
  String get simNumber => 'SIM number';

  @override
  String get lastSeen => 'Last seen';

  @override
  String firstSeen(String date) {
    return 'First seen $date';
  }

  @override
  String get editShop => 'Edit shop';

  @override
  String get shopUpdated => 'Shop updated';

  @override
  String get shopNotFound => 'This shop is no longer available.';

  @override
  String get addDevice => 'Add Device';

  @override
  String get addDeviceInfo =>
      'Enter the IMEI printed on your device box. We link it to your dealer automatically.';

  @override
  String get shopName => 'Shop name';

  @override
  String get shopNameHint => 'e.g. Rain Electronics';

  @override
  String get shopAddress => 'Shop address';

  @override
  String get shopAddressHint => 'Area, city';

  @override
  String get deviceImei => 'Device IMEI';

  @override
  String get imeiHint => '15-digit IMEI number';

  @override
  String get imeiHelper => 'Dial *#06# on the device or check the box label.';

  @override
  String deviceAdded(String name) {
    return '$name is now protected';
  }

  @override
  String get scanImei => 'Scan IMEI barcode';

  @override
  String get scanHint =>
      'Point the camera at the IMEI barcode on the device box.';

  @override
  String get cameraUnavailable =>
      'Camera is not available. Please type the IMEI instead.';

  @override
  String get activitySubtitle => 'Alerts, billing and device updates';

  @override
  String get filterAll => 'All';

  @override
  String get filterAlerts => 'Alerts';

  @override
  String get filterBilling => 'Billing';

  @override
  String get filterDevices => 'Devices';

  @override
  String get today => 'Today';

  @override
  String get yesterday => 'Yesterday';

  @override
  String get earlier => 'Earlier';

  @override
  String get noActivity => 'Nothing here yet';

  @override
  String get actPaymentDueTitle => 'Payment due';

  @override
  String actPaymentDueBody(String amount, int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count devices',
      one: '1 device',
    );
    return '$amount for $_temp0 is due on $date. Pay to keep your shops protected.';
  }

  @override
  String get actAlarmTitle => 'Alarm triggered';

  @override
  String actAlarmBody(String shop) {
    return '$shop · Motion detected at the front door.';
  }

  @override
  String get actAlertsOffTitle => 'Alerts turned off';

  @override
  String actAlertsOffBody(String shop) {
    return '$shop · You turned alerts off.';
  }

  @override
  String get actAlertsOnTitle => 'Alerts turned on';

  @override
  String actAlertsOnBody(String shop) {
    return '$shop · You turned alerts on.';
  }

  @override
  String get actPaymentReceivedTitle => 'Payment received';

  @override
  String actPaymentReceivedBody(String amount, String method, String month) {
    return '$amount paid via $method for $month.';
  }

  @override
  String get actDeviceOnlineTitle => 'Device back online';

  @override
  String actDeviceOnlineBody(String shop) {
    return '$shop is online again.';
  }

  @override
  String get actDeviceAddedTitle => 'Device added';

  @override
  String actDeviceAddedBody(String shop) {
    return '$shop is now protected.';
  }

  @override
  String get statShops => 'Shops';

  @override
  String get memberSince => 'Member since';

  @override
  String get sectionAccount => 'Account';

  @override
  String get myShopsDevices => 'My Shops & Devices';

  @override
  String get billing => 'Billing';

  @override
  String amountDue(String amount) {
    return '$amount due';
  }

  @override
  String get allPaid => 'All paid';

  @override
  String get sectionPreferences => 'Preferences';

  @override
  String get language => 'Language';

  @override
  String get sectionSupport => 'Support';

  @override
  String get helpSupport => 'Help & Support';

  @override
  String get aboutMaktro => 'About Maktro';

  @override
  String get logOut => 'Log out';

  @override
  String get logOutConfirmTitle => 'Log out?';

  @override
  String get logOutConfirmBody =>
      'You will need your phone number and password to sign in again.';

  @override
  String get shopOwner => 'Shop owner';

  @override
  String get phone => 'Phone';

  @override
  String get customerSince => 'Customer since';

  @override
  String get shopsAndDevices => 'Shops & devices';

  @override
  String devicesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count devices',
      one: '1 device',
    );
    return '$_temp0';
  }

  @override
  String get imei => 'IMEI';

  @override
  String get installed => 'Installed';

  @override
  String get chooseLanguage => 'Choose the language of the app';

  @override
  String get languageDefault => 'Default';

  @override
  String get languageBengali => 'Bengali';

  @override
  String get languageChinese => 'Chinese';

  @override
  String get languageNote => 'Language changes apply instantly across the app.';

  @override
  String get howCanWeHelp => 'How can we help?';

  @override
  String get helpSubtitle => 'Send us a message and our team will reply here.';

  @override
  String get newTicket => 'New ticket';

  @override
  String get myTickets => 'My tickets';

  @override
  String ticketsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tickets',
      one: '1 ticket',
    );
    return '$_temp0';
  }

  @override
  String ticketResponse(String text) {
    return 'Response: $text';
  }

  @override
  String get waitingForResponse => 'Waiting for a response';

  @override
  String get statusAnswered => 'Answered';

  @override
  String get statusOpen => 'Open';

  @override
  String get noTickets => 'You have no tickets yet.';

  @override
  String get newTicketTitle => 'New Ticket';

  @override
  String get problemTitle => 'Problem title';

  @override
  String get problemTitleHint => 'e.g. Alarm not responding';

  @override
  String get description => 'Description';

  @override
  String get descriptionHint => 'Tell us what happened…';

  @override
  String get enterNumberHint => 'Enter your number...';

  @override
  String get callbackHelper => 'Our team will call you on this number.';

  @override
  String get attachment => 'Attachment';

  @override
  String get addPhotoOrFile => 'Add photo or file';

  @override
  String get attachmentHint => 'PNG, JPG or PDF · up to 5 MB';

  @override
  String get removeAttachment => 'Remove attachment';

  @override
  String get submitTicket => 'Submit ticket';

  @override
  String get replyNote => 'We usually reply within a few hours.';

  @override
  String ticketSubmitted(String id) {
    return 'Ticket $id submitted';
  }

  @override
  String get yourProblem => 'Your problem';

  @override
  String get supportCompany => 'Y Secure Ltd.';

  @override
  String respondedAt(String date) {
    return 'Responded · $date';
  }

  @override
  String get awaitingReply =>
      'Our team has your ticket and will reply here soon.';

  @override
  String get stillNeedHelp => 'Still need help? You can send a new ticket.';

  @override
  String dueInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Due in $count days',
      one: 'Due tomorrow',
      zero: 'Due today',
    );
    return '$_temp0';
  }

  @override
  String get overdue => 'Overdue';

  @override
  String billBreakdown(int count, String fee, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count devices',
      one: '1 device',
    );
    return '$_temp0 × $fee · Pay by $date';
  }

  @override
  String get paymentHistory => 'Payment history';

  @override
  String monthsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count months',
      one: '1 month',
    );
    return '$_temp0';
  }

  @override
  String paidVia(String method) {
    return 'Paid via $method';
  }

  @override
  String get paid => 'Paid';

  @override
  String get methodBkash => 'bKash';

  @override
  String get methodNagad => 'Nagad';

  @override
  String get methodCash => 'Cash';

  @override
  String get choosePaymentMethod => 'Choose payment method';

  @override
  String payAmount(String amount) {
    return 'Pay $amount';
  }

  @override
  String paymentSuccess(String amount) {
    return 'Payment of $amount received. Thank you!';
  }

  @override
  String get allPaidTitle => 'You\'re all paid up';

  @override
  String get allPaidBody => 'Your next bill will appear here.';

  @override
  String get noPayments => 'No payments yet';

  @override
  String get appFullName => 'Maktro Shop Security';

  @override
  String version(String version) {
    return 'Version $version';
  }

  @override
  String get aboutAppTitle => 'About the app';

  @override
  String get aboutAppBody =>
      'Control your shop alarms, see device status and pay your monthly bill, all from one place.';

  @override
  String get privacy => 'Privacy';

  @override
  String get privacyBody =>
      'Your shop and device details are only visible to you and the Maktro support team.';

  @override
  String get needHelp => 'Need help?';

  @override
  String get needHelpBody =>
      'Open Help & Support from your Profile. We reply every day, 9 AM to 9 PM.';

  @override
  String get errorConnectionTimeout =>
      'The connection timed out. Please try again.';

  @override
  String get errorSendTimeout =>
      'Sending the request took too long. Please try again.';

  @override
  String get errorReceiveTimeout =>
      'The server took too long to respond. Please try again.';

  @override
  String get errorBadCertificate =>
      'The server\'s security certificate is not trusted.';

  @override
  String errorBadResponse(String statusCode) {
    return 'Unexpected server response (code $statusCode).';
  }

  @override
  String get errorUnauthorized =>
      'Your session has expired. Please sign in again.';

  @override
  String get errorForbidden => 'You don\'t have permission to do this.';

  @override
  String get errorNotFound => 'The requested resource was not found.';

  @override
  String get errorServer =>
      'Something went wrong on the server. Please try later.';

  @override
  String get errorCancelled => 'The request was cancelled.';

  @override
  String get errorNoConnection =>
      'No internet connection. Check your network and try again.';

  @override
  String get errorParsing => 'We couldn\'t read the server\'s response.';

  @override
  String get errorUnknown => 'Something went wrong. Please try again.';

  @override
  String get loginPhone => 'Phone';

  @override
  String get loginEmail => 'Email';

  @override
  String get emailAddress => 'Email address';

  @override
  String shopsHaveDues(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count shops have dues',
      one: '1 shop has dues',
    );
    return '$_temp0';
  }

  @override
  String shopsProtectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count shops protected',
      one: '1 shop protected',
      zero: 'No shop protected',
    );
    return '$_temp0';
  }

  @override
  String get shopOff => 'Off';

  @override
  String amountLeft(String amount) {
    return '$amount due';
  }

  @override
  String get payShort => 'Pay';

  @override
  String get shopOffTitle => 'This shop is off now';

  @override
  String shopOffBody(String amount) {
    return 'Pay $amount and the shop turns back on right away.';
  }

  @override
  String payAndTurnOn(String amount) {
    return 'Pay $amount, turn on';
  }

  @override
  String shopTurnedOn(String name) {
    return '$name is on again';
  }

  @override
  String get alarmSchedule => 'Alarm schedule';

  @override
  String scheduleShort(String on, String off) {
    return 'ON $on · OFF $off';
  }

  @override
  String scheduleOnOnly(String on) {
    return 'ON $on';
  }

  @override
  String scheduleOffOnly(String off) {
    return 'OFF $off';
  }

  @override
  String get scheduleNotSet => 'Turn the alarm ON and OFF by itself';

  @override
  String get chipOn => 'On';

  @override
  String get chipOff => 'Off';

  @override
  String get chipAuto => 'Auto';

  @override
  String get chipNew => 'New';

  @override
  String get shopSettings => 'Shop settings';

  @override
  String get shopInfo => 'Shop info';

  @override
  String get shopInfoSubtitle => 'Name and location of your shop';

  @override
  String get addressLabel => 'Address';

  @override
  String get alarmCallNumbers => 'Alarm call numbers';

  @override
  String get alarmCallSubtitle => 'We call all of these if someone enters';

  @override
  String numbersCount(int count, int max) {
    return '$count of $max';
  }

  @override
  String get loginNumber => 'Login number';

  @override
  String simN(int n) {
    return 'SIM $n';
  }

  @override
  String get primary => 'Primary';

  @override
  String get addAnotherNumber => 'Add another number';

  @override
  String get addNumberTitle => 'Add a call number';

  @override
  String get add => 'Add';

  @override
  String get removeNumber => 'Remove number';

  @override
  String get numberAlreadyAdded => 'This number is already added';

  @override
  String get callNumbersNote =>
      'If someone enters the shop, we call all these numbers. If one phone is off, we still call the others.';

  @override
  String get saveChanges => 'Save changes';

  @override
  String get settingsSaved => 'Shop settings saved';

  @override
  String get rightNow => 'Right now';

  @override
  String get alarmIsOn => 'Alarm is ON';

  @override
  String get alarmIsOff => 'Alarm is OFF';

  @override
  String turnsOffIn(String time, String left) {
    return 'Turns OFF at $time · in $left';
  }

  @override
  String turnsOnIn(String time, String left) {
    return 'Turns ON at $time · in $left';
  }

  @override
  String durationHm(int h, int m) {
    return '$h h $m m';
  }

  @override
  String durationM(int m) {
    return '$m m';
  }

  @override
  String get noUpcomingChange => 'No change coming up';

  @override
  String get pausedByHand => 'Paused · you control the alarm by hand';

  @override
  String get useSchedule => 'Use schedule';

  @override
  String get useScheduleOn => 'Alarm turns ON/OFF by itself';

  @override
  String get useSchedulePaused => 'Paused · alarm works normally';

  @override
  String get pausedInfo =>
      'While schedule is OFF, your alarm works as normal. Switch it ON/OFF by hand from the shop page.';

  @override
  String get yourDay => 'Your day';

  @override
  String get alarmOnLabel => 'Alarm ON';

  @override
  String get alarmOffLabel => 'Alarm OFF';

  @override
  String get mySchedules => 'My schedules';

  @override
  String schedulesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count schedules',
      one: '1 schedule',
    );
    return '$_temp0';
  }

  @override
  String get everyDay => 'Every day';

  @override
  String get addSchedule => 'Add schedule';

  @override
  String get nightGuard => 'Night guard';

  @override
  String scheduleN(int n) {
    return 'Schedule $n';
  }

  @override
  String get noScheduleTitle => 'No schedule yet';

  @override
  String get noScheduleBody =>
      'Set a time and your alarm will turn ON and OFF by itself. You do not need to remember.';

  @override
  String get noScheduleHint =>
      'Set a time and the alarm turns ON and OFF by itself.';

  @override
  String get example => 'Example';

  @override
  String get createFirstSchedule => 'Create my first schedule';

  @override
  String get howScheduleWorks => 'How schedule works';

  @override
  String get alarmOnDesc =>
      'Your shop is guarded. If someone enters, the alarm rings and you get an alert.';

  @override
  String get alarmOffDesc =>
      'The alarm stays quiet. You will NOT get any alert.';

  @override
  String get goodForNight => 'Good for: night, when your shop is closed';

  @override
  String get goodForDay => 'Good for: daytime, when you are in the shop';

  @override
  String shopClosesAt(String time) {
    return '$time · Shop closes';
  }

  @override
  String shopOpensAt(String time) {
    return '$time · Shop opens';
  }

  @override
  String get turnsOnByItself => 'Alarm turns ON by itself';

  @override
  String get turnsOffByItself => 'Alarm turns OFF by itself';

  @override
  String get manualTip => 'You can still switch the alarm by hand at any time.';

  @override
  String get setUpSchedule => 'Set up my schedule';

  @override
  String get newSchedule => 'New schedule';

  @override
  String get editSchedule => 'Edit schedule';

  @override
  String get turnOnAt => 'Turn the alarm ON at';

  @override
  String get turnOffAt => 'Turn the alarm OFF at';

  @override
  String get change => 'Change';

  @override
  String get repeatOn => 'Repeat on';

  @override
  String get dayInitials => 'S S M T W T F';

  @override
  String summaryBoth(String days, String on, String off) {
    return '$days: alarm ON at $on, OFF at $off.';
  }

  @override
  String summaryOnOnly(String days, String on) {
    return '$days: alarm ON at $on.';
  }

  @override
  String summaryOffOnly(String days, String off) {
    return '$days: alarm OFF at $off.';
  }

  @override
  String get chooseDayAndTime => 'Choose at least one day and one time';

  @override
  String get saveSchedule => 'Save schedule';

  @override
  String get deleteSchedule => 'Delete schedule';

  @override
  String get deleteScheduleBody =>
      'The alarm will no longer switch by itself at these times.';

  @override
  String get alarmTurnsOnAt => 'Alarm turns ON at';

  @override
  String get alarmTurnsOffAt => 'Alarm turns OFF at';

  @override
  String get nightShopClosed => 'Night · Shop is closed';

  @override
  String get dayShopOpen => 'Day · Shop is open';

  @override
  String get setTime => 'Set time';

  @override
  String get offDaytimeTitle => 'Alarm will be OFF in the daytime';

  @override
  String offWindowBody(String from, String to) {
    return 'From $from to $to your alarm stays OFF. You will NOT get any alert in this time.';
  }

  @override
  String get goBack => 'Go back';

  @override
  String get yesSave => 'Yes, save';

  @override
  String get scheduleSaved => 'Schedule saved';

  @override
  String get worksEveryDay => 'Your alarm will work by itself every day.';

  @override
  String get worksOnDays =>
      'Your alarm will work by itself on the days you chose.';

  @override
  String get everyNightGuarded => 'Every night, your shop is guarded';

  @override
  String get everyMorningQuiet => 'Every morning, alarm stays quiet';

  @override
  String nextSwitch(String state, String day, String time) {
    return 'Next: Alarm turns $state $day at $time';
  }

  @override
  String get stateOn => 'ON';

  @override
  String get stateOff => 'OFF';

  @override
  String get todayLower => 'today';

  @override
  String get tomorrowLower => 'tomorrow';

  @override
  String get done => 'Done';

  @override
  String get changeLanguageLabel => 'Change language';
}
