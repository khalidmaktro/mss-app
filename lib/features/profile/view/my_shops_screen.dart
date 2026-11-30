import 'package:material_ui/material_ui.dart';
import 'package:mss_app/core/base/base_view.dart';
import 'package:mss_app/core/di/locator.dart';
import 'package:mss_app/core/theme/app_assets.dart';
import 'package:mss_app/core/theme/app_text.dart';
import 'package:mss_app/core/utils/extensions.dart';
import 'package:mss_app/core/utils/formatters.dart';
import 'package:mss_app/core/widgets/app_card.dart';
import 'package:mss_app/core/widgets/app_feedback.dart';
import 'package:mss_app/core/widgets/app_scaffold.dart';
import 'package:mss_app/core/widgets/app_svg.dart';
import 'package:mss_app/core/widgets/page_header.dart';
import 'package:mss_app/features/home/view/widgets/billing_banners.dart';
import 'package:mss_app/features/home/view/widgets/shop_card.dart';
import 'package:mss_app/features/profile/view/widgets.dart';
import 'package:mss_app/features/profile/view_model/profile_view_model.dart';

/// My Shops & Devices (Figma 366:3377).
class MyShopsScreen extends StatelessWidget {
  const MyShopsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppPage(
      child: BaseView<ProfileViewModel>(
        create: (_) => locator<ProfileViewModel>()..init(),
        builder: (context, vm, _) {
          final l10n = context.l10n;
          final fmt = Fmt.of(context);
          final user = vm.user;
          return PageBody(
            children: <Widget>[
              CenteredHeader(title: l10n.myShopsDevices),
              AppCard(
                radius: 24,
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
                child: Column(
                  children: <Widget>[
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Row(
                        children: <Widget>[
                          UserAvatar(user: user, size: 56),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Text(user?.name ?? '', style: AppText.medium()),
                                Text(l10n.shopOwner, style: AppText.small()),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    KeyValueRow(
                      label: l10n.phone,
                      value: Fmt.phone(user?.phone ?? ''),
                    ),
                    KeyValueRow(
                      label: l10n.customerSince,
                      value: user == null ? '' : fmt.date(user.memberSince),
                    ),
                  ],
                ),
              ),
              SectionTitle(
                title: l10n.shopsAndDevices,
                trailing: l10n.devicesCount(vm.shops.length),
              ),
              if (vm.isLoading && vm.shops.isEmpty)
                const AppLoader()
              else if (vm.shops.isEmpty)
                EmptyCard(
                  title: l10n.emptyShopsTitle,
                  body: l10n.emptyShopsBody,
                )
              else
                for (final shop in vm.shops)
                  AppCard(
                    radius: 24,
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
                    child: Column(
                      children: <Widget>[
                        Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: Row(
                            children: <Widget>[
                              ShopIconTile(
                                colorIndex: shop.colorIndex,
                                radius: 15,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: <Widget>[
                                    Text(
                                      shop.name,
                                      style: AppText.medium(),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    Row(
                                      children: <Widget>[
                                        const AppSvg(
                                          AppIcons.mapPoint16,
                                          box: 16,
                                        ),
                                        const SizedBox(width: 4),
                                        Expanded(
                                          child: Text(
                                            shop.address,
                                            style: AppText.small(),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 8),
                              OnlinePill(
                                online: shop.online && shop.deviceActive,
                              ),
                            ],
                          ),
                        ),
                        KeyValueRow(label: l10n.imei, value: shop.imei),
                        KeyValueRow(
                          label: l10n.simNumber,
                          value: shop.simNumber,
                        ),
                        KeyValueRow(
                          label: l10n.installed,
                          value: fmt.date(shop.installedAt),
                        ),
                      ],
                    ),
                  ),
            ],
          );
        },
      ),
    );
  }
}
