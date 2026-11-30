import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mss_app/core/base/base_view.dart';
import 'package:mss_app/core/data/models/shop_model.dart';
import 'package:mss_app/core/di/locator.dart';
import 'package:mss_app/core/network/api_exception.dart';
import 'package:mss_app/core/routing/routes.dart';
import 'package:mss_app/core/theme/app_assets.dart';
import 'package:mss_app/core/theme/app_colors.dart';
import 'package:mss_app/core/theme/app_shadows.dart';
import 'package:mss_app/core/theme/app_text.dart';
import 'package:mss_app/core/utils/extensions.dart';
import 'package:mss_app/core/utils/formatters.dart';
import 'package:mss_app/core/widgets/app_buttons.dart';
import 'package:mss_app/core/widgets/app_feedback.dart';
import 'package:mss_app/core/widgets/app_svg.dart';
import 'package:mss_app/core/widgets/page_header.dart';
import 'package:mss_app/features/billing/view/payment_sheet.dart';
import 'package:mss_app/features/home/view/widgets/billing_banners.dart';
import 'package:mss_app/features/home/view/widgets/protection_card.dart';
import 'package:mss_app/features/home/view/widgets/shop_card.dart';
import 'package:mss_app/features/home/view_model/home_view_model.dart';

/// Home tab — normal, payment-due and locked states (Figma 366:2625,
/// 366:2476, 366:3028).
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView<HomeViewModel>(
      create: (_) => locator<HomeViewModel>()..init(),
      builder: (context, vm, _) {
        final l10n = context.l10n;
        final due = vm.dueBill;
        final locked = vm.hasLocked;

        final children = <Widget>[
          _Header(vm: vm),
          if (due != null) ...<Widget>[
            const SizedBox(height: 16),
            PaymentDueBanner(
              bill: due,
              onPay: () => context.push(Routes.billingPay),
            ),
            const SizedBox(height: 20),
          ] else
            const SizedBox(height: 24),
          ProtectionCard(
            label: l10n.protectionStatus,
            headline: locked
                ? l10n.shopsProtectedCount(vm.protectedCount)
                : vm.deviceCount == 0
                ? l10n.noDevicesYet
                : vm.allOnline
                ? l10n.allDevicesOnline
                : l10n.devicesOffline(vm.deviceCount - vm.onlineCount),
            stats: <ProtectionStat>[
              ProtectionStat(
                icon: AppIcons.router,
                alignment: IconAlign.router,
                value: '${vm.deviceCount}',
                label: l10n.statDevices,
              ),
              ProtectionStat(
                icon: AppIcons.statusOnline,
                value: '${vm.onlineCount}/${vm.deviceCount}',
                label: l10n.statOnlineNow,
              ),
              ProtectionStat(
                icon: AppIcons.siren,
                value: '${vm.alertsOnCount}/${vm.deviceCount}',
                label: l10n.statAlertsOn,
              ),
            ],
          ),
          const SizedBox(height: 24),
          SectionTitle(
            title: l10n.myShops,
            trailing: l10n.shopsCount(vm.shops.length),
          ),
          const SizedBox(height: 16),
          ..._shopList(context, vm),
        ];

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
              children: children,
            ),
          ),
        );
      },
    );
  }

  List<Widget> _shopList(BuildContext context, HomeViewModel vm) {
    final l10n = context.l10n;
    if (vm.isLoading && vm.shops.isEmpty) return const <Widget>[AppLoader()];
    if (vm.hasError && vm.shops.isEmpty) {
      final e = vm.error;
      return <Widget>[
        AppErrorView(
          message: e is ApiException
              ? e.localizedMessage(l10n)
              : l10n.errorUnknown,
          retryLabel: l10n.retry,
          onRetry: vm.load,
        ),
      ];
    }
    if (vm.shops.isEmpty) {
      return <Widget>[
        EmptyCard(title: l10n.emptyShopsTitle, body: l10n.emptyShopsBody),
      ];
    }
    return <Widget>[
      for (var i = 0; i < vm.shops.length; i++) ...<Widget>[
        if (i > 0) const SizedBox(height: 12),
        ShopCard(
          shop: vm.shops[i],
          locked: vm.isLocked(vm.shops[i]),
          paying: vm.payingShopId == vm.shops[i].id,
          onPay: () => _payShop(context, vm, vm.shops[i]),
          onTap: () => context.push(Routes.shop(vm.shops[i].id)),
          onAlertsChanged: (v) => vm.toggleAlerts(vm.shops[i], v),
        ),
      ],
    ];
  }

  Future<void> _payShop(
    BuildContext context,
    HomeViewModel vm,
    ShopModel shop,
  ) async {
    final l10n = context.l10n;
    final method = await pickPaymentMethod(context, shop.dueAmount);
    if (method == null || !context.mounted) return;
    final err = await vm.payShop(shop, method);
    if (!context.mounted) return;
    showAppSnack(
      context,
      err == null ? l10n.shopTurnedOn(shop.name) : err.localizedMessage(l10n),
      error: err != null,
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.vm});

  final HomeViewModel vm;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final name = vm.user?.firstName ?? '';
    final hour = vm.now.hour;
    final greeting = hour < 12
        ? l10n.greetingMorning(name)
        : hour < 17
        ? l10n.greetingAfternoon(name)
        : l10n.greetingEvening(name);
    final subtitle = vm.hasLocked
        ? l10n.shopsHaveDues(vm.lockedShops.length)
        : vm.shops.isEmpty && !vm.isLoading
        ? l10n.addFirstDeviceSubtitle
        : vm.deviceCount > 0 && !vm.allOnline
        ? l10n.shopsNeedAttention
        : l10n.shopsProtected;

    return SizedBox(
      child: Row(
        children: <Widget>[
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text.rich(
                  TextSpan(
                    style: AppText.regularMedium(),
                    children: highlightSpans(
                      greeting,
                      name,
                      highlightStyle: const TextStyle(color: AppColors.primary),
                    ),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: AppText.regular(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          if (!vm.hasLocked)
            Tooltip(
              message: l10n.addDeviceTooltip,
              child: CircleIconButton(
                color: AppColors.primary,
                shadow: AppShadows.brand,
                semanticLabel: l10n.addDeviceTooltip,
                onTap: () => context.push(Routes.addDevice),
                icon: const AppSvg(AppIcons.plus, box: 22),
              ),
            ),
        ],
      ),
    );
  }
}
