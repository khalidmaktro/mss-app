import 'package:material_ui/material_ui.dart';
import 'package:mss_app/core/data/models/bill_model.dart';
import 'package:mss_app/core/theme/app_assets.dart';
import 'package:mss_app/core/theme/app_colors.dart';
import 'package:mss_app/core/theme/app_text.dart';
import 'package:mss_app/core/utils/extensions.dart';
import 'package:mss_app/core/utils/formatters.dart';
import 'package:mss_app/core/widgets/app_buttons.dart';
import 'package:mss_app/core/widgets/app_card.dart';
import 'package:mss_app/core/widgets/app_feedback.dart';
import 'package:mss_app/core/widgets/app_svg.dart';

/// Asks how to pay [amount]; resolves to the chosen method or null.
Future<PaymentMethod?> pickPaymentMethod(BuildContext context, int amount) {
  return showAppSheet<PaymentMethod>(
    context,
    builder: (_) => _PaymentSheet(amount: amount),
  );
}

class _PaymentSheet extends StatefulWidget {
  const _PaymentSheet({required this.amount});

  final int amount;

  @override
  State<_PaymentSheet> createState() => _PaymentSheetState();
}

class _PaymentSheetState extends State<_PaymentSheet> {
  PaymentMethod _method = PaymentMethod.bkash;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final fmt = Fmt.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Text(l10n.choosePaymentMethod, style: AppText.large()),
        const SizedBox(height: 16),
        for (final m in PaymentMethod.values) ...<Widget>[
          AppCard(
            radius: 20,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            onTap: () => setState(() => _method = m),
            border: Border.all(
              color: _method == m ? AppColors.primary : AppColors.stroke,
              width: _method == m ? 1.5 : 1,
            ),
            shadow: null,
            child: Row(
              children: <Widget>[
                IconTile(
                  size: 40,
                  radius: 13,
                  color: AppColors.tint(
                    m == PaymentMethod.cash
                        ? AppColors.green
                        : AppColors.orange,
                  ),
                  child: AppSvg(
                    m == PaymentMethod.cash
                        ? AppIcons.billGreen
                        : AppIcons.walletOrange20,
                    box: 20,
                    alignment: m == PaymentMethod.cash
                        ? Alignment.center
                        : IconAlign.wallet,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(child: Text(fmt.method(m), style: AppText.medium())),
                _method == m
                    ? const AppSvg(AppIcons.checkCircleRed, box: 26)
                    : const SizedBox(
                        width: 26,
                        height: 26,
                        child: Center(child: AppSvg(AppIcons.radioOff)),
                      ),
              ],
            ),
          ),
          const SizedBox(height: 10),
        ],
        const SizedBox(height: 10),
        AppButton(
          label: l10n.payAmount(Fmt.taka(widget.amount)),
          height: 52,
          onPressed: () => Navigator.of(context).pop(_method),
        ),
      ],
    );
  }
}
