import 'package:flutter/widgets.dart';
import 'package:mss_app/core/data/models/schedule_model.dart';
import 'package:mss_app/core/localization/l10n/app_localizations.dart';
import 'package:mss_app/core/theme/app_assets.dart';
import 'package:mss_app/core/theme/app_colors.dart';
import 'package:mss_app/core/theme/app_shadows.dart';
import 'package:mss_app/core/theme/app_text.dart';
import 'package:mss_app/core/utils/extensions.dart';
import 'package:mss_app/core/utils/formatters.dart';
import 'package:mss_app/core/widgets/app_card.dart';
import 'package:mss_app/core/widgets/app_svg.dart';

/// White r24 card with Shadow/Card Soft used throughout the schedule flow.
class SoftCard extends StatelessWidget {
  const SoftCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.onTap,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => AppCard(
    radius: 24,
    padding: padding,
    shadow: AppShadows.soft,
    onTap: onTap,
    child: child,
  );
}

/// The design repeats key sentences in Bangla under the main text. Shows the
/// Bangla translation of [pick] unless the app already runs in Bangla.
class BanglaHint extends StatelessWidget {
  const BanglaHint(
    this.pick, {
    super.key,
    this.textAlign = TextAlign.start,
    this.size = 14,
  });

  final String Function(AppLocalizations bn) pick;
  final TextAlign textAlign;
  final double size;

  static final AppLocalizations _bn = lookupAppLocalizations(
    const Locale('bn'),
  );

  @override
  Widget build(BuildContext context) {
    if (Localizations.localeOf(context).languageCode == 'bn') {
      return const SizedBox.shrink();
    }
    return Text(
      pick(_bn),
      textAlign: textAlign,
      style: AppText.bangla(size: size, height: 20 / 14),
    );
  }
}

/// 24-hour ON/OFF bar with hour labels (Figma "Day timeline").
class DayTimeline extends StatelessWidget {
  const DayTimeline({super.key, required this.segments});

  final List<DaySegment> segments;

  @override
  Widget build(BuildContext context) {
    final fmt = Fmt.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        ClipRRect(
          borderRadius: BorderRadius.circular(9),
          child: SizedBox(
            height: 18,
            child: LayoutBuilder(
              builder: (context, c) => Stack(
                children: <Widget>[
                  const Positioned.fill(
                    child: ColoredBox(color: Color(0xFFEDEDF0)),
                  ),
                  for (final s in segments)
                    Positioned(
                      left: s.start * c.maxWidth,
                      width: (s.end - s.start) * c.maxWidth,
                      top: 0,
                      bottom: 0,
                      child: ColoredBox(
                        color: s.on ? AppColors.green : const Color(0x1426B266),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            for (final h in const <int>[0, 6, 12, 18, 24])
              Text(
                fmt.hourLabel(h),
                style: AppText.smallMedium(color: AppColors.textSecondary),
              ),
          ],
        ),
      ],
    );
  }
}

/// Legend dot (10px).
class LegendDot extends StatelessWidget {
  const LegendDot({super.key, required this.on, required this.label});

  final bool on;
  final String label;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: <Widget>[
      AppSvg(on ? AppIcons.dotGreen10 : AppIcons.dotGreenLight10),
      const SizedBox(width: 6),
      Text(label, style: AppText.smallMedium(color: AppColors.textSecondary)),
    ],
  );
}

/// "Alarm ON 9:00 PM → Alarm OFF 9:00 AM" box.
class OnOffTimes extends StatelessWidget {
  const OnOffTimes({
    super.key,
    required this.schedule,
    this.tiles = false,
    this.background = AppColors.cardBackground,
    this.padding = const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
  });

  final ScheduleModel schedule;

  /// Empty-state style: icons inside 36px tinted tiles.
  final bool tiles;
  final Color background;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final fmt = Fmt.of(context);
    Widget pill(bool on) {
      final enabled = on ? schedule.onEnabled : schedule.offEnabled;
      final icon = AppSvg(
        on ? AppIcons.shieldGreen18 : AppIcons.bellOrange18,
        box: 18,
      );
      return Expanded(
        child: Opacity(
          opacity: enabled ? 1 : 0.4,
          child: Row(
            children: <Widget>[
              if (tiles)
                IconTile(
                  size: 36,
                  radius: 12,
                  color: AppColors.tint(
                    on ? AppColors.green : AppColors.orange,
                  ),
                  child: icon,
                )
              else
                icon,
              SizedBox(width: tiles ? 8 : 6),
              Flexible(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      on ? l10n.alarmOnLabel : l10n.alarmOffLabel,
                      style: AppText.smallMedium(
                        color: AppColors.textSecondary,
                      ),
                      maxLines: 1,
                    ),
                    Text(
                      enabled
                          ? fmt.minuteOfDay(
                              on ? schedule.onMinute : schedule.offMinute,
                            )
                          : '—',
                      style: AppText.regularMedium(),
                      maxLines: 1,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: <Widget>[
          pill(true),
          const SizedBox(width: 8),
          const AppSvg(AppIcons.arrowRightGrey18, box: 18),
          const SizedBox(width: 8),
          pill(false),
        ],
      ),
    );
  }
}

/// Coloured info box (blue tip / green summary) with a leading icon.
class InfoBox extends StatelessWidget {
  const InfoBox({
    super.key,
    required this.icon,
    required this.tint,
    required this.child,
  });

  final String icon;
  final Color tint;
  final Widget child;

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
    decoration: BoxDecoration(
      color: AppColors.tint(tint),
      borderRadius: BorderRadius.circular(16),
    ),
    child: Row(
      children: <Widget>[
        AppSvg(icon, box: 22),
        const SizedBox(width: 10),
        Expanded(child: child),
      ],
    ),
  );
}

/// Big primary CTA used in the schedule flow (py16 r18, 20px text).
class ScheduleButton extends StatelessWidget {
  const ScheduleButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.plus = false,
    this.loading = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool plus;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    final box = AnimatedOpacity(
      duration: const Duration(milliseconds: 150),
      opacity: onPressed == null ? 0.5 : 1,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(18),
          boxShadow: AppShadows.brand,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            if (plus) ...<Widget>[
              const AppSvg(AppIcons.plusSmallWhite, box: 22),
              const SizedBox(width: 10),
            ],
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppText.large(color: AppColors.white),
              ),
            ),
          ],
        ),
      ),
    );
    return Semantics(
      button: true,
      label: label,
      excludeSemantics: true,
      child: onPressed == null || loading
          ? box
          : Pressable(onTap: onPressed!, child: box),
    );
  }
}

/// Day-list text for summaries: "Every day" or "Sat, Sun, Mon".
String daysLabel(BuildContext context, List<int> days) {
  final l10n = context.l10n;
  if (days.toSet().length == 7) return l10n.everyDay;
  final fmt = Fmt.of(context);
  return ScheduleModel.weekOrder
      .where(days.contains)
      .map(fmt.weekdayShort)
      .join(', ');
}

/// "Every day: alarm ON at 9:00 PM, OFF at 9:00 AM."
String scheduleSummary(BuildContext context, ScheduleModel s) {
  final l10n = context.l10n;
  final fmt = Fmt.of(context);
  final days = daysLabel(context, s.days);
  final on = fmt.minuteOfDay(s.onMinute);
  final off = fmt.minuteOfDay(s.offMinute);
  if (s.onEnabled && s.offEnabled) return l10n.summaryBoth(days, on, off);
  if (s.onEnabled) return l10n.summaryOnOnly(days, on);
  return l10n.summaryOffOnly(days, off);
}
