import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mss_app/core/base/base_view.dart';
import 'package:mss_app/core/data/models/activity_model.dart';
import 'package:mss_app/core/di/locator.dart';
import 'package:mss_app/core/localization/l10n/app_localizations.dart';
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
import 'package:mss_app/core/widgets/app_svg.dart';
import 'package:mss_app/features/activity/view_model/activity_view_model.dart';

/// Activity tab (Figma 366:2892).
class ActivityScreen extends StatelessWidget {
  const ActivityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView<ActivityViewModel>(
      create: (_) => locator<ActivityViewModel>()..init(),
      builder: (context, vm, _) {
        final l10n = context.l10n;
        final groups = vm.grouped;
        final body = <Widget>[];

        if (vm.isLoading) {
          body.add(const AppLoader());
        } else if (vm.hasError) {
          final e = vm.error;
          body.add(
            AppErrorView(
              message: e is ApiException
                  ? e.localizedMessage(l10n)
                  : l10n.errorUnknown,
              retryLabel: l10n.retry,
              onRetry: vm.load,
            ),
          );
        } else if (groups.isEmpty) {
          body.add(EmptyCard(title: l10n.noActivity));
        } else {
          var first = true;
          for (final entry in groups.entries) {
            if (!first) body.add(const SizedBox(height: 16));
            first = false;
            body
              ..add(
                Text(
                  switch (entry.key) {
                    ActivityGroup.today => l10n.today,
                    ActivityGroup.yesterday => l10n.yesterday,
                    ActivityGroup.earlier => l10n.earlier,
                  },
                  style: AppText.regularMedium(color: AppColors.textSecondary),
                ),
              )
              ..add(const SizedBox(height: 10));
            for (var i = 0; i < entry.value.length; i++) {
              if (i > 0) body.add(const SizedBox(height: 10));
              final item = entry.value[i];
              body.add(
                _ActivityCard(
                  item: item,
                  now: vm.now,
                  onTap: () => _open(context, vm, item),
                ),
              );
            }
          }
        }

        return SafeArea(
          bottom: false,
          child: RefreshIndicator(
            color: AppColors.primary,
            onRefresh: vm.refresh,
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
              physics: const AlwaysScrollableScrollPhysics(
                parent: BouncingScrollPhysics(),
              ),
              children: <Widget>[
                Text(l10n.navActivity, style: AppText.xLarge()),
                Text(l10n.activitySubtitle, style: AppText.regular()),
                const SizedBox(height: 16),
                _Filters(vm: vm),
                const SizedBox(height: 16),
                ...body,
              ],
            ),
          ),
        );
      },
    );
  }

  void _open(BuildContext context, ActivityViewModel vm, ActivityModel item) {
    vm.markRead(item);
    if (item.type == ActivityType.paymentDue) {
      context.push(Routes.billingPay);
    } else if (item.type == ActivityType.paymentReceived) {
      context.push(Routes.billing);
    }
  }
}

class _Filters extends StatelessWidget {
  const _Filters({required this.vm});

  final ActivityViewModel vm;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final labels = <ActivityFilter, String>{
      ActivityFilter.all: l10n.filterAll,
      ActivityFilter.alerts: l10n.filterAlerts,
      ActivityFilter.billing: l10n.filterBilling,
      ActivityFilter.devices: l10n.filterDevices,
    };
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      clipBehavior: Clip.none,
      child: Row(
        children: <Widget>[
          for (final f in ActivityFilter.values) ...<Widget>[
            if (f != ActivityFilter.all) const SizedBox(width: 10),
            _Chip(
              label: labels[f]!,
              selected: vm.filter == f,
              onTap: () => vm.setFilter(f),
            ),
          ],
        ],
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      selected: selected,
      button: true,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: selected ? AppColors.primary : AppColors.white,
            borderRadius: BorderRadius.circular(100),
            boxShadow: selected ? null : AppShadows.card,
          ),
          child: Text(
            label,
            style: AppText.smallMedium(
              color: selected ? AppColors.white : AppColors.textSecondary,
            ),
          ),
        ),
      ),
    );
  }
}

class _ActivityCard extends StatelessWidget {
  const _ActivityCard({
    required this.item,
    required this.now,
    required this.onTap,
  });

  final ActivityModel item;
  final DateTime now;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final fmt = Fmt.of(context);
    final (String icon, Color tile, Alignment align) = switch (item.type) {
      ActivityType.paymentDue => (
        AppIcons.walletOrange,
        AppColors.tint(AppColors.orange),
        IconAlign.wallet,
      ),
      ActivityType.alarmTriggered => (
        AppIcons.sirenRed,
        AppColors.tint(AppColors.primary),
        Alignment.center,
      ),
      ActivityType.alertsOff || ActivityType.alertsOn => (
        AppIcons.bellOff,
        AppColors.cardBackground,
        Alignment.center,
      ),
      ActivityType.paymentReceived => (
        AppIcons.checkCircleGreen,
        AppColors.tint(AppColors.green),
        Alignment.center,
      ),
      ActivityType.deviceOnline || ActivityType.deviceAdded => (
        AppIcons.routerGreen,
        AppColors.tint(AppColors.green),
        IconAlign.router,
      ),
    };
    final (title, body) = _texts(l10n, fmt);

    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.all(14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          IconTile(
            size: 46,
            radius: 15,
            color: tile,
            child: AppSvg(icon, box: 24, alignment: align),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        title,
                        style: AppText.medium(),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      fmt.feedTime(item.createdAt, now),
                      style: AppText.small(),
                    ),
                    if (!item.read) ...<Widget>[
                      const SizedBox(width: 6),
                      const AppSvg(AppIcons.dotRed),
                    ],
                  ],
                ),
                const SizedBox(height: 2),
                Text(body, style: AppText.small()),
                if (item.type == ActivityType.paymentDue &&
                    !item.read) ...<Widget>[
                  const SizedBox(height: 2),
                  Text(
                    l10n.payNow,
                    style: AppText.smallMedium(color: AppColors.primary),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  (String, String) _texts(AppLocalizations l10n, Fmt fmt) {
    final shop = item.shopName ?? '';
    return switch (item.type) {
      ActivityType.paymentDue => (
        l10n.actPaymentDueTitle,
        l10n.actPaymentDueBody(
          Fmt.taka(item.amount ?? 0),
          item.devices ?? 0,
          fmt.dayMonth(item.dueDate ?? item.createdAt),
        ),
      ),
      ActivityType.alarmTriggered => (
        l10n.actAlarmTitle,
        l10n.actAlarmBody(shop),
      ),
      ActivityType.alertsOff => (
        l10n.actAlertsOffTitle,
        l10n.actAlertsOffBody(shop),
      ),
      ActivityType.alertsOn => (
        l10n.actAlertsOnTitle,
        l10n.actAlertsOnBody(shop),
      ),
      ActivityType.paymentReceived => (
        l10n.actPaymentReceivedTitle,
        l10n.actPaymentReceivedBody(
          Fmt.taka(item.amount ?? 0),
          item.method == null ? '' : fmt.method(item.method!),
          fmt.monthYearShort(item.month ?? item.createdAt),
        ),
      ),
      ActivityType.deviceOnline => (
        l10n.actDeviceOnlineTitle,
        l10n.actDeviceOnlineBody(shop),
      ),
      ActivityType.deviceAdded => (
        l10n.actDeviceAddedTitle,
        l10n.actDeviceAddedBody(shop),
      ),
    };
  }
}
