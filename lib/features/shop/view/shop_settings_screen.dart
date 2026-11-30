import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mss_app/core/base/base_view.dart';
import 'package:mss_app/core/di/locator.dart';
import 'package:mss_app/core/network/api_exception.dart';
import 'package:mss_app/core/theme/app_assets.dart';
import 'package:mss_app/core/theme/app_colors.dart';
import 'package:mss_app/core/theme/app_shadows.dart';
import 'package:mss_app/core/theme/app_text.dart';
import 'package:mss_app/core/utils/css_gradient.dart';
import 'package:mss_app/core/utils/extensions.dart';
import 'package:mss_app/core/utils/formatters.dart';
import 'package:mss_app/core/utils/phone_input_formatter.dart';
import 'package:mss_app/core/widgets/app_buttons.dart';
import 'package:mss_app/core/widgets/app_card.dart';
import 'package:mss_app/core/widgets/dashed_border.dart';
import 'package:mss_app/core/widgets/app_feedback.dart';
import 'package:mss_app/core/widgets/app_scaffold.dart';
import 'package:mss_app/core/widgets/app_svg.dart';
import 'package:mss_app/core/widgets/app_text_field.dart';
import 'package:mss_app/core/widgets/page_header.dart';
import 'package:mss_app/features/schedule/view/schedule_widgets.dart';
import 'package:mss_app/features/shop/view_model/shop_settings_view_model.dart';

/// Shop settings (Figma 4306:9615).
class ShopSettingsScreen extends StatefulWidget {
  const ShopSettingsScreen({super.key, required this.shopId});

  final String shopId;

  @override
  State<ShopSettingsScreen> createState() => _ShopSettingsScreenState();
}

class _ShopSettingsScreenState extends State<ShopSettingsScreen> {
  final _name = TextEditingController();
  final _address = TextEditingController();
  bool _filled = false;

  @override
  void dispose() {
    _name.dispose();
    _address.dispose();
    super.dispose();
  }

