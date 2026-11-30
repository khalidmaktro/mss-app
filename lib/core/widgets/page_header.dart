import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:mss_app/core/theme/app_assets.dart';
import 'package:mss_app/core/theme/app_shadows.dart';
import 'package:mss_app/core/theme/app_text.dart';
import 'package:mss_app/core/widgets/app_buttons.dart';
import 'package:mss_app/core/widgets/app_svg.dart';

/// Back button used on all pushed screens.
class BackCircleButton extends StatelessWidget {
  const BackCircleButton({super.key, this.soft = false, this.onTap});

  /// Add Device / Create Account use the softer shadow and the "back" glyph.
  final bool soft;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return CircleIconButton(
      semanticLabel: MaterialLocalizations.of(context).backButtonTooltip,
      shadow: soft ? AppShadows.soft : AppShadows.card,
      onTap: onTap ?? () => context.pop(),
      icon: AppSvg(soft ? AppIcons.back : AppIcons.arrowLeft, box: 22),
    );
  }
}

/// Header: back · centred title (+ optional subtitle) · trailing (or spacer).
class CenteredHeader extends StatelessWidget {
  const CenteredHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.trailing,
  });

  final String title;
  final String? subtitle;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        const BackCircleButton(),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Text(
                  title,
                  style: AppText.medium(),
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                if (subtitle != null)
                  Text(subtitle!, style: AppText.small(), maxLines: 1),
              ],
            ),
          ),
        ),
        trailing ?? const SizedBox.square(dimension: 44),
      ],
    );
  }
}

/// Header: back · left-aligned title column · optional trailing widget.
class LeadingHeader extends StatelessWidget {
  const LeadingHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.trailing,
    this.gap = 12,
    this.soft = false,
    this.titleStyle,
  });

  final Widget title;
  final String? subtitle;
  final Widget? trailing;
  final double gap;
  final bool soft;
  final TextStyle? titleStyle;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        BackCircleButton(soft: soft),
        SizedBox(width: gap),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              title,
              if (subtitle != null) ...<Widget>[
                const SizedBox(height: 2),
                Text(subtitle!, style: AppText.small()),
              ],
            ],
          ),
        ),
        if (trailing != null) ...<Widget>[const SizedBox(width: 8), trailing!],
      ],
    );
  }
}

/// "My Shops ··· 2 shops" style row.
class SectionTitle extends StatelessWidget {
  const SectionTitle({super.key, required this.title, this.trailing});

  final String title;
  final String? trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Expanded(child: Text(title, style: AppText.large())),
        if (trailing != null)
          Text(
            trailing!,
            style: AppText.smallMedium(color: const Color(0xFF7D7D7D)),
          ),
      ],
    );
  }
}
