import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mss_app/core/base/base_view.dart';
import 'package:mss_app/core/data/models/ticket_model.dart';
import 'package:mss_app/core/di/locator.dart';
import 'package:mss_app/core/routing/routes.dart';
import 'package:mss_app/core/theme/app_assets.dart';
import 'package:mss_app/core/theme/app_colors.dart';
import 'package:mss_app/core/theme/app_text.dart';
import 'package:mss_app/core/utils/extensions.dart';
import 'package:mss_app/core/utils/formatters.dart';
import 'package:mss_app/core/widgets/app_buttons.dart';
import 'package:mss_app/core/widgets/app_card.dart';
import 'package:mss_app/core/widgets/app_feedback.dart';
import 'package:mss_app/core/widgets/app_scaffold.dart';
import 'package:mss_app/core/widgets/app_svg.dart';
import 'package:mss_app/core/widgets/page_header.dart';
import 'package:mss_app/features/support/view_model/ticket_details_view_model.dart';

/// Ticket Details (Figma 366:3679).
class TicketDetailsScreen extends StatelessWidget {
  const TicketDetailsScreen({super.key, required this.ticketId});

  final String ticketId;

  @override
  Widget build(BuildContext context) {
    return AppPage(
      child: BaseView<TicketDetailsViewModel>(
        create: (_) =>
            locator<TicketDetailsViewModel>(param1: ticketId)..init(),
        builder: (context, vm, _) {
          final l10n = context.l10n;
          final fmt = Fmt.of(context);
          final t = vm.ticket;
          if (t == null) {
            return PageBody(
              children: <Widget>[
                CenteredHeader(title: l10n.helpSupport),
                if (vm.hasError) EmptyCard(title: l10n.errorNotFound),
              ],
            );
          }
          final answered = t.status == TicketStatus.answered;
          final tint = answered ? AppColors.green : AppColors.orange;
          return PageBody(
            children: <Widget>[
              LeadingHeader(
                title: Text(
                  t.title,
                  style: AppText.medium(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                subtitle: '${t.id} · ${fmt.shortDate(t.createdAt)}',
                trailing: StatusPill(
                  label: answered ? l10n.statusAnswered : l10n.statusOpen,
                  textColor: tint,
                  background: AppColors.tint(tint),
                  leading: answered
                      ? const AppSvg(AppIcons.dotGreen)
                      : Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(
                            color: AppColors.orange,
                            shape: BoxShape.circle,
                          ),
                        ),
                ),
              ),
              AppCard(
                radius: 24,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      l10n.yourProblem,
                      style: AppText.smallMedium(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      t.description,
                      style: AppText.regular(color: AppColors.text),
                    ),
                    if (t.attachmentName != null) ...<Widget>[
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.cardBackground,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            const AppSvg(AppIcons.paperclip, box: 18),
                            const SizedBox(width: 8),
                            Flexible(
                              child: Text(
                                t.attachmentName!,
                                style: AppText.smallMedium(),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                    const SizedBox(height: 12),
                    Row(
                      children: <Widget>[
                        const AppSvg(AppIcons.phoneGrey18, box: 18),
                        const SizedBox(width: 8),
                        Text(Fmt.phone(t.phone), style: AppText.small()),
                      ],
                    ),
                  ],
                ),
              ),
              if (answered)
                AppCard(
                  radius: 24,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          Container(
                            width: 44,
                            height: 44,
                            alignment: Alignment.center,
                            decoration: const BoxDecoration(
                              color: AppColors.primary,
                              shape: BoxShape.circle,
                            ),
                            child: const AppSvg(
                              AppIcons.shieldCheck22,
                              box: 22,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Text(
                                  l10n.supportCompany,
                                  style: AppText.medium(),
                                ),
                                Text(
                                  l10n.respondedAt(
                                    fmt.monthDayTime(
                                      t.respondedAt ?? t.createdAt,
                                    ),
                                  ),
                                  style: AppText.small(),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        t.response ?? '',
                        style: AppText.regular(color: AppColors.text),
                      ),
                    ],
                  ),
                )
              else
                EmptyCard(
                  title: l10n.waitingForResponse,
                  body: l10n.awaitingReply,
                ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(l10n.stillNeedHelp, style: AppText.small()),
                  const SizedBox(height: 10),
                  AppButton(
                    label: l10n.newTicket,
                    style: AppButtonStyle.outline,
                    height: 48,
                    radius: 24,
                    leading: const AppSvg(AppIcons.addCircleRed, box: 22),
                    onPressed: () => context.pushReplacement(Routes.newTicket),
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}
