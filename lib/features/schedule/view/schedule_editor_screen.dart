import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mss_app/core/base/base_view.dart';
import 'package:mss_app/core/data/models/schedule_model.dart';
import 'package:mss_app/core/di/locator.dart';
import 'package:mss_app/core/network/api_exception.dart';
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
import 'package:mss_app/core/widgets/page_header.dart';
import 'package:mss_app/features/schedule/view/schedule_widgets.dart';
import 'package:mss_app/features/schedule/view/time_picker_sheet.dart';
import 'package:mss_app/features/schedule/view_model/schedule_editor_view_model.dart';

/// New / edit schedule (Figma 4306:8569) with the time sheet and the
/// daytime-OFF warning (4306:8662, 4306:9420, 4306:8825).
class ScheduleEditorScreen extends StatelessWidget {
  const ScheduleEditorScreen({
    super.key,
    required this.shopId,
    this.scheduleId,
  });

  final String shopId;
  final String? scheduleId;

  Future<void> _pickTime(
    BuildContext context,
    ScheduleEditorViewModel vm, {
    required bool on,
  }) async {
    final m = await pickAlarmTime(
      context,
      on: on,
      initialMinute: on ? vm.onMinute : vm.offMinute,
    );
    if (m == null) return;
    on ? vm.setOnMinute(m) : vm.setOffMinute(m);
  }

  Future<void> _save(BuildContext context, ScheduleEditorViewModel vm) async {
    final l10n = context.l10n;
    if (!vm.canSave) {
      showAppSnack(context, l10n.chooseDayAndTime, error: true);
      return;
    }
    if (vm.offWindowMinutes > 0) {
      final ok = await _confirmOffWindow(context, vm.draft);
      if (!ok || !context.mounted) return;
    }
    final saved = await vm.save();
    if (!context.mounted) return;
    if (saved != null) {
      context.pushReplacement(Routes.scheduleSaved(shopId, saved.id));
    } else if (vm.hasError) {
      final e = vm.error;
      showAppSnack(
        context,
        e is ApiException ? e.localizedMessage(l10n) : l10n.errorUnknown,
        error: true,
      );
    }
  }

