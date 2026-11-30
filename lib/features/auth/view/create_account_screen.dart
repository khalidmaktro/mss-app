import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mss_app/core/base/base_view.dart';
import 'package:mss_app/core/di/locator.dart';
import 'package:mss_app/core/network/api_exception.dart';
import 'package:mss_app/core/theme/app_assets.dart';
import 'package:mss_app/core/theme/app_colors.dart';
import 'package:mss_app/core/theme/app_text.dart';
import 'package:mss_app/core/utils/extensions.dart';
import 'package:mss_app/core/utils/phone_input_formatter.dart';
import 'package:mss_app/core/utils/formatters.dart';
import 'package:mss_app/core/widgets/app_buttons.dart';
import 'package:mss_app/core/widgets/app_card.dart';
import 'package:mss_app/core/widgets/app_feedback.dart';
import 'package:mss_app/core/widgets/app_scaffold.dart';
import 'package:mss_app/core/widgets/app_svg.dart';
import 'package:mss_app/core/widgets/app_text_field.dart';
import 'package:mss_app/core/widgets/page_header.dart';
import 'package:mss_app/features/auth/view/widgets/auth_widgets.dart';
import 'package:mss_app/features/auth/view_model/create_account_view_model.dart';

/// Create Account (Figma 366:4050).
class CreateAccountScreen extends StatefulWidget {
  const CreateAccountScreen({super.key});

  @override
  State<CreateAccountScreen> createState() => _CreateAccountScreenState();
}

class _CreateAccountScreenState extends State<CreateAccountScreen> {
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();

  @override
  void dispose() {
    for (final c in <TextEditingController>[
      _name,
      _phone,
      _email,
      _password,
      _confirm,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _submit(CreateAccountViewModel vm) async {
    FocusScope.of(context).unfocus();
    final l10n = context.l10n;
    final ok = await vm.submit(
      name: _name.text,
      phone: _phone.text,
      email: _email.text,
      password: _password.text,
      confirm: _confirm.text,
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
    final bottom = MediaQuery.paddingOf(context).bottom;
    return AppPage(
      child: BaseView<CreateAccountViewModel>(
        create: (_) => locator<CreateAccountViewModel>(),
        builder: (context, vm, _) => SafeArea(
          bottom: false,
          child: CustomScrollView(
            slivers: <Widget>[
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                sliver: SliverFillRemaining(
                  hasScrollBody: false,
                  child: AutofillGroup(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: <Widget>[
                        LeadingHeader(
                          soft: true,
                          gap: 14,
                          title: Text.rich(
                            TextSpan(
                              style: AppText.large(),
                              children: highlightSpans(
                                l10n.createAccount,
                                l10n.createAccountHighlight,
                                highlightStyle: const TextStyle(
                                  color: AppColors.primary,
                                ),
                              ),
                            ),
                          ),
                          subtitle: l10n.createAccountSubtitle,
                        ),
                        const SizedBox(height: 16),
                        AppCard(
                          radius: 24,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 22,
                          ),
                          child: Column(
                            children: <Widget>[
                              AppTextField(
                                label: l10n.fullName,
                                hint: l10n.fullNameHint,
                                controller: _name,
                                errorText: vm.nameError,
                                textInputAction: TextInputAction.next,
                                textCapitalization: TextCapitalization.words,
                                autofillHints: const <String>[
                                  AutofillHints.name,
                                ],
                                leading: const AppSvg(
                                  AppIcons.userGrey,
                                  box: 20,
                                ),
                              ),
                              const SizedBox(height: 14),
                              AppTextField(
                                label: l10n.phoneNumber,
                                hint: l10n.phoneHint,
                                controller: _phone,
                                errorText: vm.phoneError,
                                onChanged: (_) => vm.clearPhoneError(),
                                keyboardType: TextInputType.phone,
                                textInputAction: TextInputAction.next,
                                autofillHints: const <String>[
                                  AutofillHints.telephoneNumber,
                                ],
                                inputFormatters: <TextInputFormatter>[
                                  BdPhoneInputFormatter(),
                                ],
                                leading: const AppSvg(
                                  AppIcons.phoneGrey,
                                  box: 20,
                                ),
                              ),
                              const SizedBox(height: 14),
                              AppTextField(
                                label: l10n.email,
                                hint: l10n.emailHint,
                                controller: _email,
                                errorText: vm.emailError,
                                keyboardType: TextInputType.emailAddress,
                                textInputAction: TextInputAction.next,
                                autofillHints: const <String>[
                                  AutofillHints.email,
                                ],
                                leading: const AppSvg(
                                  AppIcons.letterGrey,
                                  box: 20,
                                ),
                              ),
                              const SizedBox(height: 14),
                              AppTextField(
                                label: l10n.password,
                                hint: l10n.createPasswordHint,
                                controller: _password,
                                errorText: vm.passwordError,
                                obscure: vm.obscurePassword,
                                textInputAction: TextInputAction.next,
                                autofillHints: const <String>[
                                  AutofillHints.newPassword,
                                ],
                                leading: const AppSvg(
                                  AppIcons.lockGrey,
                                  box: 20,
                                ),
                                showObscureToggle: true,
                                onToggleObscure: vm.togglePassword,
                                toggleObscureIcon: PasswordEye(
                                  obscured: vm.obscurePassword,
                                ),
                              ),
                              const SizedBox(height: 14),
                              AppTextField(
                                label: l10n.confirmPassword,
                                hint: l10n.confirmPasswordHint,
                                controller: _confirm,
                                errorText: vm.confirmError,
                                obscure: vm.obscureConfirm,
                                textInputAction: TextInputAction.done,
                                onSubmitted: (_) => _submit(vm),
                                leading: const AppSvg(
                                  AppIcons.lockGrey,
                                  box: 20,
                                ),
                                showObscureToggle: true,
                                onToggleObscure: vm.toggleConfirm,
                                toggleObscureIcon: PasswordEye(
                                  obscured: vm.obscureConfirm,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                        AppButton(
                          label: l10n.createAccount,
                          height: 52,
                          loading: vm.isLoading,
                          onPressed: () => _submit(vm),
                          trailing: const AppSvg(
                            AppIcons.arrowRightWhite,
                            box: 20,
                          ),
                        ),
                        const Spacer(),
                        const SizedBox(height: 24),
                        const TermsText(),
                        // Design: 24px above the screen edge.
                        SizedBox(height: bottom > 24 ? bottom : 24),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
