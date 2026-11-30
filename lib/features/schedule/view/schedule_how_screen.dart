import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mss_app/core/localization/l10n/app_localizations.dart';
import 'package:mss_app/core/routing/routes.dart';
import 'package:mss_app/core/theme/app_assets.dart';
import 'package:mss_app/core/theme/app_colors.dart';
import 'package:mss_app/core/theme/app_text.dart';
import 'package:mss_app/core/utils/extensions.dart';
import 'package:mss_app/core/utils/formatters.dart';
import 'package:mss_app/core/widgets/app_card.dart';
import 'package:mss_app/core/widgets/app_scaffold.dart';
import 'package:mss_app/core/widgets/app_svg.dart';
import 'package:mss_app/core/widgets/page_header.dart';
import 'package:mss_app/features/schedule/view/schedule_widgets.dart';

/// How schedule works (Figma 4306:8471).
class ScheduleHowScreen extends StatelessWidget {
  const ScheduleHowScreen({super.key, required this.shopId});

  final String shopId;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final fmt = Fmt.of(context);
    return AppPage(
      child: PageBody(
        gap: 12,
        children: <Widget>[
          CenteredHeader(title: l10n.howScheduleWorks),
          _ModeCard(
            on: true,
            title: l10n.alarmOnLabel,
            body: l10n.alarmOnDesc,
            hint: (bn) => bn.alarmOnDesc,
            goodFor: l10n.goodForNight,
          ),
          _ModeCard(
            on: false,
            title: l10n.alarmOffLabel,
            body: l10n.alarmOffDesc,
            hint: (bn) => bn.alarmOffDesc,
            goodFor: l10n.goodForDay,
          ),
          SoftCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  l10n.example,
                  style: AppText.regularMedium(color: AppColors.textSecondary),
                ),
                const SizedBox(height: 10),
                _Step(
                  on: true,
                  title: l10n.shopClosesAt(fmt.minuteOfDay(21 * 60)),
                  subtitle: l10n.turnsOnByItself,
                ),
                const SizedBox(height: 10),
                _Step(
                  on: false,
                  title: l10n.shopOpensAt(fmt.minuteOfDay(9 * 60)),
                  subtitle: l10n.turnsOffByItself,
                ),
              ],
            ),
          ),
          InfoBox(
            icon: AppIcons.infoBlue,
            tint: AppColors.blue,
            child: Text(l10n.manualTip, style: AppText.smallMedium()),
          ),
          ScheduleButton(
            label: l10n.setUpSchedule,
            plus: true,
            onPressed: () =>
                context.pushReplacement(Routes.scheduleNew(shopId)),
          ),
        ],
      ),
    );
  }
}

class _ModeCard extends StatelessWidget {
  const _ModeCard({
    required this.on,
    required this.title,
    required this.body,
    required this.hint,
    required this.goodFor,
  });

  final bool on;
  final String title;
  final String body;
  final String Function(AppLocalizations bn) hint;
  final String goodFor;

  @override
  Widget build(BuildContext context) {
    final tint = on ? AppColors.green : AppColors.orange;
    return SoftCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              IconTile(
                size: 48,
                radius: 16,
                color: AppColors.tint(tint),
                child: AppSvg(
                  on ? AppIcons.shieldGreen24 : AppIcons.bellOrange24,
                  box: 24,
                ),
              ),
              const SizedBox(width: 12),
              Text(title, style: AppText.xLarge()),
            ],
          ),
          const SizedBox(height: 10),
          Text(body, style: AppText.regularMedium()),
          const SizedBox(height: 10),
          BanglaHint(hint),
          const SizedBox(height: 10),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.tint(tint),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: <Widget>[
                AppSvg(
                  on ? AppIcons.moonGreen18 : AppIcons.sunOrange18,
                  box: 18,
                ),
                const SizedBox(width: 8),
                Expanded(child: Text(goodFor, style: AppText.smallMedium())),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Step extends StatelessWidget {
  const _Step({required this.on, required this.title, required this.subtitle});

  final bool on;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        IconTile(
          size: 40,
          radius: 12,
          color: AppColors.tint(on ? AppColors.green : AppColors.orange),
          child: AppSvg(
            on ? AppIcons.moonGreen20 : AppIcons.sunOrange20,
            box: 20,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(title, style: AppText.regularMedium()),
              Text(
                subtitle,
                style: AppText.smallMedium(color: AppColors.textSecondary),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
