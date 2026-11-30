import 'package:material_ui/material_ui.dart';
import 'package:mss_app/core/data/models/bill_model.dart';
import 'package:mss_app/core/theme/app_assets.dart';
import 'package:mss_app/core/theme/app_colors.dart';
import 'package:mss_app/core/theme/app_text.dart';
import 'package:mss_app/core/utils/extensions.dart';
import 'package:mss_app/core/utils/formatters.dart';
import 'package:mss_app/core/widgets/app_buttons.dart';
import 'package:mss_app/core/widgets/app_card.dart';
import 'package:mss_app/core/widgets/app_svg.dart';

/// Pink "Payment due ৳600 · Pay now" banner (Figma 366:2501 / 366:2797).
class PaymentDueBanner extends StatelessWidget {
  const PaymentDueBanner({
    super.key,
    required this.bill,
    required this.onPay,
    this.amountInRed = false,
  });

  final BillModel bill;
  final VoidCallback onPay;
  final bool amountInRed;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final fmt = Fmt.of(context);
    final titleStyle = AppText.mediumSemiBold();
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.red50,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        children: <Widget>[
          Container(
            width: 44,
            height: 44,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              color: AppColors.white,
              shape: BoxShape.circle,
            ),
            child: const AppSvg(
              AppIcons.wallet,
              box: 24,
              alignment: IconAlign.wallet,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text.rich(
                  TextSpan(
                    style: titleStyle,
                    children: <InlineSpan>[
                      TextSpan(text: '${l10n.paymentDue} '),
                      TextSpan(
                        text: Fmt.taka(bill.amount),
                        style: amountInRed
                            ? titleStyle.copyWith(color: AppColors.primary)
                            : null,
                      ),
                    ],
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  l10n.paymentDueMeta(bill.devices, fmt.dayMonth(bill.dueDate)),
                  style: AppText.small(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          AppButton(
            label: l10n.payNow,
            onPressed: onPay,
            expand: false,
            height: 44,
            radius: 100,
            shadow: const <BoxShadow>[],
            padding: const EdgeInsets.symmetric(horizontal: 18),
            textStyle: AppText.regularMedium(),
          ),
        ],
      ),
    );
  }
}

/// Red "Account locked" banner with white pay button (Figma 366:3150).
class AccountLockedBanner extends StatelessWidget {
  const AccountLockedBanner({
    super.key,
    required this.bill,
    required this.onPay,
  });

  final BillModel bill;
  final VoidCallback onPay;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final fmt = Fmt.of(context);
    final amount = Fmt.taka(bill.amount);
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
                child: const AppSvg(AppIcons.lockWhite, box: 24),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      l10n.accountLocked,
                      style: AppText.medium(color: AppColors.white),
                    ),
                    const SizedBox(height: 2),
                    Opacity(
                      opacity: 0.9,
                      child: Text(
                        l10n.accountLockedBody(
                          amount,
                          fmt.dayMonth(bill.dueDate),
                        ),
                        style: AppText.small(color: AppColors.white),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          AppButton(
            label: l10n.payAmountNow(amount),
            onPressed: onPay,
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

/// Green/neutral status pill with a leading dot.
class OnlinePill extends StatelessWidget {
  const OnlinePill({super.key, required this.online});

  final bool online;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return StatusPill(
      label: online ? l10n.online : l10n.offline,
      textColor: online ? AppColors.green : AppColors.textSecondary,
      background: online
          ? AppColors.tint(AppColors.green)
          : AppColors.cardBackground,
      leading: online
          ? const AppSvg(AppIcons.dotGreen)
          : Container(
              width: 8,
              height: 8,
              decoration: const BoxDecoration(
                color: AppColors.textSecondary,
                shape: BoxShape.circle,
              ),
            ),
    );
  }
}
