import 'package:flutter/widgets.dart';
import 'package:mss_app/core/theme/app_colors.dart';

enum AppToggleSize {
  /// 52×30 — home shop cards.
  small,

  /// 56×32 with knob shadow — shop details controls.
  large,
}

/// Animated switch matching Figma "Toggle On/Off".
class AppToggle extends StatelessWidget {
  const AppToggle({
    super.key,
    required this.value,
    required this.onChanged,
    this.size = AppToggleSize.small,
    this.semanticLabel,
  });

  final bool value;
  final ValueChanged<bool>? onChanged;
  final AppToggleSize size;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final large = size == AppToggleSize.large;
    final w = large ? 56.0 : 52.0;
    final h = large ? 32.0 : 30.0;
    final knob = large ? 26.0 : 24.0;
    const inset = 3.0;

    return Semantics(
      toggled: value,
      label: semanticLabel,
      button: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onChanged == null ? null : () => onChanged!(!value),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOut,
          width: w,
          height: h,
          decoration: BoxDecoration(
            color: value
                ? AppColors.primary
                : (large ? const Color(0xFF686868) : AppColors.white500),
            borderRadius: BorderRadius.circular(h / 2),
          ),
          child: AnimatedAlign(
            duration: const Duration(milliseconds: 180),
            curve: Curves.easeOut,
            alignment: value ? Alignment.centerRight : Alignment.centerLeft,
            child: Padding(
              padding: const EdgeInsets.all(inset),
              child: Container(
                width: knob,
                height: knob,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  shape: BoxShape.circle,
                  boxShadow: large
                      ? const <BoxShadow>[
                          BoxShadow(
                            color: Color(0x40000000),
                            offset: Offset(0, 2),
                            blurRadius: 4,
                          ),
                        ]
                      : null,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