  Future<void> _addNumber(ShopSettingsViewModel vm) async {
    final l10n = context.l10n;
    final ctrl = TextEditingController();
    String? error;
    await showAppSheet<void>(
      context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheet) => Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Text(l10n.addNumberTitle, style: AppText.large()),
            const SizedBox(height: 16),
            AppTextField(
              label: l10n.phoneNumber,
              hint: l10n.phoneHint,
              controller: ctrl,
              errorText: error,
              keyboardType: TextInputType.phone,
              inputFormatters: <TextInputFormatter>[BdPhoneInputFormatter()],
              leading: const AppSvg(AppIcons.phoneGrey, box: 20),
              onChanged: (_) {
                if (error != null) setSheet(() => error = null);
              },
            ),
            const SizedBox(height: 20),
            AppButton(
              label: l10n.add,
              height: 52,
              onPressed: () {
                final err = vm.addNumber(ctrl.text, l10n);
                if (err != null) {
                  setSheet(() => error = err);
                } else {
                  Navigator.of(ctx).pop();
                }
              },
            ),
          ],
        ),
      ),
    );
    ctrl.dispose();
  }

  Future<void> _save(ShopSettingsViewModel vm) async {
    FocusScope.of(context).unfocus();
    final l10n = context.l10n;
    final ok = await vm.save(
      name: _name.text,
      address: _address.text,
      l10n: l10n,
    );
    if (!mounted) return;
    if (ok) {
      showAppSnack(context, l10n.settingsSaved);
      context.pop();
    } else if (vm.hasError) {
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
    return AppPage(
      child: BaseView<ShopSettingsViewModel>(
        create: (_) => locator<ShopSettingsViewModel>(param1: widget.shopId),
        builder: (context, vm, _) {
          final shop = vm.shop;
          if (!_filled && shop != null) {
            _filled = true;
            _name.text = shop.name;
            _address.text = shop.address;
          }
          return PageBody(
            gap: 14,
            children: <Widget>[
              CenteredHeader(title: l10n.shopSettings),
              _ShopInfoHero(vm: vm, name: _name, address: _address),
              Row(
                children: <Widget>[
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(l10n.alarmCallNumbers, style: AppText.large()),
                        const SizedBox(height: 2),
                        Text(l10n.alarmCallSubtitle, style: AppText.small()),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  StatusPill(
                    label: l10n.numbersCount(
                      vm.totalNumbers,
                      ShopSettingsViewModel.maxNumbers,
                    ),
                    textColor: AppColors.primary,
                    background: AppColors.tint(AppColors.primary),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    textStyle: const TextStyle(
                      fontFamily: AppText.urbanist,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
              Column(
                children: <Widget>[
                  _NumberCard(
                    label: l10n.loginNumber,
                    number: vm.loginNumber,
                    trailing: StatusPill(
                      label: l10n.primary,
                      textColor: AppColors.green,
                      background: AppColors.tint(AppColors.green),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      leading: const AppSvg(AppIcons.lockGreen14, box: 14),
                      textStyle: const TextStyle(
                        fontFamily: AppText.urbanist,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        height: 1.5,
                      ),
                    ),
                  ),
                  for (var i = 0; i < vm.numbers.length; i++) ...<Widget>[
                    const SizedBox(height: 12),
                    _NumberCard(
                      label: l10n.simN(i + 2),
                      number: vm.numbers[i],
                      trailing: Semantics(
                        button: true,
                        label: l10n.removeNumber,
                        child: Pressable(
                          onTap: () => vm.removeNumber(vm.numbers[i]),
                          child: IconTile(
                            size: 38,
                            radius: 14,
                            color: AppColors.tint(AppColors.primary),
                            child: const AppSvg(AppIcons.trashRed, box: 20),
                          ),
                        ),
                      ),
                    ),
                  ],
                  if (vm.canAddNumber) ...<Widget>[
                    const SizedBox(height: 12),
                    Pressable(
                      onTap: () => _addNumber(vm),
                      child: CustomPaint(
                        foregroundPainter: const DashedRRectPainter(
                          color: AppColors.primary,
                          strokeWidth: 1.2,
                          radius: 22,
                        ),
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          decoration: BoxDecoration(
                            color: const Color(0x99FFFFFF),
                            borderRadius: BorderRadius.circular(22),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: <Widget>[
                              const AppSvg(AppIcons.addCircleRed, box: 22),
                              const SizedBox(width: 8),
                              Text(
                                l10n.addAnotherNumber,
                                style: AppText.regularMedium(
                                  color: AppColors.primary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: Localizations.localeOf(context).languageCode == 'bn'
                        ? Text(
                            l10n.callNumbersNote,
                            style: AppText.bangla(size: 13, height: 1.3),
                          )
                        : BanglaHint((bn) => bn.callNumbersNote, size: 13),
                  ),
                ],
              ),
              AppButton(
                label: l10n.saveChanges,
                height: 62,
                radius: 18,
                shadow: const <BoxShadow>[],
                loading: vm.isLoading,
                textStyle: AppText.large().copyWith(
                  fontWeight: FontWeight.w600,
                ),
                onPressed: () => _save(vm),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _ShopInfoHero extends StatelessWidget {
  const _ShopInfoHero({
    required this.vm,
    required this.name,
    required this.address,
  });

  final ShopSettingsViewModel vm;
  final TextEditingController name;
  final TextEditingController address;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ClipRRect(
      borderRadius: BorderRadius.circular(28),
      child: CssGradientBox(
        angleDeg: 140.7467993032173,
        colors: const <Color>[Color(0xFFED3366), Color(0xFF8C0A33)],
        stops: const <double>[0, 0.70922],
        child: Stack(
          children: <Widget>[
            const Positioned(
              right: -32,
              top: -60,
              child: AppSvg(AppIcons.settingsDeco150),
            ),
            const Positioned(
              left: -40,
              bottom: -40,
              child: AppSvg(AppIcons.settingsDeco110),
            ),
            Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      Container(
                        width: 52,
                        height: 52,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: const AppSvg(AppIcons.shopRed28, box: 28),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              l10n.shopInfo,
                              style: AppText.large(color: AppColors.white),
                            ),
                            const SizedBox(height: 2),
                            Opacity(
                              opacity: 0.8,
                              child: Text(
                                l10n.shopInfoSubtitle,
                                style: AppText.small(color: AppColors.white),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  _HeroField(
                    label: l10n.shopName,
                    icon: AppIcons.shopWhite20,
                    controller: name,
                    error: vm.nameError,
                  ),
                  const SizedBox(height: 14),
                  _HeroField(
                    label: l10n.addressLabel,
                    icon: AppIcons.pinWhite20,
                    controller: address,
                    error: vm.addressError,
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

/// Translucent white input on the pink hero.
class _HeroField extends StatelessWidget {
  const _HeroField({
    required this.label,
    required this.icon,
    required this.controller,
    this.error,
  });

  final String label;
  final String icon;
  final TextEditingController controller;
  final String? error;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Opacity(
          opacity: 0.85,
          child: Text(
            label,
            style: AppText.smallMedium(color: AppColors.white),
          ),
        ),
        const SizedBox(height: 6),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: const Color(0x2EFFFFFF),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: error != null ? AppColors.white : const Color(0x52FFFFFF),
            ),
          ),
          child: Row(
            children: <Widget>[
              AppSvg(icon, box: 20),
              const SizedBox(width: 10),
              Expanded(
                child: TextField(
                  controller: controller,
                  textCapitalization: TextCapitalization.words,
                  cursorColor: AppColors.white,
                  style: AppText.regularMedium(color: AppColors.white),
                  decoration: const InputDecoration.collapsed(hintText: ''),
                ),
              ),
            ],
          ),
        ),
        if (error != null) ...<Widget>[
          const SizedBox(height: 4),
          Text(
            error!,
            style: AppText.small(color: AppColors.white).copyWith(fontSize: 13),
          ),
        ],
      ],
    );
  }
}

class _NumberCard extends StatelessWidget {
  const _NumberCard({
    required this.label,
    required this.number,
    required this.trailing,
  });

  final String label;
  final String number;
  final Widget trailing;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 12, 14, 12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: AppShadows.card,
      ),
      child: Row(
        children: <Widget>[
          IconTile(
            size: 46,
            radius: 16,
            color: AppColors.tint(AppColors.primary),
            child: const AppSvg(
              AppIcons.callRed,
              box: 22,
              alignment: Alignment(0.083, -0.083),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  label,
                  style: const TextStyle(
                    fontFamily: AppText.urbanist,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    height: 1.5,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 1),
                Text(Fmt.phone(number), style: AppText.large()),
              ],
            ),
          ),
          trailing,
        ],
      ),
    );
  }
}
