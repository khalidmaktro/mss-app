import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:mss_app/core/data/models/bill_model.dart';
import 'package:mss_app/core/localization/l10n/app_localizations.dart';

/// Locale-aware formatting used by the views.
class Fmt {
  Fmt(this.locale, this.l10n);

  factory Fmt.of(BuildContext context) => Fmt(
    Localizations.localeOf(context).toLanguageTag(),
    AppLocalizations.of(context),
  );

  final String locale;
  final AppLocalizations l10n;

  /// `৳600`
  static String taka(int amount) =>
      '৳${NumberFormat.decimalPattern('en').format(amount)}';

  /// Spoken-style Bangla time for helper lines: 540 → `সকাল ৯টা`,
  /// 1290 → `রাত ৯টা ৩০ মিনিট`.
  static String banglaTime(int minute) {
    const digits = <String>['০', '১', '২', '৩', '৪', '৫', '৬', '৭', '৮', '৯'];
    String bn(int n) =>
        n.toString().split('').map((d) => digits[int.parse(d)]).join();
    final h = minute ~/ 60;
    final m = minute % 60;
    final period = h < 4
        ? 'রাত'
        : h < 6
        ? 'ভোর'
        : h < 12
        ? 'সকাল'
        : h < 15
        ? 'দুপুর'
        : h < 18
        ? 'বিকাল'
        : h < 20
        ? 'সন্ধ্যা'
        : 'রাত';
    final h12 = h % 12 == 0 ? 12 : h % 12;
    return m == 0
        ? '$period ${bn(h12)}টা'
        : '$period ${bn(h12)}টা ${bn(m)} মিনিট';
  }

  /// `01712345678` → `01712 345 678`
  static String phone(String p) {
    final d = p.replaceAll(RegExp(r'\D'), '');
    if (d.length != 11) return p;
    return '${d.substring(0, 5)} ${d.substring(5, 8)} ${d.substring(8)}';
  }

  /// `3:19 PM`
  String time(DateTime d) => DateFormat.jm(locale).format(d);

  /// `Oct 28, 3:19 PM`
  String monthDayTime(DateTime d) =>
      '${DateFormat.MMMd(locale).format(d)}, ${DateFormat.jm(locale).format(d)}';

  /// `Oct 07, 2026, 6:40 PM`
  String fullDateTime(DateTime d) =>
      '${DateFormat('MMM dd, yyyy', locale).format(d)}, '
      '${DateFormat.jm(locale).format(d)}';

  /// `Jul 02, 2026`
  String date(DateTime d) => DateFormat('MMM dd, yyyy', locale).format(d);

  /// `Oct 27, 2026`
  String shortDate(DateTime d) => DateFormat.yMMMd(locale).format(d);

  /// `Oct 24`
  String monthDay(DateTime d) => DateFormat.MMMd(locale).format(d);

  /// `5 Nov`
  String dayMonth(DateTime d) => DateFormat('d MMM', locale).format(d);

  /// `5 Nov 2026`
  String dayMonthYear(DateTime d) => DateFormat('d MMM yyyy', locale).format(d);

  /// `Jul 2026`
  String monthYearShort(DateTime d) => DateFormat.yMMM(locale).format(d);

  /// `November 2026`
  String monthYear(DateTime d) => DateFormat.yMMMM(locale).format(d);

  /// Minutes after midnight → `9:00 PM`.
  String minuteOfDay(int minute) =>
      DateFormat.jm(locale)
          .format(DateTime(2000, 1, 1, minute ~/ 60, minute % 60));

  /// Localized AM / PM marker.
  String amPm({required bool pm}) =>
      DateFormat('a', locale).format(DateTime(2000, 1, 1, pm ? 13 : 1));

  /// Hour → axis label `6 AM`.
  String hourLabel(int hour) =>
      DateFormat('h a', locale).format(DateTime(2000, 1, 1, hour % 24));

  /// DateTime.weekday → short name (`Sat`).
  String weekdayShort(int weekday) =>
      DateFormat.E(locale)
          .format(DateTime(2024, 1, weekday)); // 2024-01-01 = Mon

  /// `6 h 20 m` / `45 m`.
  String duration(Duration d) {
    final mins = d.inMinutes < 1 ? 1 : d.inMinutes;
    return mins >= 60
        ? l10n.durationHm(mins ~/ 60, mins % 60)
        : l10n.durationM(mins);
  }

  String method(PaymentMethod m) => switch (m) {
    PaymentMethod.bkash => l10n.methodBkash,
    PaymentMethod.nagad => l10n.methodNagad,
    PaymentMethod.cash => l10n.methodCash,
  };

  /// Feed timestamp: time for today/yesterday, date otherwise.
  String feedTime(DateTime d, DateTime now) {
    final today = DateTime(now.year, now.month, now.day);
    return d.isBefore(today.subtract(const Duration(days: 1)))
        ? monthDay(d)
        : time(d);
  }
}

/// Splits [full] around [highlight] so the highlighted part can be coloured
/// ("Good Morning, **Rain**", "Sign **in**").
List<InlineSpan> highlightSpans(
  String full,
  String highlight, {
  required TextStyle highlightStyle,
}) {
  if (highlight.isEmpty) return <InlineSpan>[TextSpan(text: full)];
  final i = full.lastIndexOf(highlight);
  if (i < 0) return <InlineSpan>[TextSpan(text: full)];
  return <InlineSpan>[
    if (i > 0) TextSpan(text: full.substring(0, i)),
    TextSpan(text: highlight, style: highlightStyle),
    if (i + highlight.length < full.length)
      TextSpan(text: full.substring(i + highlight.length)),
  ];
}
