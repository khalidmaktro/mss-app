import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mss_app/core/data/models/schedule_model.dart';
import 'package:mss_app/core/data/repositories/schedule_repository.dart';
import 'package:mss_app/core/di/locator.dart';
import 'package:mss_app/core/routing/routes.dart';
import 'package:mss_app/core/theme/app_assets.dart';
import 'package:mss_app/core/theme/app_colors.dart';
import 'package:mss_app/core/theme/app_text.dart';
import 'package:mss_app/core/utils/extensions.dart';
import 'package:mss_app/core/utils/formatters.dart';
import 'package:mss_app/core/widgets/app_card.dart';
import 'package:mss_app/core/widgets/app_scaffold.dart';
import 'package:mss_app/core/widgets/app_svg.dart';
import 'package:mss_app/features/schedule/view/schedule_widgets.dart';

/// Schedule saved confirmation (Figma 4306:8945).
class ScheduleSavedScreen extends StatelessWidget {
  const ScheduleSavedScreen({
    super.key,
    required this.shopId,
    required this.scheduleId,
  });

  final String shopId;
  final String scheduleId;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final fmt = Fmt.of(context);
    final repo = locator<ScheduleRepository>();
    final list = repo.cachedSchedules(shopId);
    final schedule = list.where((s) => s.id == scheduleId).firstOrNull;
    final now = repo.now();
    final next = schedule == null
        ? null
        : ScheduleMath.nextEvent(<ScheduleModel>[schedule], now);

    String dayWord(DateTime d) {
      final today = DateTime(now.year, now.month, now.day);
      final day = DateTime(d.year, d.month, d.day);
      final diff = day.difference(today).inDays;
      if (diff == 0) return l10n.todayLower;
      if (diff == 1) return l10n.tomorrowLower;
      return fmt.weekdayShort(d.weekday);
    }

    void done() => context.go(Routes.schedule(shopId));

    return AppPage(
      child: PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) done();
        },
        child: PageBody(
          gap: 18,
          padding: const EdgeInsets.fromLTRB(20, 72, 20, 24),
          children: <Widget>[
            const Center(child: AppSvg(AppIcons.successCheck120)),
            Text(
              l10n.scheduleSaved,
              textAlign: TextAlign.center,
              style: AppText.xLarge().copyWith(fontSize: 26, height: 32 / 26),
            ),
            Text(
              schedule == null || schedule.everyDay
                  ? l10n.worksEveryDay
                  : l10n.worksOnDays,
              textAlign: TextAlign.center,
              style: AppText.regularMedium(color: AppColors.textSecondary),
            ),
            if (schedule != null)
              SoftCard(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 18,
                ),
                child: Column(
                  children: <Widget>[
                    if (schedule.onEnabled)
                      _Row(
                        on: true,
                        title: l10n.alarmOnLabel,
                        subtitle: l10n.everyNightGuarded,
                        time: fmt.minuteOfDay(schedule.onMinute),
                      ),
                    if (schedule.onEnabled && schedule.offEnabled)
                      const SizedBox(height: 14),
                    if (schedule.offEnabled)
                      _Row(
                        on: false,
                        title: l10n.alarmOffLabel,
                        subtitle: l10n.everyMorningQuiet,
                        time: fmt.minuteOfDay(schedule.offMinute),
                      ),
                    const SizedBox(height: 14),
                    DayTimeline(
                      segments: ScheduleMath.daySegments(<ScheduleModel>[
                        schedule,
                      ]),
                    ),
                  ],
                ),
              ),
            if (next != null)
              InfoBox(
                icon: AppIcons.clockBlue22,
                tint: AppColors.blue,
                child: Text(
                  l10n.nextSwitch(
                    next.on ? l10n.stateOn : l10n.stateOff,
                    dayWord(next.at),
                    fmt.time(next.at),
                  ),
                  style: AppText.smallMedium(),
                ),
              ),
            ScheduleButton(label: l10n.done, onPressed: done),
          ],
        ),
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({
    required this.on,
    required this.title,
    required this.subtitle,
    required this.time,
  });

  final bool on;
  final String title;
  final String subtitle;
  final String time;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        IconTile(
          size: 44,
          radius: 14,
          color: AppColors.tint(on ? AppColors.green : AppColors.orange),
          child: AppSvg(
            on ? AppIcons.shieldGreen22 : AppIcons.bellOrange22,
            box: 22,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(title, style: AppText.regularMedium()),
              Text(
                subtitle,
                style: AppText.smallMedium(color: AppColors.textSecondary),
              ),
            ],
          ),
        ),
        Text(time, style: AppText.large()),
      ],
    );
  }
}
