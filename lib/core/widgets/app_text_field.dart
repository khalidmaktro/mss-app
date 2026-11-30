import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mss_app/core/theme/app_colors.dart';
import 'package:mss_app/core/theme/app_shadows.dart';
import 'package:mss_app/core/theme/app_text.dart';

enum AppFieldVariant {
  /// White with #E0E0E0 border + soft shadow, h54 r16 (Add Device).
  outlined,

  /// #F4F4F4 fill, h50 r14, 14px text (Sign In / Create Account).
  filled,

  /// #F4F4F4 fill, h52 r16, 16px text (New Ticket).
  filledLarge,
}

/// Labelled text field matching the design's input styles.
class AppTextField extends StatefulWidget {
  const AppTextField({
    super.key,
    this.label,
    this.labelStyle,
    required this.hint,
    this.controller,
    this.variant = AppFieldVariant.filled,
    this.leading,
    this.trailing,
    this.keyboardType,
    this.textInputAction,
    this.inputFormatters,
    this.obscure = false,
    this.onToggleObscure,
    this.toggleObscureIcon,
    this.showObscureToggle = false,
    this.errorText,
    this.helperText,
    this.maxLines = 1,
    this.height,
    this.onChanged,
    this.onSubmitted,
    this.autofillHints,
    this.textCapitalization = TextCapitalization.none,
    this.enabled = true,
  });

  final String? label;
  final TextStyle? labelStyle;
  final String hint;
  final TextEditingController? controller;
  final AppFieldVariant variant;
  final Widget? leading;
  final Widget? trailing;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final List<TextInputFormatter>? inputFormatters;
  final bool obscure;
  final VoidCallback? onToggleObscure;
  final Widget? toggleObscureIcon;
  final bool showObscureToggle;
  final String? errorText;
  final String? helperText;
  final int maxLines;
  final double? height;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final Iterable<String>? autofillHints;
  final TextCapitalization textCapitalization;
  final bool enabled;

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  final FocusNode _focus = FocusNode();

  @override
  void initState() {
    super.initState();
    _focus.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final v = widget.variant;
    final outlined = v == AppFieldVariant.outlined;
    final textStyle = v == AppFieldVariant.filled
        ? AppText.small(color: AppColors.text)
        : AppText.regular(color: AppColors.text);
    final hintStyle = v == AppFieldVariant.filled
        ? AppText.small()
        : AppText.regular();
    final radius = v == AppFieldVariant.filled ? 14.0 : 16.0;
    final padX = v == AppFieldVariant.filled ? 14.0 : 16.0;
    final gap = outlined ? 12.0 : 10.0;
    final height =
        widget.height ??
        switch (v) {
          AppFieldVariant.outlined => 54.0,
          AppFieldVariant.filled => 50.0,
          AppFieldVariant.filledLarge => 52.0,
        };
    final multiline = widget.maxLines > 1;
    final hasError = widget.errorText != null;

    final Color borderColor;
    if (hasError) {
      borderColor = AppColors.primary;
    } else if (_focus.hasFocus) {
      borderColor = AppColors.primary.withValues(alpha: 0.6);
    } else {
      borderColor = outlined ? AppColors.stroke : const Color(0x00000000);
    }

    final field = TextField(
      controller: widget.controller,
      focusNode: _focus,
      enabled: widget.enabled,
      obscureText: widget.obscure,
      keyboardType: multiline ? TextInputType.multiline : widget.keyboardType,
      textInputAction: widget.textInputAction,
      inputFormatters: widget.inputFormatters,
      maxLines: widget.obscure ? 1 : widget.maxLines,
      minLines: multiline ? widget.maxLines : null,
      onChanged: widget.onChanged,
      onSubmitted: widget.onSubmitted,
      autofillHints: widget.autofillHints,
      textCapitalization: widget.textCapitalization,
      style: textStyle,
      cursorColor: AppColors.primary,
      decoration: InputDecoration.collapsed(
        hintText: widget.hint,
        hintStyle: hintStyle,
      ),
    );

    Widget? trailing = widget.trailing;
    if (widget.showObscureToggle) {
      trailing = GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: widget.onToggleObscure,
        child: Padding(
          padding: const EdgeInsets.all(4),
          child: widget.toggleObscureIcon,
        ),
      );
    }

    final box = AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      height: multiline ? null : height,
      constraints: multiline ? BoxConstraints(minHeight: height) : null,
      padding: EdgeInsets.fromLTRB(
        padX,
        multiline ? 14 : 0,
        padX,
        multiline ? 14 : 0,
      ),
      decoration: BoxDecoration(
        color: outlined ? AppColors.white : AppColors.cardBackground,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(
          color: borderColor,
          width: outlined || hasError || _focus.hasFocus ? 1 : 0,
        ),
        boxShadow: outlined ? AppShadows.soft : null,
      ),
      child: Row(
        crossAxisAlignment: multiline
            ? CrossAxisAlignment.start
            : CrossAxisAlignment.center,
        children: <Widget>[
          if (widget.leading != null) ...<Widget>[
            widget.leading!,
            SizedBox(width: gap),
          ],
          Expanded(child: field),
          if (trailing != null) ...<Widget>[SizedBox(width: gap), trailing],
        ],
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        if (widget.label != null) ...<Widget>[
          Text(
            widget.label!,
            style: widget.labelStyle ?? AppText.smallMedium(),
          ),
          const SizedBox(height: 8),
        ],
        GestureDetector(onTap: _focus.requestFocus, child: box),
        if (hasError) ...<Widget>[
          const SizedBox(height: 6),
          Text(
            widget.errorText!,
            style: AppText.small(color: AppColors.primary)
                .copyWith(fontSize: 13),
          ),
        ] else if (widget.helperText != null) ...<Widget>[
          const SizedBox(height: 8),
          Text(widget.helperText!, style: AppText.small()),
        ],
      ],
    );
  }
}
