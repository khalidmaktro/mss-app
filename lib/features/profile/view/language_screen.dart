import 'package:material_ui/material_ui.dart';
import 'package:mss_app/core/config/app_constants.dart';
import 'package:mss_app/core/localization/language_names.dart';
import 'package:mss_app/core/localization/locale_provider.dart';
import 'package:mss_app/core/theme/app_assets.dart';
import 'package:mss_app/core/theme/app_colors.dart';
import 'package:mss_app/core/theme/app_text.dart';
import 'package:mss_app/core/utils/extensions.dart';
import 'package:mss_app/core/widgets/app_card.dart';
import 'package:mss_app/core/widgets/app_scaffold.dart';
import 'package:mss_app/core/widgets/app_svg.dart';
import 'package:mss_app/core/widgets/page_header.dart';
import 'package:provider/provider.dart';

/// Language picker (Figma 366:3483). Applies instantly via [LocaleProvider].
class LanguageScreen extends StatelessWidget {
  const LanguageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final provider = context.watch<LocaleProvider>();
    final current = provider.locale.languageCode;

    String subtitle(String code) => switch (code) {
      'bn' => l10n.languageBengali,
      'zh' => l10n.languageChinese,
      _ => l10n.languageDefault,
    };

    return AppPage(
      child: PageBody(
        children: <Widget>[
          CenteredHeader(title: l10n.language),
          Text(l10n.chooseLanguage, style: AppText.regular()),
          for (final locale in AppConstants.supportedLocales)
            _LanguageCard(
              badge: LanguageNames.badge(locale.languageCode),
              name: LanguageNames.native(locale.languageCode),
              subtitle: subtitle(locale.languageCode),
              selected: current == locale.languageCode,
              onTap: () => provider.setLocale(locale),
            ),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.tint(AppColors.blue),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: <Widget>[
                const AppSvg(AppIcons.infoBlue, box: 22),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    l10n.languageNote,
                    style: AppText.small(color: AppColors.text),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _LanguageCard extends StatelessWidget {
  const _LanguageCard({
    required this.badge,
    required this.name,
    required this.subtitle,
    required this.selected,
    required this.onTap,
  });

  final String badge;
  final String name;
  final String subtitle;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      selected: selected,
      child: AppCard(
        radius: 24,
        onTap: onTap,
        border: Border.all(
          color: selected ? AppColors.primary : const Color(0x00000000),
          width: 1.5,
        ),
        child: Row(
          children: <Widget>[
            IconTile(
              size: 48,
              radius: 16,
              color: selected
                  ? AppColors.tint(AppColors.primary)
                  : AppColors.cardBackground,
              child: Text(
                badge,
                style: selected
                    ? AppText.regularMedium(color: AppColors.primary)
                    : AppText.medium(),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(name, style: AppText.medium()),
                  Text(subtitle, style: AppText.small()),
                ],
              ),
            ),
            const SizedBox(width: 14),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 150),
              child: selected
                  ? const AppSvg(
                      AppIcons.checkCircleRed,
                      key: ValueKey<bool>(true),
                      box: 26,
                    )
                  : const SizedBox(
                      key: ValueKey<bool>(false),
                      width: 26,
                      height: 26,
                      child: Center(child: AppSvg(AppIcons.radioOff)),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
