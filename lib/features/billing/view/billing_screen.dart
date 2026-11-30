import 'package:material_ui/material_ui.dart';
import 'package:mss_app/core/base/base_view.dart';
import 'package:mss_app/core/data/models/bill_model.dart';
import 'package:mss_app/core/di/locator.dart';
import 'package:mss_app/core/network/api_exception.dart';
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
import 'package:mss_app/core/widgets/page_header.dart';
import 'package:mss_app/features/billing/view/payment_sheet.dart';
import 'package:mss_app/features/billing/view_model/billing_view_model.dart';

/// Billing (Figma 366:3736). With [openPayment] the payment sheet opens as
/// soon as the bill has loaded (used by every "Pay now" button).
class BillingScreen extends StatefulWidget {
  const BillingScreen({super.key, this.openPayment = false});

  final bool openPayment;

  @override
  State<BillingScreen> createState() => _BillingScreenState();
}

class _BillingScreenState extends State<BillingScreen> {
  bool _autoOpened = false;

  void _maybeAutoOpen(BillingViewModel vm) {
    if (!widget.openPayment || _autoOpened || !vm.isSuccess) return;
    _autoOpened = true;
    if (vm.openBill == null) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _pay(vm);
    });
  }

  Future<void> _pay(BillingViewModel vm) async {
    final bill = vm.openBill;
    if (bill == null) return;
    final l10n = context.l10n;
    final method = await pickPaymentMethod(context, bill.amount);
    if (method == null || !mounted) return;
    try {
      final paid = await vm.pay(method);
      if (mounted) {
        showAppSnack(context, l10n.paymentSuccess(Fmt.taka(paid.amount)));
      }
    } on ApiException catch (e) {
      if (mounted) showAppSnack(context, e.localizedMessage(l10n), error: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppPage(
      child: BaseView<BillingViewModel>(
        create: (_) => locator<BillingViewModel>()..init(),
        builder: (context, vm, _) {
          _maybeAutoOpen(vm);
          final l10n = context.l10n;
          final fmt = Fmt.of(context);
          final bill = vm.openBill;
          final history = vm.history;

          return PageBody(
            children: <Widget>[
              CenteredHeader(title: l10n.billing),
              if (vm.isLoading)
                const AppLoader()
              else if (vm.hasError)
                AppErrorView(
                  message: (vm.error is ApiException)
                      ? (vm.error! as ApiException).localizedMessage(l10n)
                      : l10n.errorUnknown,
                  retryLabel: l10n.retry,
                  onRetry: vm.load,
                )
              else ...<Widget>[
                if (bill != null)
                  _CurrentBillCard(
                    bill: bill,
                    now: vm.now,
                    paying: vm.paying,
                    onPay: () => _pay(vm),
                  )
                else
                  EmptyCard(title: l10n.allPaidTitle, body: l10n.allPaidBody),
                SectionTitle(
                  title: l10n.paymentHistory,
                  trailing: l10n.monthsCount(history.length),
                ),
                if (history.isEmpty)
                  EmptyCard(title: l10n.noPayments)
                else
                  Column(
                    children: <Widget>[
                      for (var i = 0; i < history.length; i++) ...<Widget>[
                        if (i > 0) const SizedBox(height: 10),
                        _HistoryCard(bill: history[i], fmt: fmt),
                      ],
                    ],
                  ),
              ],
            ],
          );
        },
      ),
    );
  }
}

class _CurrentBillCard extends StatelessWidget {
  const _CurrentBillCard({
    required this.bill,
    required this.now,
    required this.paying,
    required this.onPay,
  });

  final BillModel bill;
  final DateTime now;
  final bool paying;
  final VoidCallback onPay;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final fmt = Fmt.of(context);
    final overdue = bill.statusAt(now) == BillStatus.overdue;
    return Container(
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(26),
        boxShadow: AppShadows.brand,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(26),
        child: Stack(
          children: <Widget>[
            const Positioned(
              right: -22,
              top: -70,
              child: AppSvg(AppIcons.billRing160),
            ),
            const Positioned(
              right: 3,
              top: -45,
              child: AppSvg(AppIcons.billRing110),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: Text(
                          fmt.monthYear(bill.month),
                          style: AppText.regularMedium(color: AppColors.white),
                        ),
                      ),
                      StatusPill(
                        label: overdue
                            ? l10n.overdue
                            : l10n.dueInDays(bill.daysLeft(now)),
                        textColor: AppColors.primary,
                        background: AppColors.white,
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(Fmt.taka(bill.amount), style: AppText.amountLarge()),
                  const SizedBox(height: 2),
                  Opacity(
                    opacity: 0.9,
                    child: Text(
                      l10n.billBreakdown(
                        bill.devices,
                        Fmt.taka(bill.perDevice),
                        fmt.dayMonthYear(bill.dueDate),
                      ),
                      style: AppText.small(color: AppColors.white),
                    ),
                  ),
                  const SizedBox(height: 16),
                  AppButton(
                    label: l10n.payNow,
                    style: AppButtonStyle.white,
                    height: 48,
                    radius: 24,
                    shadow: const <BoxShadow>[],
                    loading: paying,
                    onPressed: onPay,
                    leading: const AppSvg(
                      AppIcons.walletRed22,
                      box: 22,
                      alignment: IconAlign.wallet,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HistoryCard extends StatelessWidget {
  const _HistoryCard({required this.bill, required this.fmt});

  final BillModel bill;
  final Fmt fmt;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AppCard(
      padding: const EdgeInsets.all(14),
      child: Row(
        children: <Widget>[
          IconTile(
            size: 44,
            radius: 14,
            color: AppColors.tint(AppColors.green),
            child: const AppSvg(AppIcons.billGreen, box: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(fmt.monthYear(bill.month), style: AppText.medium()),
                Text(
                  l10n.paidVia(
                    bill.method == null ? '' : fmt.method(bill.method!),
                  ),
                  style: AppText.small(),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: <Widget>[
              Text(Fmt.taka(bill.amount), style: AppText.mediumSemiBold()),
              const SizedBox(height: 4),
              StatusPill(
                label: l10n.paid,
                textColor: AppColors.green,
                background: AppColors.tint(AppColors.green),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
