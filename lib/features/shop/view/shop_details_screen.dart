import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mss_app/core/base/base_view.dart';
import 'package:mss_app/core/data/models/shop_model.dart';
import 'package:mss_app/core/di/locator.dart';
import 'package:mss_app/core/routing/routes.dart';
import 'package:mss_app/core/theme/app_assets.dart';
import 'package:mss_app/core/theme/app_colors.dart';
import 'package:mss_app/core/theme/app_shadows.dart';
import 'package:mss_app/core/theme/app_text.dart';
import 'package:mss_app/core/utils/extensions.dart';
import 'package:mss_app/core/utils/formatters.dart';
import 'package:mss_app/core/widgets/app_buttons.dart';
import 'package:mss_app/core/widgets/app_card.dart';
import 'package:mss_app/core/widgets/app_feedback.dart';
import 'package:mss_app/core/widgets/app_scaffold.dart';
import 'package:mss_app/core/widgets/app_svg.dart';
import 'package:mss_app/core/widgets/app_toggle.dart';
import 'package:mss_app/core/widgets/page_header.dart';
import 'package:mss_app/features/billing/view/payment_sheet.dart';
import 'package:mss_app/features/home/view/widgets/billing_banners.dart';
import 'package:mss_app/features/shop/view_model/shop_details_view_model.dart';

/// Shop Details — normal and locked (Figma 366:2768, 366:3163).
class ShopDetailsScreen extends StatelessWidget {
  const ShopDetailsScreen({super.key, required this.shopId});

  final String shopId;

