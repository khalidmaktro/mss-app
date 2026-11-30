import 'package:material_ui/material_ui.dart';
import 'package:mss_app/core/data/models/shop_model.dart';
import 'package:mss_app/core/theme/app_assets.dart';
import 'package:mss_app/core/theme/app_colors.dart';
import 'package:mss_app/core/theme/app_text.dart';
import 'package:mss_app/core/utils/extensions.dart';
import 'package:mss_app/core/utils/formatters.dart';
import 'package:mss_app/core/widgets/app_buttons.dart';
import 'package:mss_app/core/widgets/app_card.dart';
import 'package:mss_app/core/widgets/app_svg.dart';
import 'package:mss_app/core/widgets/app_toggle.dart';

/// Blue/orange shop tile (48px, r15.36) with the shop-2 icon.
class ShopIconTile extends StatelessWidget {
  const ShopIconTile({
    super.key,
    required this.colorIndex,
    this.radius = 15.36,
  });

  final int colorIndex;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final orange = colorIndex.isOdd;
    return IconTile(
      size: 48,
      radius: radius,
      color: AppColors.tint(orange ? AppColors.orange : AppColors.blue),
      child: AppSvg(orange ? AppIcons.shopOrange : AppIcons.shopBlue, box: 26),
    );
  }
}

/// Home "My Shops" card (Figma 366:2696).
class ShopCard extends StatelessWidget {
  const ShopCard({
    super.key,
    required this.shop,
    required this.onTap,
    this.onAlertsChanged,
    this.locked = false,
    this.onPay,
    this.paying = false,
  });

  final ShopModel shop;
  final VoidCallback onTap;

  /// Null hides the toggle.
  final ValueChanged<bool>? onAlertsChanged;

  /// Paused because this shop's due is overdue (Figma 4306:7066).
  final bool locked;
  final VoidCallback? onPay;
  final bool paying;

  @override
  Widget build(BuildContext context) {
    if (locked) return _buildLocked(context);
    final l10n = context.l10n;
    final fmt = Fmt.of(context);
    final online = shop.online && shop.deviceActive;
    return AppCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              ShopIconTile(colorIndex: shop.colorIndex),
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
                    Text(
                      shop.area,
                      style: AppText.small(),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              if (onAlertsChanged != null) ...<Widget>[
                const SizedBox(width: 12),
                Column(
                  children: <Widget>[
                    AppToggle(
                      value: shop.alertsOn,
                      onChanged: onAlertsChanged,
                      semanticLabel: shop.alertsOn
                          ? l10n.alertsOn
                          : l10n.alertsOff,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      shop.alertsOn ? l10n.alertsOn : l10n.alertsOff,
                      style: AppText.smallMedium(
                        color: shop.alertsOn
                            ? AppColors.primary
                            : AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: <Widget>[
              online
                  ? const AppSvg(AppIcons.dotGreen)
                  : Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: AppColors.textSecondary,
                        shape: BoxShape.circle,
                      ),
                    ),
              const SizedBox(width: 6),
              Text(
                online ? l10n.deviceOnline : l10n.deviceOffline,
                style: AppText.smallMedium(),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  l10n.lastSeenAt(fmt.time(shop.lastSeenAt)),
                  style: AppText.small(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.end,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLocked(BuildContext context) {
    final l10n = context.l10n;
    return AppCard(
      onTap: onTap,
      border: Border.all(color: const Color(0x73D8184C), width: 1.2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              ShopIconTile(colorIndex: shop.colorIndex),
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
                    Text(
                      shop.area,
                      style: AppText.small(),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              StatusPill(
                label: l10n.shopOff,
                textColor: AppColors.primary,
                background: AppColors.tint(AppColors.primary),
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                textStyle: AppText.smallMedium().copyWith(fontSize: 12),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  l10n.amountLeft(Fmt.taka(shop.dueAmount)),
                  style: AppText.smallMedium(color: AppColors.primary),
                ),
              ),
              AppButton(
                label: l10n.payShort,
                onPressed: onPay,
                loading: paying,
                expand: false,
                height: 37,
                radius: 20,
                shadow: const <BoxShadow>[],
                padding: const EdgeInsets.symmetric(horizontal: 16),
                textStyle: AppText.smallMedium().copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
