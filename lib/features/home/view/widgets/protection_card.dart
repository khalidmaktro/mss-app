import 'package:material_ui/material_ui.dart';
import 'package:mss_app/core/theme/app_assets.dart';
import 'package:mss_app/core/theme/app_colors.dart';
import 'package:mss_app/core/theme/app_text.dart';
import 'package:mss_app/core/utils/css_gradient.dart';
import 'package:mss_app/core/widgets/app_svg.dart';

class ProtectionStat {
  const ProtectionStat({
    required this.icon,
    required this.value,
    required this.label,
    this.alignment = Alignment.center,
  });

  final String icon;
  final String value;
  final String label;
  final Alignment alignment;
}

/// Dark gradient "Protection status" card (Figma 366:2650).
class ProtectionCard extends StatelessWidget {
  const ProtectionCard({
    super.key,
    required this.label,
    required this.headline,
    required this.stats,
    this.dimmed = false,
  });

  final String label;
  final String headline;
  final List<ProtectionStat> stats;
  final bool dimmed;

  @override
  Widget build(BuildContext context) {
    final card = ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: CssGradientBox(
        angleDeg: 116.10018689881652,
        colors: const <Color>[
          Color(0xFF1A1D1A),
          Color(0xFF1F171A),
          Color(0xFF53001E),
        ],
        stops: const <double>[0, 0.41163, 0.8],
        child: Stack(
          children: <Widget>[
            const Positioned(
              right: -17,
              top: -16,
              child: AppSvg(AppIcons.cardGlow),
            ),
            const Positioned(
              right: 4.66,
              top: 5.68,
              child: AppSvg(AppIcons.cardRingOuter),
            ),
            const Positioned(
              right: 18.12,
              top: 19.13,
              child: AppSvg(AppIcons.cardRingInner),
            ),
            Positioned(
              right: 31.58,
              top: 32.58,
              child: Container(
                width: 44.845,
                height: 44.845,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                ),
                child: const AppSvg(AppIcons.shieldCheck, box: 22.422),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    label,
                    style: AppText.regular(color: AppColors.white600),
                  ),
                  const SizedBox(height: 2),
                  Padding(
                    padding: const EdgeInsets.only(right: 64),
                    child: Text(
                      headline,
                      style: AppText.xLarge(color: AppColors.white),
                    ),
                  ),
                  const SizedBox(height: 18),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      for (var i = 0; i < stats.length; i++) ...<Widget>[
                        if (i > 0) const SizedBox(width: 10),
                        Expanded(child: _StatTile(stat: stats[i])),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
    return dimmed ? Opacity(opacity: 0.6, child: card) : card;
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({required this.stat});

  final ProtectionStat stat;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0x29FFFFFF),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              AppSvg(stat.icon, box: 20, alignment: stat.alignment),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  stat.value,
                  style: AppText.medium(color: AppColors.white),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            stat.label,
            style: AppText.small(color: AppColors.white600),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
