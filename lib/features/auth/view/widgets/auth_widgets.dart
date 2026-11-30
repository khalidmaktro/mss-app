import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mss_app/core/theme/app_assets.dart';
import 'package:mss_app/core/theme/app_colors.dart';
import 'package:mss_app/core/theme/app_text.dart';
import 'package:mss_app/core/utils/extensions.dart';
import 'package:mss_app/core/widgets/app_feedback.dart';
import 'package:mss_app/core/widgets/app_svg.dart';

/// Password visibility toggle: the design's closed-eye icon while hidden.
class PasswordEye extends StatelessWidget {
  const PasswordEye({super.key, required this.obscured});

  final bool obscured;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Semantics(
      button: true,
      label: obscured ? l10n.showPassword : l10n.hidePassword,
      child: obscured
          ? const AppSvg(AppIcons.eyeClosed, box: 20)
          : const Icon(
              Icons.visibility_outlined,
              size: 20,
              color: AppColors.primary,
            ),
    );
  }
}

/// "By continuing you agree to our User Agreement and Privacy Policy".
class TermsText extends StatefulWidget {
  const TermsText({super.key});

  @override
  State<TermsText> createState() => _TermsTextState();
}

class _TermsTextState extends State<TermsText> {
  late final TapGestureRecognizer _agreement = TapGestureRecognizer()
    ..onTap = () => _show(agreement: true);
  late final TapGestureRecognizer _privacy = TapGestureRecognizer()
    ..onTap = () => _show(agreement: false);

  void _show({required bool agreement}) {
    final l10n = context.l10n;
    showInfoSheet(
      context,
      title: agreement ? l10n.userAgreement : l10n.privacyPolicy,
      body: agreement ? l10n.userAgreementBody : l10n.privacyPolicyBody,
      closeLabel: l10n.close,
    );
  }

  @override
  void dispose() {
    _agreement.dispose();
    _privacy.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final link = AppText.smallMedium(color: AppColors.primary);
    return Column(
      children: <Widget>[
        Text(
          l10n.termsPrefix,
          style: AppText.small(),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 2),
        Text.rich(
          TextSpan(
            style: AppText.small(),
            children: <InlineSpan>[
              TextSpan(
                text: l10n.userAgreement,
                style: link,
                recognizer: _agreement,
              ),
              TextSpan(text: ' ${l10n.and} '),
              TextSpan(
                text: l10n.privacyPolicy,
                style: link,
                recognizer: _privacy,
              ),
              TextSpan(text: l10n.termsSuffix),
            ],
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
