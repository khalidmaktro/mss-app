import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mss_app/core/base/base_view.dart';
import 'package:mss_app/core/di/locator.dart';
import 'package:mss_app/core/network/api_exception.dart';
import 'package:mss_app/core/routing/routes.dart';
import 'package:mss_app/core/theme/app_assets.dart';
import 'package:mss_app/core/theme/app_colors.dart';
import 'package:mss_app/core/theme/app_shadows.dart';
import 'package:mss_app/core/theme/app_text.dart';
import 'package:mss_app/core/utils/extensions.dart';
import 'package:mss_app/core/utils/phone_input_formatter.dart';
import 'package:mss_app/core/utils/formatters.dart';
import 'package:mss_app/core/widgets/app_buttons.dart';
import 'package:mss_app/core/widgets/app_feedback.dart';
import 'package:mss_app/core/widgets/app_scaffold.dart';
import 'package:mss_app/core/widgets/app_svg.dart';
import 'package:mss_app/core/widgets/app_text_field.dart';
import 'package:mss_app/features/auth/view/widgets/auth_widgets.dart';
import 'package:mss_app/features/auth/view/widgets/language_toggle.dart';
import 'package:mss_app/features/auth/view_model/sign_in_view_model.dart';

/// Sign In (Figma 366:3985).
class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _phone = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _phone.dispose();
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit(SignInViewModel vm) async {
    FocusScope.of(context).unfocus();
    final l10n = context.l10n;
    final ok = await vm.submit(
      phone: vm.useEmail ? _email.text : _phone.text,
      password: _password.text,
      l10n: l10n,
    );
    if (!ok && mounted && vm.hasError) {
      final e = vm.error;
      showAppSnack(
        context,
        e is ApiException ? e.localizedMessage(l10n) : l10n.errorUnknown,
        error: true,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final top = MediaQuery.paddingOf(context).top;
    final bottom = MediaQuery.paddingOf(context).bottom;
    return AppPage(
      background: false,
      lightStatusBar: true,
      child: BaseView<SignInViewModel>(
        create: (_) => locator<SignInViewModel>(),
        builder: (context, vm, _) => CustomScrollView(
          slivers: <Widget>[
            SliverFillRemaining(
              hasScrollBody: false,
              child: Stack(
                children: <Widget>[
                  Positioned(
                    top: 0,
                    left: 0,
                    right: 0,
                    height: top + 276,
                    child: SvgPicture.asset(
                      AppIcons.authHero,
                      fit: BoxFit.fill,
                    ),
                  ),
                  Positioned(
                    top: top + 6,
                    right: 20,
                    child: const LanguageToggle(),
                  ),
                  Column(
                    children: <Widget>[
                      SizedBox(height: top + 50),
                      Text(l10n.welcome, style: AppText.welcome()),
                      const SizedBox(height: 10),
                      Text(
                        l10n.welcomeTagline,
                        style: AppText.small(color: AppColors.white),
                      ),
                      const SizedBox(height: 15),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: _Card(
                          vm: vm,
                          phone: _phone,
                          email: _email,
                          password: _password,
                          onSubmit: () => _submit(vm),
                        ),
                      ),
                      const Spacer(),
                      const SizedBox(height: 32),
                      const TermsText(),
                      SizedBox(height: (bottom > 0 ? bottom : 16) + 8),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({
    required this.vm,
    required this.phone,
    required this.email,
    required this.password,
    required this.onSubmit,
  });

  final SignInViewModel vm;
  final TextEditingController phone;
  final TextEditingController email;
  final TextEditingController password;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 22, 20, 20),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: AppShadows.modal,
      ),
      child: AutofillGroup(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Text.rich(
              TextSpan(
                style: AppText.xLarge(),
                children: highlightSpans(
                  l10n.signInTitle,
                  l10n.signInHighlight,
                  highlightStyle: const TextStyle(color: AppColors.primary),
                ),
              ),
            ),
            const SizedBox(height: 4),
            Text(l10n.signInSubtitle, style: AppText.small()),
            const SizedBox(height: 14),
            _LoginMethod(useEmail: vm.useEmail, onChanged: vm.setUseEmail),
            const SizedBox(height: 14),
            if (vm.useEmail)
              AppTextField(
                key: const ValueKey<String>('email'),
                label: l10n.email,
                hint: l10n.emailHint,
                controller: email,
                errorText: vm.phoneError,
                onChanged: (_) => vm.clearPhoneError(),
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                autofillHints: const <String>[AutofillHints.email],
                leading: const AppSvg(AppIcons.letterGrey, box: 20),
              )
            else
              AppTextField(
                key: const ValueKey<String>('phone'),
                label: l10n.phoneNumber,
                hint: l10n.phoneHint,
                controller: phone,
                errorText: vm.phoneError,
                onChanged: (_) => vm.clearPhoneError(),
                keyboardType: TextInputType.phone,
                textInputAction: TextInputAction.next,
                autofillHints: const <String>[AutofillHints.telephoneNumber],
                inputFormatters: <TextInputFormatter>[BdPhoneInputFormatter()],
                leading: const AppSvg(AppIcons.phoneGrey, box: 20),
              ),
            const SizedBox(height: 14),
            AppTextField(
              label: l10n.password,
              hint: l10n.passwordHint,
              controller: password,
              errorText: vm.passwordError,
              onChanged: (_) => vm.clearPasswordError(),
              obscure: vm.obscure,
              textInputAction: TextInputAction.done,
              autofillHints: const <String>[AutofillHints.password],
              onSubmitted: (_) => onSubmit(),
              leading: const AppSvg(AppIcons.lockGrey, box: 20),
              showObscureToggle: true,
              onToggleObscure: vm.toggleObscure,
              toggleObscureIcon: PasswordEye(obscured: vm.obscure),
            ),
            const SizedBox(height: 14),
            Align(
              alignment: Alignment.centerRight,
              child: GestureDetector(
                onTap: () => showInfoSheet(
                  context,
                  title: l10n.forgotPassword,
                  body: l10n.forgotPasswordBody,
                  closeLabel: l10n.ok,
                ),
                child: Text(
                  l10n.forgotPassword,
                  style: AppText.smallMedium(color: AppColors.primary),
                ),
              ),
            ),
            const SizedBox(height: 14),
            AppButton(
              label: l10n.signIn,
              height: 52,
              loading: vm.isLoading,
              onPressed: onSubmit,
              trailing: const AppSvg(AppIcons.arrowRightWhite, box: 20),
            ),
            const SizedBox(height: 14),
            Row(
              children: <Widget>[
                const Expanded(
                  child: Divider(height: 1, color: AppColors.stroke),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Text(l10n.newHere, style: AppText.small()),
                ),
                const Expanded(
                  child: Divider(height: 1, color: AppColors.stroke),
                ),
              ],
            ),
            const SizedBox(height: 14),
            AppButton(
              label: l10n.createAccount,
              style: AppButtonStyle.tinted,
              height: 50,
              textStyle: AppText.regularMedium(),
              leading: const AppSvg(
                AppIcons.userPlusRed,
                box: 20,
                alignment: IconAlign.userPlus,
              ),
              onPressed: () => context.push(Routes.createAccount),
            ),
          ],
        ),
      ),
    );
  }
}

/// Phone | Email segmented switch (Figma 4306:8023).
class _LoginMethod extends StatelessWidget {
  const _LoginMethod({required this.useEmail, required this.onChanged});

  final bool useEmail;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    Widget tab(String label, bool email) {
      final selected = useEmail == email;
      return Expanded(
        child: Semantics(
          selected: selected,
          button: true,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => onChanged(email),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              padding: const EdgeInsets.symmetric(vertical: 10),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: selected ? AppColors.primary : const Color(0x00000000),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                label,
                style: AppText.smallMedium(
                  color: selected ? AppColors.white : AppColors.textSecondary,
                ),
              ),
            ),
          ),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: <Widget>[
          tab(l10n.loginPhone, false),
          const SizedBox(width: 4),
          tab(l10n.loginEmail, true),
        ],
      ),
    );
  }
}
