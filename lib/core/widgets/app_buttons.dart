import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show CircularProgressIndicator;
import 'package:mss_app/core/theme/app_colors.dart';
import 'package:mss_app/core/theme/app_shadows.dart';
import 'package:mss_app/core/theme/app_text.dart';
import 'package:mss_app/core/widgets/app_card.dart';

enum AppButtonStyle {
  /// Red fill, white text.
  primary,

  /// White fill, red text (on red cards).
  white,

  /// Pink fill (#FBE8ED) with red border — "Create account".
  tinted,

  /// White fill with 1.5 red border — "New ticket" on Ticket Details.
  outline,
}

/// Generic button that covers every CTA variant in the design.
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.style = AppButtonStyle.primary,
    this.height = 52,
    this.radius = 16,
    this.leading,
    this.trailing,
    this.textStyle,
    this.shadow,
    this.loading = false,
    this.expand = true,
    this.padding,
  });

  final String label;
  final VoidCallback? onPressed;
  final AppButtonStyle style;
  final double height;
  final double radius;
  final Widget? leading;
  final Widget? trailing;
  final TextStyle? textStyle;
  final List<BoxShadow>? shadow;
  final bool loading;
  final bool expand;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final (Color bg, Color fg, BoxBorder? border) = switch (style) {
      AppButtonStyle.primary => (AppColors.primary, AppColors.white, null),
      AppButtonStyle.white => (AppColors.white, AppColors.primary, null),
      AppButtonStyle.tinted => (
        AppColors.red50,
        AppColors.primary,
        Border.all(color: AppColors.primary),
      ),
      AppButtonStyle.outline => (
        AppColors.white,
        AppColors.primary,
        Border.all(color: AppColors.primary, width: 1.5),
      ),
    };
    final enabled = onPressed != null && !loading;

    final content = loading
        ? SizedBox.square(
            dimension: 22,
            child: CircularProgressIndicator(strokeWidth: 2.4, color: fg),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              if (leading != null) ...<Widget>[
                leading!,
                const SizedBox(width: 8),
              ],
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: (textStyle ?? AppText.medium()).copyWith(color: fg),
                ),
              ),
              if (trailing != null) ...<Widget>[
                const SizedBox(width: 8),
                trailing!,
              ],
            ],
          );

    final box = AnimatedOpacity(
      duration: const Duration(milliseconds: 150),
      opacity: onPressed == null ? 0.5 : 1,
      child: Container(
        height: height,
        width: expand ? double.infinity : null,
        padding: padding,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: bg,
          border: border,
          borderRadius: BorderRadius.circular(radius),
          boxShadow:
              shadow ??
              (style == AppButtonStyle.primary ? AppShadows.brand : null),
        ),
        child: content,
      ),
    );

    return Semantics(
      button: true,
      enabled: enabled,
      label: label,
      excludeSemantics: true,
      child: enabled ? Pressable(onTap: onPressed!, child: box) : box,
    );
  }
}

/// 44px white circle button (back / edit) with shadow.
class CircleIconButton extends StatelessWidget {
  const CircleIconButton({
    super.key,
    required this.icon,
    required this.onTap,
    this.size = 44,
    this.color = AppColors.white,
    this.shadow = AppShadows.card,
    this.semanticLabel,
  });

  final Widget icon;
  final VoidCallback onTap;
  final double size;
  final Color color;
  final List<BoxShadow>? shadow;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: semanticLabel,
      button: true,
      child: Pressable(
        onTap: onTap,
        child: Container(
          width: size,
          height: size,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
            boxShadow: shadow,
          ),
          child: icon,
        ),
      ),
    );
  }
}
