import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mss_app/core/base/base_view.dart';
import 'package:mss_app/core/data/models/schedule_model.dart';
import 'package:mss_app/core/di/locator.dart';
import 'package:mss_app/core/routing/routes.dart';
import 'package:mss_app/core/theme/app_assets.dart';
import 'package:mss_app/core/theme/app_colors.dart';
import 'package:mss_app/core/theme/app_shadows.dart';
import 'package:mss_app/core/theme/app_text.dart';
import 'package:mss_app/core/utils/extensions.dart';
import 'package:mss_app/core/utils/formatters.dart';
import 'package:mss_app/core/widgets/app_card.dart';
import 'package:mss_app/core/widgets/app_feedback.dart';
import 'package:mss_app/core/widgets/app_scaffold.dart';
import 'package:mss_app/core/widgets/app_svg.dart';
import 'package:mss_app/core/widgets/app_toggle.dart';
import 'package:mss_app/core/widgets/dashed_border.dart';
import 'package:mss_app/core/widgets/page_header.dart';
import 'package:mss_app/features/schedule/view/schedule_widgets.dart';
import 'package:mss_app/features/schedule/view_model/schedule_overview_view_model.dart';

/// Alarm schedule overview — normal, paused and empty
/// (Figma 4306:8323, 4306:9225, 4306:9346).
class ScheduleOverviewScreen extends StatelessWidget {
  const ScheduleOverviewScreen({super.key, required this.shopId});

  final String shopId;

  @override
  Widget build(BuildContext context) {
    return AppPage(
      child: BaseView<ScheduleOverviewViewModel>(
        create: (_) =>
            locator<ScheduleOverviewViewModel>(param1: shopId)..init(),
        builder: (context, vm, _) {
          final l10n = context.l10n;
          if (vm.isLoading && vm.shop == null) {
            return PageBody(
              children: <Widget>[
                CenteredHeader(title: l10n.alarmSchedule),
                const AppLoader(),
              ],
            );
          }
          if (vm.isEmpty) return _EmptyState(shopId: shopId);
          return _Overview(vm: vm);
        },
      ),
    );
  }
}

class _Overview extends StatelessWidget {
  const _Overview({required this.vm});

