import 'package:material_ui/material_ui.dart';
import 'package:mss_app/core/config/app_constants.dart';
import 'package:mss_app/core/theme/app_assets.dart';
import 'package:mss_app/core/theme/app_colors.dart';
import 'package:mss_app/core/theme/app_shadows.dart';
import 'package:mss_app/core/theme/app_text.dart';
import 'package:mss_app/core/utils/extensions.dart';
import 'package:mss_app/core/widgets/app_card.dart';
import 'package:mss_app/core/widgets/app_scaffold.dart';
import 'package:mss_app/core/widgets/app_svg.dart';
import 'package:mss_app/core/widgets/page_header.dart';

/// About Maktro (Figma 366:3854).
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AppPage(
      child: PageBody(
        children: <Widget>[
          CenteredHeader(title: l10n.aboutMaktro),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Column(
              children: <Widget>[
                Container(
                  width: 72,
                  height: 72,
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                    boxShadow: AppShadows.logo,
                  ),
                  child: const AppSvg(AppIcons.shieldCheck38, box: 38),
                ),
                const SizedBox(height: 10),
                Text(l10n.appFullName, style: AppText.large()),
                const SizedBox(height: 10),
                Text(
                  l10n.version(AppConstants.appVersion),
                  style: AppText.small(),
                ),
              ],
            ),
          ),
          _InfoCard(
            icon: AppIcons.infoBlue24,
            tint: AppColors.blue,
            title: l10n.aboutAppTitle,
            body: l10n.aboutAppBody,
          ),
          _InfoCard(
            icon: AppIcons.lockPurple24,
            tint: AppColors.purple,
            title: l10n.privacy,
            body: l10n.privacyBody,
          ),
          _InfoCard(
            icon: AppIcons.headphonesGreen24,
            tint: AppColors.green,
            title: l10n.needHelp,
            body: l10n.needHelpBody,
          ),
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({
    required this.icon,
    required this.tint,
    required this.title,
    required this.body,
  });

  final String icon;
  final Color tint;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      radius: 24,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          IconTile(
            size: 48,
            radius: 15,
            color: AppColors.tint(tint),
            child: AppSvg(icon, box: 24),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(title, style: AppText.medium()),
                const SizedBox(height: 4),
                Text(body, style: AppText.small()),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
