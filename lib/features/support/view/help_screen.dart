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
import 'package:mss_app/features/support/view_model/help_view_model.dart';

/// Help & Support (Figma 366:3531).
class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppPage(
      child: BaseView<HelpViewModel>(
        create: (_) => locator<HelpViewModel>()..init(),
        builder: (context, vm, _) {
          final l10n = context.l10n;
          return PageBody(
            onRefresh: vm.refresh,
            children: <Widget>[
              CenteredHeader(title: l10n.helpSupport),
              AppCard(
                radius: 24,
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: <Widget>[
                    Row(
                      children: <Widget>[
                        IconTile(
                          size: 56,
                          radius: 18,
                          color: AppColors.tint(AppColors.primary),
                          child: const AppSvg(
                            AppIcons.headphonesRed28,
                            box: 28,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Text(l10n.howCanWeHelp, style: AppText.large()),
                              Text(l10n.helpSubtitle, style: AppText.small()),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    AppButton(
                      label: l10n.newTicket,
                      height: 48,
                      radius: 24,
                      shadow: const <BoxShadow>[],
                      leading: const AppSvg(AppIcons.addCircleWhite, box: 22),
                      onPressed: () => context.push(Routes.newTicket),
                    ),
                  ],
                ),
              ),
              SectionTitle(
                title: l10n.myTickets,
                trailing: l10n.ticketsCount(vm.tickets.length),
              ),
              if (vm.isLoading)
                const AppLoader()
              else if (vm.tickets.isEmpty)
                EmptyCard(title: l10n.noTickets)
              else
                for (final t in vm.tickets)
                  _TicketCard(
                    ticket: t,
                    now: vm.now,
                    onTap: () => context.push(Routes.ticket(t.id)),
                  ),
            ],
          );
        },
      ),
    );
  }
}

class _TicketCard extends StatelessWidget {
  const _TicketCard({
    required this.ticket,
    required this.now,
    required this.onTap,
  });

  final TicketModel ticket;
  final DateTime now;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final fmt = Fmt.of(context);
    final answered = ticket.status == TicketStatus.answered;
    final tint = answered ? AppColors.green : AppColors.orange;
    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.all(14),
      child: Row(
        children: <Widget>[
          IconTile(
            size: 46,
            radius: 15,
            color: AppColors.tint(tint),
            child: AppSvg(
              answered ? AppIcons.chatGreen : AppIcons.chatOrange,
              box: 24,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  ticket.title,
                  style: AppText.medium(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  answered
                      ? l10n.ticketResponse(ticket.response ?? '')
                      : l10n.waitingForResponse,
                  style: AppText.small(),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  ticket.id,
                  style: AppText.smallMedium(color: AppColors.textSecondary),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: <Widget>[
              StatusPill(
                label: answered ? l10n.statusAnswered : l10n.statusOpen,
                textColor: tint,
                background: AppColors.tint(tint),
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Text(
                    fmt.feedTime(ticket.updatedAt, now),
                    style: AppText.small(),
                  ),
                  if (!ticket.read) ...<Widget>[
                    const SizedBox(width: 6),
                    const AppSvg(AppIcons.dotRed),
                  ],
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