  @override
  Widget build(BuildContext context) {
    return AppPage(
      child: BaseView<ShopDetailsViewModel>(
        create: (_) => locator<ShopDetailsViewModel>(param1: shopId)..init(),
        builder: (context, vm, _) {
          final l10n = context.l10n;
          final shop = vm.shop;
          if (shop == null) {
            return PageBody(
              children: <Widget>[
                CenteredHeader(title: l10n.myShops),
                if (vm.hasError) EmptyCard(title: l10n.shopNotFound),
              ],
            );
          }
          final bill = vm.openBill;
          final locked = vm.isLocked;
          final l10nOff = l10n.shopOff;
          return PageBody(
            // Figma: 24 between sections, 16 on the paused layout.
            gap: locked ? 16 : 24,
            children: <Widget>[
              CenteredHeader(
                title: shop.name,
                subtitle: shop.simNumber,
                trailing: CircleIconButton(
                  semanticLabel: l10n.shopSettings,
                  onTap: () => context.push(Routes.shopSettings(shop.id)),
                  icon: const AppSvg(AppIcons.settings, box: 24),
                  // icon: Image.asset(
                  //   AppIcons.editSquare,
                  //   width: 22,
                  //   height: 22,
                  //   filterQuality: FilterQuality.high,
                  // ),
                ),
              ),
              if (locked)
                _ShopOffBanner(
                  amount: shop.dueAmount,
                  paying: vm.paying,
                  onPay: () => _payThisShop(context, vm, shop),
                )
              else if (bill != null)
                PaymentDueBanner(
                  bill: bill,
                  amountInRed: true,
                  onPay: () => context.push(Routes.billingPay),
                ),
              Opacity(
                opacity: locked ? 0.5 : 1,
                child: IgnorePointer(
                  ignoring: locked,
                  child: Row(
                    children: <Widget>[
                      Expanded(
                        child: _ControlCard(
                          icon: AppIcons.powerGreen24,
                          tint: AppColors.green,
                          title: l10n.device,
                          subtitle: locked
                              ? l10nOff
                              : (shop.deviceActive
                                    ? l10n.active
                                    : l10n.inactive),
                          value: !locked && shop.deviceActive,
                          onChanged: vm.setDeviceActive,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _ControlCard(
                          icon: AppIcons.sirenPurple,
                          tint: AppColors.purple,
                          title: l10n.alarm,
                          subtitle: locked
                              ? l10nOff
                              : (shop.alarmOn ? l10n.on : l10n.off),
                          value: !locked && shop.alarmOn,
                          onChanged: vm.setAlarm,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Opacity(
                opacity: locked ? 0.5 : 1,
                child: IgnorePointer(
                  ignoring: locked,
                  child: _ScheduleEntryCard(vm: vm, locked: locked),
                ),
              ),
              Opacity(
                opacity: locked ? 0.5 : 1,
                child: _StatusCard(shop: shop, locked: locked),
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _payThisShop(
    BuildContext context,
    ShopDetailsViewModel vm,
    ShopModel shop,
  ) async {
    final l10n = context.l10n;
    final method = await pickPaymentMethod(context, shop.dueAmount);
    if (method == null || !context.mounted) return;
    final err = await vm.payThisShop(method);
    if (!context.mounted) return;
    showAppSnack(
      context,
      err == null ? l10n.shopTurnedOn(shop.name) : err.localizedMessage(l10n),
      error: err != null,
    );
  }
}

/// Red "This shop is off now" banner (Figma 4306:7114).
class _ShopOffBanner extends StatelessWidget {
  const _ShopOffBanner({
    required this.amount,
    required this.paying,
    required this.onPay,
  });

  final int amount;
  final bool paying;
  final VoidCallback onPay;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final taka = Fmt.taka(amount);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(22),
        boxShadow: const <BoxShadow>[
          BoxShadow(
            color: Color(0x4DD9174D),
            offset: Offset(0, 8),
            blurRadius: 24,
          ),
        ],
      ),
      child: Column(
        children: <Widget>[
          Row(
            children: <Widget>[
              Container(
                width: 44,
                height: 44,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: Color(0x33FFFFFF),
                  shape: BoxShape.circle,
                ),
                child: const AppSvg(
                  AppIcons.powerWhite,
                  box: 24,
                  alignment: Alignment(0, -0.042),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      l10n.shopOffTitle,
                      style: AppText.mediumSemiBold(color: AppColors.white),
                    ),
                    const SizedBox(height: 2),
                    Opacity(
                      opacity: 0.9,
                      child: Text(
                        l10n.shopOffBody(taka),
                        style: AppText.smallMedium(color: AppColors.white),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          AppButton(
            label: l10n.payAndTurnOn(taka),
            onPressed: onPay,
            loading: paying,
            style: AppButtonStyle.white,
            height: 44,
            radius: 22,
            shadow: const <BoxShadow>[],
            textStyle: AppText.regularSemiBold(),
          ),
        ],
      ),
    );
  }
}

/// "Alarm schedule · ON 9:00 PM · OFF 9:00 AM · On ›" (Figma 4306:6753).
class _ScheduleEntryCard extends StatelessWidget {
  const _ScheduleEntryCard({required this.vm, required this.locked});

  final ShopDetailsViewModel vm;
  final bool locked;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final fmt = Fmt.of(context);
    final s = vm.primarySchedule;
    final subtitle = s == null
        ? l10n.scheduleNotSet
        : s.onEnabled && s.offEnabled
        ? l10n.scheduleShort(
            fmt.minuteOfDay(s.onMinute),
            fmt.minuteOfDay(s.offMinute),
          )
        : s.onEnabled
        ? l10n.scheduleOnOnly(fmt.minuteOfDay(s.onMinute))
        : l10n.scheduleOffOnly(fmt.minuteOfDay(s.offMinute));
    final (String chip, Color chipColor, Color chipBg) = locked
        ? (l10n.chipAuto, AppColors.green, AppColors.tint(AppColors.green))
        : s == null
        ? (l10n.chipNew, AppColors.primary, AppColors.tint(AppColors.primary))
        : vm.scheduleOn
        ? (l10n.chipOn, AppColors.green, AppColors.tint(AppColors.green))
        : (l10n.chipOff, AppColors.textSecondary, AppColors.cardBackground);
    return AppCard(
      radius: 24,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      shadow: AppShadows.soft,
      onTap: () => context.push(Routes.schedule(vm.shopId)),
      child: Row(
        children: <Widget>[
          IconTile(
            size: 48,
            radius: 16,
            color: AppColors.tint(AppColors.purple),
            child: const AppSvg(AppIcons.schedulePurple, box: 24),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(l10n.alarmSchedule, style: AppText.large(), maxLines: 1),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: AppText.smallMedium(color: AppColors.textSecondary),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          StatusPill(
            label: chip,
            textColor: chipColor,
            background: chipBg,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          ),
          const SizedBox(width: 12),
          const AppSvg(AppIcons.chevronRight18, box: 18),
        ],
      ),
    );
  }
}

class _ControlCard extends StatelessWidget {
  const _ControlCard({
    required this.icon,
    required this.tint,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  final String icon;
  final Color tint;
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      radius: 26,
      onTap: () => onChanged(!value),
      child: SizedBox(
        height: 116,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            IconTile(
              size: 48,
              radius: 16,
              color: AppColors.tint(tint),
              child: AppSvg(icon, box: 24),
            ),
            Row(
              children: <Widget>[
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(title, style: AppText.medium(), maxLines: 1),
                      Text(
                        subtitle,
                        style: AppText.smallMedium(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                AppToggle(
                  value: value,
                  onChanged: onChanged,
                  size: AppToggleSize.large,
                  semanticLabel: title,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusCard extends StatelessWidget {
  const _StatusCard({required this.shop, this.locked = false});

  final ShopModel shop;
  final bool locked;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final fmt = Fmt.of(context);
    final cells = <Widget>[
      _InfoCell(
        icon: AppIcons.powerGreen20,
        tint: AppColors.green,
        label: l10n.device,
        value: locked
            ? l10n.shopOff
            : (shop.deviceActive ? l10n.active : l10n.inactive),
      ),
      _InfoCell(
        icon: AppIcons.sirenOrange,
        tint: AppColors.orange,
        label: l10n.alarm,
        value: locked ? l10n.shopOff : (shop.alarmOn ? l10n.on : l10n.off),
      ),
      _InfoCell(
        icon: AppIcons.phoneBlue,
        tint: AppColors.blue,
        label: l10n.simNumber,
        value: shop.simNumber,
      ),
      _InfoCell(
        icon: AppIcons.clockPurple,
        tint: AppColors.purple,
        label: l10n.lastSeen,
        value: fmt.monthDayTime(shop.lastSeenAt),
      ),
    ];
    return AppCard(
      radius: 24,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(child: Text(l10n.status, style: AppText.medium())),
              OnlinePill(online: shop.online && shop.deviceActive),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: <Widget>[
              Expanded(child: cells[0]),
              const SizedBox(width: 12),
              Expanded(child: cells[1]),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: <Widget>[
              Expanded(child: cells[2]),
              const SizedBox(width: 12),
              Expanded(child: cells[3]),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: <Widget>[
              const AppSvg(
                AppIcons.calendar,
                box: 18,
                alignment: IconAlign.calendar,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  l10n.firstSeen(fmt.fullDateTime(shop.firstSeenAt)),
                  style: AppText.small(),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _InfoCell extends StatelessWidget {
  const _InfoCell({
    required this.icon,
    required this.tint,
    required this.label,
    required this.value,
  });

  final String icon;
  final Color tint;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: <Widget>[
          IconTile(
            size: 36,
            radius: 14,
            color: AppColors.tint(tint),
            child: AppSvg(icon, box: 20),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(label, style: AppText.small(), maxLines: 1),
                Text(
                  value,
                  style: AppText.smallMedium(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
