// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => 'Maktro';

  @override
  String get retry => '重试';

  @override
  String get loading => '加载中…';

  @override
  String get ok => '好的';

  @override
  String get cancel => '取消';

  @override
  String get save => '保存';

  @override
  String get close => '关闭';

  @override
  String get navHome => '首页';

  @override
  String get navActivity => '动态';

  @override
  String get navProfile => '我的';

  @override
  String get skip => '跳过';

  @override
  String get next => '下一步';

  @override
  String get onboarding1Title => '几秒钟内添加您的设备';

  @override
  String get onboarding1Highlight => '几秒钟内';

  @override
  String get onboarding1Body => '只需输入一次 IMEI，您的店铺即可立即连接并受到保护。';

  @override
  String get onboarding2Title => '立即抓住小偷';

  @override
  String get onboarding2Highlight => '立即';

  @override
  String get onboarding2Body => '一旦发生异常，设备会立即鸣响警报并通知您。';

  @override
  String get onboarding3Title => '当场抓获！';

  @override
  String get onboarding3Highlight => '当场抓获！';

  @override
  String get onboarding3Body => '小偷们，见识一下 Maktro。放轻松，我们守护您的店铺安全。';

  @override
  String get welcome => '欢迎';

  @override
  String get welcomeTagline => '随时随地保护您的店铺';

  @override
  String get signInTitle => '登录';

  @override
  String get signInHighlight => '';

  @override
  String get signInSubtitle => '登录后即可随时随地保护您的店铺';

  @override
  String get phoneNumber => '手机号码';

  @override
  String get phoneHint => '01XXXXXXXXX';

  @override
  String get password => '密码';

  @override
  String get passwordHint => '请输入密码';

  @override
  String get forgotPassword => '忘记密码？';

  @override
  String get forgotPasswordBody =>
      '请致电客服 09612-345678（每天上午 9 点至晚上 9 点），验证手机号码后我们将为您重置密码。';

  @override
  String get signIn => '登录';

  @override
  String get newHere => '新用户？';

  @override
  String get createAccount => '创建账户';

  @override
  String get createAccountHighlight => '账户';

  @override
  String get createAccountSubtitle => '只需注册一次，您的设备会自动显示在这里。';

  @override
  String get fullName => '姓名';

  @override
  String get fullNameHint => '请输入您的姓名';

  @override
  String get email => '电子邮箱';

  @override
  String get emailHint => 'you@example.com';

  @override
  String get createPasswordHint => '设置密码';

  @override
  String get confirmPassword => '确认密码';

  @override
  String get confirmPasswordHint => '再次输入密码';

  @override
  String get showPassword => '显示密码';

  @override
  String get hidePassword => '隐藏密码';

  @override
  String get termsPrefix => '继续即表示您同意我们的';

  @override
  String get userAgreement => '用户协议';

  @override
  String get and => '和';

  @override
  String get privacyPolicy => '隐私政策';

  @override
  String get termsSuffix => '';

  @override
  String get userAgreementBody =>
      'Maktro 店铺安防为您的店铺提供报警设备、监控和提醒服务。您同意妥善保管账户信息，按时支付每台已安装设备的月费，并且仅为您拥有或管理的店铺使用本应用。账单逾期时服务将暂停，付款后立即恢复。';

  @override
  String get privacyPolicyBody =>
      '为提供服务，我们会保存您的姓名、手机号码、电子邮箱以及店铺和设备信息。这些数据仅您本人和 Maktro 客服团队可见，绝不出售，您可随时联系客服删除账户。';

  @override
  String get errorRequired => '此项为必填项';

  @override
  String get errorPhoneInvalid => '请输入以 01 开头的 11 位有效号码';

  @override
  String get errorEmailInvalid => '请输入有效的电子邮箱';

  @override
  String get errorPasswordShort => '密码至少 6 位';

  @override
  String get errorPasswordMismatch => '两次输入的密码不一致';

  @override
  String get errorImeiInvalid => '请输入有效的 15 位 IMEI';

  @override
  String get errorFileTooLarge => '文件超过 5 MB';

  @override
  String get errorFileType => '仅支持 PNG、JPG 或 PDF 文件';

  @override
  String get errorInvalidCredentials => '手机号码或密码错误。';

  @override
  String get errorAccountExists => '该手机号码已注册账户。';

  @override
  String get errorDeviceExists => '该设备已被注册。';

  @override
  String greetingMorning(String name) {
    return '早上好，$name';
  }

  @override
  String greetingAfternoon(String name) {
    return '下午好，$name';
  }

  @override
  String greetingEvening(String name) {
    return '晚上好，$name';
  }

  @override
  String get shopsProtected => '您的店铺正受到保护';

  @override
  String get shopsNeedAttention => '部分设备需要处理';

  @override
  String get accountLockedSubtitle => '您的账户已被锁定';

  @override
  String get addFirstDeviceSubtitle => '添加设备以保护您的店铺';

  @override
  String get addDeviceTooltip => '添加设备';

  @override
  String get protectionStatus => '防护状态';

  @override
  String get allDevicesOnline => '所有设备在线';

  @override
  String devicesOffline(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 台设备离线',
    );
    return '$_temp0';
  }

  @override
  String get noDevicesYet => '暂无设备';

  @override
  String get protectionPaused => '防护已暂停';

  @override
  String get statDevices => '设备';

  @override
  String get statOnlineNow => '当前在线';

  @override
  String get statAlertsOn => '提醒已开';

  @override
  String get myShops => '我的店铺';

  @override
  String shopsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 家店铺',
    );
    return '$_temp0';
  }

  @override
  String get alertsOn => '提醒已开';

  @override
  String get alertsOff => '提醒已关';

  @override
  String get deviceOnline => '设备在线';

  @override
  String get deviceOffline => '设备离线';

  @override
  String lastSeenAt(String time) {
    return '最后在线 $time';
  }

  @override
  String get emptyShopsTitle => '暂无店铺';

  @override
  String get emptyShopsBody => '点击 + 添加第一台设备，开始保护您的店铺。';

  @override
  String get paymentDue => '待付款';

  @override
  String paymentDueMeta(int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 台设备',
    );
    return '$_temp0 · 请于 $date 前付款';
  }

  @override
  String get payNow => '立即付款';

  @override
  String get accountLocked => '账户已锁定';

  @override
  String accountLockedBody(String amount, String date) {
    return '$amount 已于 $date 到期。付款后即可解锁店铺。';
  }

  @override
  String payAmountNow(String amount) {
    return '立即支付 $amount';
  }

  @override
  String get device => '设备';

  @override
  String get alarm => '警报';

  @override
  String get active => '已启用';

  @override
  String get inactive => '已停用';

  @override
  String get on => '开';

  @override
  String get off => '关';

  @override
  String get status => '状态';

  @override
  String get online => '在线';

  @override
  String get offline => '离线';

  @override
  String get simNumber => 'SIM 卡号';

  @override
  String get lastSeen => '最后在线';

  @override
  String firstSeen(String date) {
    return '首次上线 $date';
  }

  @override
  String get editShop => '编辑店铺';

  @override
  String get shopUpdated => '店铺信息已更新';

  @override
  String get shopNotFound => '该店铺已不可用。';

  @override
  String get addDevice => '添加设备';

  @override
  String get addDeviceInfo => '请输入设备包装盒上印的 IMEI，我们会自动将其关联到您的经销商。';

  @override
  String get shopName => '店铺名称';

  @override
  String get shopNameHint => '例如：Rain Electronics';

  @override
  String get shopAddress => '店铺地址';

  @override
  String get shopAddressHint => '区域，城市';

  @override
  String get deviceImei => '设备 IMEI';

  @override
  String get imeiHint => '15 位 IMEI 号码';

  @override
  String get imeiHelper => '在设备上拨打 *#06# 或查看包装盒标签。';

  @override
  String deviceAdded(String name) {
    return '$name 已受到保护';
  }

  @override
  String get scanImei => '扫描 IMEI 条形码';

  @override
  String get scanHint => '将摄像头对准设备包装盒上的 IMEI 条形码。';

  @override
  String get cameraUnavailable => '无法使用摄像头，请手动输入 IMEI。';

  @override
  String get activitySubtitle => '警报、账单和设备动态';

  @override
  String get filterAll => '全部';

  @override
  String get filterAlerts => '警报';

  @override
  String get filterBilling => '账单';

  @override
  String get filterDevices => '设备';

  @override
  String get today => '今天';

  @override
  String get yesterday => '昨天';

  @override
  String get earlier => '更早';

  @override
  String get noActivity => '暂无内容';

  @override
  String get actPaymentDueTitle => '待付款';

  @override
  String actPaymentDueBody(String amount, int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 台设备',
    );
    return '$_temp0的 $amount 将于 $date 到期。请付款以保持店铺受保护。';
  }

  @override
  String get actAlarmTitle => '警报已触发';

  @override
  String actAlarmBody(String shop) {
    return '$shop · 前门检测到移动。';
  }

  @override
  String get actAlertsOffTitle => '提醒已关闭';

  @override
  String actAlertsOffBody(String shop) {
    return '$shop · 您关闭了提醒。';
  }

  @override
  String get actAlertsOnTitle => '提醒已开启';

  @override
  String actAlertsOnBody(String shop) {
    return '$shop · 您开启了提醒。';
  }

  @override
  String get actPaymentReceivedTitle => '已收到付款';

  @override
  String actPaymentReceivedBody(String amount, String method, String month) {
    return '已通过 $method 支付 $month 的 $amount。';
  }

  @override
  String get actDeviceOnlineTitle => '设备已恢复在线';

  @override
  String actDeviceOnlineBody(String shop) {
    return '$shop 已重新上线。';
  }

  @override
  String get actDeviceAddedTitle => '设备已添加';

  @override
  String actDeviceAddedBody(String shop) {
    return '$shop 已受到保护。';
  }

  @override
  String get statShops => '店铺';

  @override
  String get memberSince => '注册时间';

  @override
  String get sectionAccount => '账户';

  @override
  String get myShopsDevices => '我的店铺和设备';

  @override
  String get billing => '账单';

  @override
  String amountDue(String amount) {
    return '待付 $amount';
  }

  @override
  String get allPaid => '已全部付清';

  @override
  String get sectionPreferences => '偏好设置';

  @override
  String get language => '语言';

  @override
  String get sectionSupport => '支持';

  @override
  String get helpSupport => '帮助与支持';

  @override
  String get aboutMaktro => '关于 Maktro';

  @override
  String get logOut => '退出登录';

  @override
  String get logOutConfirmTitle => '确定退出登录？';

  @override
  String get logOutConfirmBody => '再次登录时需要输入手机号码和密码。';

  @override
  String get shopOwner => '店主';

  @override
  String get phone => '电话';

  @override
  String get customerSince => '客户起始日期';

  @override
  String get shopsAndDevices => '店铺和设备';

  @override
  String devicesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 台设备',
    );
    return '$_temp0';
  }

  @override
  String get imei => 'IMEI';

  @override
  String get installed => '安装日期';

  @override
  String get chooseLanguage => '选择应用语言';

  @override
  String get languageDefault => '默认';

  @override
  String get languageBengali => '孟加拉语';

  @override
  String get languageChinese => '中文';

  @override
  String get languageNote => '语言更改会立即应用到整个应用。';

  @override
  String get howCanWeHelp => '需要什么帮助？';

  @override
  String get helpSubtitle => '给我们留言，我们的团队会在这里回复。';

  @override
  String get newTicket => '新建工单';

  @override
  String get myTickets => '我的工单';

  @override
  String ticketsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个工单',
    );
    return '$_temp0';
  }

  @override
  String ticketResponse(String text) {
    return '回复：$text';
  }

  @override
  String get waitingForResponse => '等待回复';

  @override
  String get statusAnswered => '已回复';

  @override
  String get statusOpen => '处理中';

  @override
  String get noTickets => '您还没有工单。';

  @override
  String get newTicketTitle => '新建工单';

  @override
  String get problemTitle => '问题标题';

  @override
  String get problemTitleHint => '例如：警报没有反应';

  @override
  String get description => '描述';

  @override
  String get descriptionHint => '请告诉我们发生了什么…';

  @override
  String get enterNumberHint => '请输入您的号码...';

  @override
  String get callbackHelper => '我们的团队会拨打此号码联系您。';

  @override
  String get attachment => '附件';

  @override
  String get addPhotoOrFile => '添加照片或文件';

  @override
  String get attachmentHint => 'PNG、JPG 或 PDF · 最大 5 MB';

  @override
  String get removeAttachment => '移除附件';

  @override
  String get submitTicket => '提交工单';

  @override
  String get replyNote => '我们通常会在几小时内回复。';

  @override
  String ticketSubmitted(String id) {
    return '工单 $id 已提交';
  }

  @override
  String get yourProblem => '您的问题';

  @override
  String get supportCompany => 'Y Secure Ltd.';

  @override
  String respondedAt(String date) {
    return '已回复 · $date';
  }

  @override
  String get awaitingReply => '我们已收到您的工单，稍后会在这里回复。';

  @override
  String get stillNeedHelp => '仍需帮助？您可以提交新的工单。';

  @override
  String dueInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 天后到期',
      one: '明天到期',
      zero: '今天到期',
    );
    return '$_temp0';
  }

  @override
  String get overdue => '已逾期';

  @override
  String billBreakdown(int count, String fee, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 台设备',
    );
    return '$_temp0 × $fee · 请于 $date 前付款';
  }

  @override
  String get paymentHistory => '付款记录';

  @override
  String monthsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个月',
    );
    return '$_temp0';
  }

  @override
  String paidVia(String method) {
    return '通过 $method 支付';
  }

  @override
  String get paid => '已支付';

  @override
  String get methodBkash => 'bKash';

  @override
  String get methodNagad => 'Nagad';

  @override
  String get methodCash => '现金';

  @override
  String get choosePaymentMethod => '选择付款方式';

  @override
  String payAmount(String amount) {
    return '支付 $amount';
  }

  @override
  String paymentSuccess(String amount) {
    return '已收到 $amount 付款，谢谢！';
  }

  @override
  String get allPaidTitle => '您已全部付清';

  @override
  String get allPaidBody => '下一期账单会显示在这里。';

  @override
  String get noPayments => '暂无付款记录';

  @override
  String get appFullName => 'Maktro 店铺安防';

  @override
  String version(String version) {
    return '版本 $version';
  }

  @override
  String get aboutAppTitle => '关于应用';

  @override
  String get aboutAppBody => '在一个地方控制店铺警报、查看设备状态并支付月费。';

  @override
  String get privacy => '隐私';

  @override
  String get privacyBody => '您的店铺和设备信息仅您本人和 Maktro 客服团队可见。';

  @override
  String get needHelp => '需要帮助？';

  @override
  String get needHelpBody => '在“我的”中打开帮助与支持。我们每天上午 9 点至晚上 9 点回复。';

  @override
  String get errorConnectionTimeout => '连接超时，请重试。';

  @override
  String get errorSendTimeout => '发送请求超时，请重试。';

  @override
  String get errorReceiveTimeout => '服务器响应超时，请重试。';

  @override
  String get errorBadCertificate => '服务器的安全证书不受信任。';

  @override
  String errorBadResponse(String statusCode) {
    return '服务器返回了意外的响应（代码 $statusCode）。';
  }

  @override
  String get errorUnauthorized => '您的登录已过期，请重新登录。';

  @override
  String get errorForbidden => '您没有执行此操作的权限。';

  @override
  String get errorNotFound => '未找到请求的资源。';

  @override
  String get errorServer => '服务器出现问题，请稍后再试。';

  @override
  String get errorCancelled => '请求已取消。';

  @override
  String get errorNoConnection => '无网络连接，请检查网络后重试。';

  @override
  String get errorParsing => '无法读取服务器的响应。';

  @override
  String get errorUnknown => '出现问题，请重试。';

  @override
  String get loginPhone => '手机';

  @override
  String get loginEmail => '邮箱';

  @override
  String get emailAddress => '邮箱地址';

  @override
  String shopsHaveDues(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 家店铺有欠费',
    );
    return '$_temp0';
  }

  @override
  String shopsProtectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 家店铺受保护',
    );
    return '$_temp0';
  }

  @override
  String get shopOff => '已停用';

  @override
  String amountLeft(String amount) {
    return '待付 $amount';
  }

  @override
  String get payShort => '付款';

  @override
  String get shopOffTitle => '该店铺已停用';

  @override
  String shopOffBody(String amount) {
    return '支付 $amount 后店铺立即恢复。';
  }

  @override
  String payAndTurnOn(String amount) {
    return '支付 $amount 并恢复';
  }

  @override
  String shopTurnedOn(String name) {
    return '$name 已恢复';
  }

  @override
  String get alarmSchedule => '警报计划';

  @override
  String scheduleShort(String on, String off) {
    return '开 $on · 关 $off';
  }

  @override
  String scheduleOnOnly(String on) {
    return '开 $on';
  }

  @override
  String scheduleOffOnly(String off) {
    return '关 $off';
  }

  @override
  String get scheduleNotSet => '让警报自动开关';

  @override
  String get chipOn => '开';

  @override
  String get chipOff => '关';

  @override
  String get chipAuto => '自动';

  @override
  String get chipNew => '新';

  @override
  String get shopSettings => '店铺设置';

  @override
  String get shopInfo => '店铺信息';

  @override
  String get shopInfoSubtitle => '店铺名称和位置';

  @override
  String get addressLabel => '地址';

  @override
  String get alarmCallNumbers => '警报呼叫号码';

  @override
  String get alarmCallSubtitle => '有人闯入时我们会拨打这些号码';

  @override
  String numbersCount(int count, int max) {
    return '$count/$max';
  }

  @override
  String get loginNumber => '登录号码';

  @override
  String simN(int n) {
    return 'SIM $n';
  }

  @override
  String get primary => '主要';

  @override
  String get addAnotherNumber => '添加其他号码';

  @override
  String get addNumberTitle => '添加呼叫号码';

  @override
  String get add => '添加';

  @override
  String get removeNumber => '移除号码';

  @override
  String get numberAlreadyAdded => '该号码已添加';

  @override
  String get callNumbersNote => '有人闯入时会拨打所有号码。即使一部手机关机，也会继续拨打其他号码。';

  @override
  String get saveChanges => '保存更改';

  @override
  String get settingsSaved => '店铺设置已保存';

  @override
  String get rightNow => '当前';

  @override
  String get alarmIsOn => '警报已开启';

  @override
  String get alarmIsOff => '警报已关闭';

  @override
  String turnsOffIn(String time, String left) {
    return '$time 关闭 · 还有 $left';
  }

  @override
  String turnsOnIn(String time, String left) {
    return '$time 开启 · 还有 $left';
  }

  @override
  String durationHm(int h, int m) {
    return '$h 小时 $m 分';
  }

  @override
  String durationM(int m) {
    return '$m 分';
  }

  @override
  String get noUpcomingChange => '暂无计划变更';

  @override
  String get pausedByHand => '已暂停 · 您手动控制警报';

  @override
  String get useSchedule => '使用计划';

  @override
  String get useScheduleOn => '警报自动开关';

  @override
  String get useSchedulePaused => '已暂停 · 警报正常工作';

  @override
  String get pausedInfo => '计划关闭时，警报照常工作。请在店铺页面手动开关。';

  @override
  String get yourDay => '您的一天';

  @override
  String get alarmOnLabel => '警报开';

  @override
  String get alarmOffLabel => '警报关';

  @override
  String get mySchedules => '我的计划';

  @override
  String schedulesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个计划',
    );
    return '$_temp0';
  }

  @override
  String get everyDay => '每天';

  @override
  String get addSchedule => '添加计划';

  @override
  String get nightGuard => '夜间守护';

  @override
  String scheduleN(int n) {
    return '计划 $n';
  }

  @override
  String get noScheduleTitle => '暂无计划';

  @override
  String get noScheduleBody => '设定时间后，警报会自动开关，无需记住。';

  @override
  String get noScheduleHint => '设定时间，警报自动开关。';

  @override
  String get example => '示例';

  @override
  String get createFirstSchedule => '创建第一个计划';

  @override
  String get howScheduleWorks => '计划如何运作';

  @override
  String get alarmOnDesc => '店铺受到守护。有人闯入时警报会响，并通知您。';

  @override
  String get alarmOffDesc => '警报保持安静，您不会收到任何提醒。';

  @override
  String get goodForNight => '适合：夜间，店铺关门时';

  @override
  String get goodForDay => '适合：白天，您在店里时';

  @override
  String shopClosesAt(String time) {
    return '$time · 店铺关门';
  }

  @override
  String shopOpensAt(String time) {
    return '$time · 店铺开门';
  }

  @override
  String get turnsOnByItself => '警报自动开启';

  @override
  String get turnsOffByItself => '警报自动关闭';

  @override
  String get manualTip => '您仍可随时手动开关警报。';

  @override
  String get setUpSchedule => '设置我的计划';

  @override
  String get newSchedule => '新计划';

  @override
  String get editSchedule => '编辑计划';

  @override
  String get turnOnAt => '警报开启时间';

  @override
  String get turnOffAt => '警报关闭时间';

  @override
  String get change => '更改';

  @override
  String get repeatOn => '重复';

  @override
  String get dayInitials => '六 日 一 二 三 四 五';

  @override
  String summaryBoth(String days, String on, String off) {
    return '$days：$on 开启警报，$off 关闭。';
  }

  @override
  String summaryOnOnly(String days, String on) {
    return '$days：$on 开启警报。';
  }

  @override
  String summaryOffOnly(String days, String off) {
    return '$days：$off 关闭警报。';
  }

  @override
  String get chooseDayAndTime => '请至少选择一天和一个时间';

  @override
  String get saveSchedule => '保存计划';

  @override
  String get deleteSchedule => '删除计划';

  @override
  String get deleteScheduleBody => '警报将不再在这些时间自动开关。';

  @override
  String get alarmTurnsOnAt => '警报开启时间';

  @override
  String get alarmTurnsOffAt => '警报关闭时间';

  @override
  String get nightShopClosed => '夜间 · 店铺关门';

  @override
  String get dayShopOpen => '白天 · 店铺营业';

  @override
  String get setTime => '设定时间';

  @override
  String get offDaytimeTitle => '白天警报将关闭';

  @override
  String offWindowBody(String from, String to) {
    return '从 $from 到 $to 警报将关闭，期间您不会收到任何提醒。';
  }

  @override
  String get goBack => '返回';

  @override
  String get yesSave => '是，保存';

  @override
  String get scheduleSaved => '计划已保存';

  @override
  String get worksEveryDay => '您的警报将每天自动工作。';

  @override
  String get worksOnDays => '您的警报将在所选日期自动工作。';

  @override
  String get everyNightGuarded => '每晚守护您的店铺';

  @override
  String get everyMorningQuiet => '每天早上警报保持安静';

  @override
  String nextSwitch(String state, String day, String time) {
    return '下一次：$day $time 警报$state';
  }

  @override
  String get stateOn => '开启';

  @override
  String get stateOff => '关闭';

  @override
  String get todayLower => '今天';

  @override
  String get tomorrowLower => '明天';

  @override
  String get done => '完成';

  @override
  String get changeLanguageLabel => '切换语言';
}