  final ScheduleOverviewViewModel vm;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final paused = !vm.useSchedule;
    final dim = paused ? 0.4 : 1.0;
    return PageBody(
      children: <Widget>[
        CenteredHeader(title: l10n.alarmSchedule),
        Column(
          children: <Widget>[
            _RightNowCard(vm: vm),
            if (paused) ...<Widget>[
              const SizedBox(height: 10),
              InfoBox(
                icon: AppIcons.infoBlue,
                tint: AppColors.blue,
                child: Text(l10n.pausedInfo, style: AppText.smallMedium()),
              ),
            ],
            const SizedBox(height: 10),
            Opacity(
              opacity: dim,
              child: SoftCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    Row(
                      children: <Widget>[
                        Text(l10n.yourDay, style: AppText.large()),
                        const Spacer(),
                        LegendDot(on: true, label: l10n.alarmOnLabel),
                        const SizedBox(width: 18),
                        LegendDot(on: false, label: l10n.alarmOffLabel),
                      ],
                    ),
                    const SizedBox(height: 12),
                    DayTimeline(segments: vm.daySegments),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
            Opacity(
              opacity: dim,
              child: Row(
                children: <Widget>[
                  Text(l10n.mySchedules, style: AppText.large()),
                  const Spacer(),
                  Text(
                    l10n.schedulesCount(vm.schedules.length),
                    style: AppText.smallMedium(color: AppColors.textSecondary),
                  ),
                ],
              ),
            ),
            for (final s in vm.schedules) ...<Widget>[
              const SizedBox(height: 10),
              Opacity(
                opacity: dim,
                child: _ScheduleCard(
                  schedule: s,
                  onToggle: (v) => vm.setActive(s, v),
                  onTap: () =>
                      context.push(Routes.scheduleEdit(vm.shopId, s.id)),
                ),
              ),
            ],
            const SizedBox(height: 10),
            Pressable(
              onTap: () => context.push(Routes.scheduleNew(vm.shopId)),
              child: CustomPaint(
                foregroundPainter: const DashedRRectPainter(
                  color: AppColors.primary,
                  strokeWidth: 1.2,
                  radius: 22,
                ),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  decoration: BoxDecoration(
                    color: const Color(0x99FFFFFF),
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      const AppSvg(AppIcons.addCircleRed, box: 22),
                      const SizedBox(width: 8),
                      Text(
                        l10n.addSchedule,
                        style: AppText.regularMedium(color: AppColors.primary),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _RightNowCard extends StatelessWidget {
  const _RightNowCard({required this.vm});

  final ScheduleOverviewViewModel vm;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final fmt = Fmt.of(context);
    final paused = !vm.useSchedule;
    final next = vm.nextEvent;
    final String detail;
    if (paused) {
      detail = l10n.pausedByHand;
    } else if (next == null) {
      detail = l10n.noUpcomingChange;
    } else {
      final left = fmt.duration(next.at.difference(vm.now));
      final time = fmt.time(next.at);
      detail = next.on
          ? l10n.turnsOnIn(time, left)
          : l10n.turnsOffIn(time, left);
    }
    return SoftCard(
      child: Column(
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      l10n.rightNow,
                      style: AppText.smallMedium(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Row(
                      children: <Widget>[
                        vm.alarmOn
                            ? const AppSvg(AppIcons.dotGreen10)
                            : Container(
                                width: 10,
                                height: 10,
                                decoration: const BoxDecoration(
                                  color: AppColors.textSecondary,
                                  shape: BoxShape.circle,
                                ),
                              ),
                        const SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            vm.alarmOn ? l10n.alarmIsOn : l10n.alarmIsOff,
                            style: AppText.xLarge(),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      detail,
                      style: AppText.smallMedium(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              IconTile(
                size: 52,
                radius: 16,
                color: paused
                    ? AppColors.cardBackground
                    : AppColors.tint(AppColors.green),
                child: AppSvg(
                  paused
                      ? AppIcons.shieldCheckGrey26
                      : AppIcons.shieldCheckGreen26,
                  box: 26,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          const SizedBox(
            height: 1,
            width: double.infinity,
            child: ColoredBox(color: Color(0xFFEDEDF0)),
          ),
          const SizedBox(height: 14),
          Row(
            children: <Widget>[
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(l10n.useSchedule, style: AppText.regularMedium()),
                    Text(
                      paused ? l10n.useSchedulePaused : l10n.useScheduleOn,
                      style: AppText.smallMedium(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              AppToggle(
                value: vm.useSchedule,
                onChanged: vm.setUseSchedule,
                semanticLabel: l10n.useSchedule,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ScheduleCard extends StatelessWidget {
  const _ScheduleCard({
    required this.schedule,
    required this.onToggle,
    required this.onTap,
  });

  final ScheduleModel schedule;
  final ValueChanged<bool> onToggle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SoftCard(
      onTap: onTap,
      child: Column(
        children: <Widget>[
          Row(
            children: <Widget>[
              IconTile(
                size: 40,
                radius: 12,
                color: AppColors.tint(AppColors.purple),
                child: const AppSvg(
                  AppIcons.calendarPurple20,
                  box: 20,
                  alignment: Alignment(0, 0.01),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(schedule.name, style: AppText.regularMedium()),
                    Text(
                      daysLabel(context, schedule.days),
                      style: AppText.smallMedium(
                        color: AppColors.textSecondary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              AppToggle(value: schedule.enabled, onChanged: onToggle),
            ],
          ),
          const SizedBox(height: 10),
          OnOffTimes(schedule: schedule),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.shopId});

  final String shopId;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final example = ScheduleModel(
      id: 'example',
      shopId: shopId,
      name: '',
      onEnabled: true,
      onMinute: 21 * 60,
      offEnabled: true,
      offMinute: 9 * 60,
      days: const <int>[1, 2, 3, 4, 5, 6, 7],
      enabled: true,
      createdAt: DateTime(2000),
    );
    return PageBody(
      children: <Widget>[
        CenteredHeader(title: l10n.alarmSchedule),
        SizedBox(
          height: 170,
          child: LayoutBuilder(
            builder: (context, c) {
              final cx = c.maxWidth / 2;
              return Stack(
                clipBehavior: Clip.none,
                children: <Widget>[
                  Positioned(
                    left: cx - 85,
                    top: 0,
                    child: Image.asset(
                      AppImages.emptyRing170,
                      width: 170,
                      height: 170,
                    ),
                  ),
                  Positioned(
                    left: cx - 62,
                    top: 23,
                    child: Image.asset(
                      AppImages.emptyRing124,
                      width: 124,
                      height: 124,
                    ),
                  ),
                  Positioned(
                    left: cx - 44,
                    top: 41,
                    child: Container(
                      width: 88,
                      height: 88,
                      alignment: Alignment.center,
                      decoration: const BoxDecoration(
                        color: AppColors.white,
                        shape: BoxShape.circle,
                        boxShadow: AppShadows.card,
                      ),
                      child: const AppSvg(AppIcons.clockRed44, box: 44),
                    ),
                  ),
                  Positioned(
                    left: cx - 130,
                    top: 26,
                    child: IconTile(
                      size: 40,
                      radius: 14,
                      color: AppColors.tint(AppColors.green),
                      child: const AppSvg(AppIcons.shieldGreen20, box: 20),
                    ),
                  ),
                  Positioned(
                    left: cx + 90,
                    top: 100,
                    child: IconTile(
                      size: 40,
                      radius: 14,
                      color: AppColors.tint(AppColors.orange),
                      child: const AppSvg(AppIcons.bellOrange20, box: 20),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
        Text(
          l10n.noScheduleTitle,
          textAlign: TextAlign.center,
          style: AppText.xLarge().copyWith(height: 30 / 24),
        ),
        Column(
          children: <Widget>[
            Text(
              l10n.noScheduleBody,
              textAlign: TextAlign.center,
              style: AppText.regularMedium(color: AppColors.textSecondary),
            ),
            const SizedBox(height: 16),
            BanglaHint((bn) => bn.noScheduleHint, textAlign: TextAlign.center),
          ],
        ),
        CustomPaint(
          foregroundPainter: const DashedRRectPainter(
            color: Color(0xFFD1D1DB),
            strokeWidth: 1.5,
            radius: 20,
          ),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: const Color(0x8CFFFFFF),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  l10n.example,
                  style: AppText.smallMedium(color: AppColors.textSecondary),
                ),
                const SizedBox(height: 10),
                OnOffTimes(
                  schedule: example,
                  tiles: true,
                  background: const Color(0x00000000),
                  padding: EdgeInsets.zero,
                ),
              ],
            ),
          ),
        ),
        ScheduleButton(
          label: l10n.createFirstSchedule,
          plus: true,
          onPressed: () => context.push(Routes.scheduleHow(shopId)),
        ),
      ],
    );
  }
}