  Future<void> _delete(BuildContext context, ScheduleEditorViewModel vm) async {
    final l10n = context.l10n;
    final ok = await confirmSheet(
      context,
      title: l10n.deleteSchedule,
      body: l10n.deleteScheduleBody,
      confirmLabel: l10n.deleteSchedule,
      cancelLabel: l10n.cancel,
    );
    if (!ok || !context.mounted) return;
    if (await vm.delete() && context.mounted) context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AppPage(
      child: BaseView<ScheduleEditorViewModel>(
        create: (_) => locator<ScheduleEditorViewModel>(
          param1: shopId,
          param2: (scheduleId, l10n.nightGuard),
        ),
        builder: (context, vm, _) {
          final fmt = Fmt.of(context);
          final initials = l10n.dayInitials.split(' ');
          return PageBody(
            children: <Widget>[
              CenteredHeader(
                title: vm.isEditing ? l10n.editSchedule : l10n.newSchedule,
              ),
              _ActionCard(
                on: true,
                enabled: vm.onEnabled,
                time: fmt.minuteOfDay(vm.onMinute),
                onToggle: vm.setOnEnabled,
                onChange: () => _pickTime(context, vm, on: true),
              ),
              _ActionCard(
                on: false,
                enabled: vm.offEnabled,
                time: fmt.minuteOfDay(vm.offMinute),
                onToggle: vm.setOffEnabled,
                onChange: () => _pickTime(context, vm, on: false),
              ),
              SoftCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(l10n.repeatOn, style: AppText.regularMedium()),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        for (var i = 0; i < 7; i++)
                          _DayDot(
                            label: initials.length == 7 ? initials[i] : '',
                            semantic: fmt.weekdayShort(
                              ScheduleModel.weekOrder[i],
                            ),
                            selected: vm.days.contains(
                              ScheduleModel.weekOrder[i],
                            ),
                            onTap: () =>
                                vm.toggleDay(ScheduleModel.weekOrder[i]),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
              if (vm.canSave)
                InfoBox(
                  icon: AppIcons.checkCircleGreen22,
                  tint: AppColors.green,
                  child: Text(
                    scheduleSummary(context, vm.draft),
                    style: AppText.smallMedium(),
                  ),
                ),
              ScheduleButton(
                label: l10n.saveSchedule,
                loading: vm.isLoading,
                onPressed: vm.canSave ? () => _save(context, vm) : null,
              ),
              if (vm.isEditing)
                Center(
                  child: GestureDetector(
                    onTap: () => _delete(context, vm),
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: Text(
                        l10n.deleteSchedule,
                        style: AppText.regularMedium(color: AppColors.primary),
                      ),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _ActionCard extends StatelessWidget {
  const _ActionCard({
    required this.on,
    required this.enabled,
    required this.time,
    required this.onToggle,
    required this.onChange,
  });

  final bool on;
  final bool enabled;
  final String time;
  final ValueChanged<bool> onToggle;
  final VoidCallback onChange;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return SoftCard(
      child: Column(
        children: <Widget>[
          Row(
            children: <Widget>[
              IconTile(
                size: 48,
                radius: 16,
                color: AppColors.tint(on ? AppColors.green : AppColors.orange),
                child: AppSvg(
                  on ? AppIcons.shieldGreen24 : AppIcons.bellOrange24,
                  box: 24,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      on ? l10n.alarmOnLabel : l10n.alarmOffLabel,
                      style: AppText.large(),
                    ),
                    Text(
                      on ? l10n.turnOnAt : l10n.turnOffAt,
                      style: AppText.smallMedium(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              AppToggle(value: enabled, onChanged: onToggle),
            ],
          ),
          const SizedBox(height: 12),
          AnimatedOpacity(
            duration: const Duration(milliseconds: 150),
            opacity: enabled ? 1 : 0.4,
            child: Pressable(
              onTap: enabled ? onChange : () {},
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: AppColors.cardBackground,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: <Widget>[
                    AppSvg(
                      on ? AppIcons.clockGreen22 : AppIcons.clockOrange22,
                      box: 22,
                    ),
                    const SizedBox(width: 10),
                    Text(time, style: AppText.xLarge()),
                    const Spacer(),
                    Text(
                      l10n.change,
                      style: AppText.smallMedium(color: AppColors.primary),
                    ),
                    const SizedBox(width: 10),
                    const AppSvg(AppIcons.chevronRed18, box: 18),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DayDot extends StatelessWidget {
  const _DayDot({
    required this.label,
    required this.semantic,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final String semantic;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: semantic,
      selected: selected,
      button: true,
      excludeSemantics: true,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          width: 40,
          height: 40,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected ? AppColors.primary : AppColors.red50,
            shape: BoxShape.circle,
          ),
          child: Text(
            label,
            style: AppText.regularMedium(
              color: selected ? AppColors.white : AppColors.textSecondary,
            ),
          ),
        ),
      ),
    );
  }
}

/// "Alarm will be OFF in the daytime" confirmation (Figma 4306:8919).
Future<bool> _confirmOffWindow(
  BuildContext context,
  ScheduleModel draft,
) async {
  final l10n = context.l10n;
  final fmt = Fmt.of(context);
  final from = fmt.minuteOfDay(draft.offMinute);
  final to = fmt.minuteOfDay(draft.onMinute);
  final result = await showDialog<bool>(
    context: context,
    barrierColor: const Color(0x80000000),
    builder: (ctx) => Dialog(
      backgroundColor: const Color(0x00000000),
      surfaceTintColor: const Color(0x00000000),
      elevation: 0,
      insetPadding: const EdgeInsets.symmetric(horizontal: 30),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(28),
          boxShadow: AppShadows.modal,
        ),
        padding: const EdgeInsets.fromLTRB(22, 26, 22, 22),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            IconTile(
              size: 64,
              radius: 20,
              color: AppColors.tint(AppColors.orange),
              child: const AppSvg(AppIcons.bellOrange32, box: 32),
            ),
            const SizedBox(height: 12),
            Text(
              l10n.offDaytimeTitle,
              textAlign: TextAlign.center,
              style: AppText.xLarge(),
            ),
            const SizedBox(height: 12),
            Text(
              l10n.offWindowBody(from, to),
              textAlign: TextAlign.center,
              style: AppText.regularMedium(color: AppColors.textSecondary),
            ),
            const SizedBox(height: 12),
            BanglaHint((bn) {
              return bn.offWindowBody(
                Fmt.banglaTime(draft.offMinute),
                Fmt.banglaTime(draft.onMinute),
              );
            }, textAlign: TextAlign.center),
            const SizedBox(height: 12),
            DayTimeline(
              segments: ScheduleMath.daySegments(<ScheduleModel>[draft]),
            ),
            const SizedBox(height: 18),
            Row(
              children: <Widget>[
                Expanded(
                  child: Pressable(
                    onTap: () => Navigator.of(ctx).pop(false),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: const Color(0xFFE0E0E5),
                          width: 1.5,
                        ),
                      ),
                      child: Text(l10n.goBack, style: AppText.large()),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Pressable(
                    onTap: () => Navigator.of(ctx).pop(true),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: AppShadows.brand,
                      ),
                      child: Text(
                        l10n.yesSave,
                        style: AppText.large(color: AppColors.white),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );
  return result ?? false;
}
