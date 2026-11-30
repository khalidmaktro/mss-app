import 'package:material_ui/material_ui.dart';
import 'package:mss_app/core/localization/locale_provider.dart';
import 'package:mss_app/core/theme/app_assets.dart';
import 'package:mss_app/core/theme/app_colors.dart';
import 'package:mss_app/core/theme/app_text.dart';
import 'package:mss_app/core/utils/extensions.dart';
import 'package:mss_app/core/widgets/app_svg.dart';
import 'package:provider/provider.dart';

/// EN / বাংলা switch on the sign-in hero (Figma 4306:8070).
class LanguageToggle extends StatelessWidget {
  const LanguageToggle({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<LocaleProvider>();
    final code = provider.locale.languageCode;
    return Semantics(
      label: context.l10n.changeLanguageLabel,
      child: Container(
        padding: const EdgeInsets.fromLTRB(10, 3, 3, 3),
        decoration: BoxDecoration(
          color: const Color(0x33FFFFFF),
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: const Color(0x59FFFFFF)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            const AppSvg(AppIcons.globeWhite16, box: 16),
            const SizedBox(width: 6),
            _Segment(
              label: 'EN',
              selected: code == 'en',
              bangla: false,
              onTap: () => provider.setLocale(const Locale('en')),
            ),
            const SizedBox(width: 2),
            _Segment(
              label: 'বাংলা',
              selected: code == 'bn',
              bangla: true,
              onTap: () => provider.setLocale(const Locale('bn')),
            ),
          ],
        ),
      ),
    );
  }
}

class _Segment extends StatelessWidget {
  const _Segment({
    required this.label,
    required this.selected,
    required this.bangla,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final bool bangla;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColors.primary : AppColors.white;
    final style = bangla
        ? AppText.bangla(size: 13, height: 18 / 13, color: color)
        : AppText.smallMedium(color: color)
              .copyWith(fontSize: 13, height: 18 / 13);
    return Semantics(
      selected: selected,
      button: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
          decoration: BoxDecoration(
            color: selected ? AppColors.white : const Color(0x00FFFFFF),
            borderRadius: BorderRadius.circular(999),
          ),
          child: Text(label, style: style),
        ),
      ),
    );
  }
}
