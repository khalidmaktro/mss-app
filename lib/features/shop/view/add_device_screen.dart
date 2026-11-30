import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mss_app/core/base/base_view.dart';
import 'package:mss_app/core/di/locator.dart';
import 'package:mss_app/core/network/api_exception.dart';
import 'package:mss_app/core/routing/routes.dart';
import 'package:mss_app/core/theme/app_assets.dart';
import 'package:mss_app/core/theme/app_colors.dart';
import 'package:mss_app/core/theme/app_text.dart';
import 'package:mss_app/core/utils/extensions.dart';
import 'package:mss_app/core/widgets/app_buttons.dart';
import 'package:mss_app/core/widgets/app_feedback.dart';
import 'package:mss_app/core/widgets/app_scaffold.dart';
import 'package:mss_app/core/widgets/app_svg.dart';
import 'package:mss_app/core/widgets/app_text_field.dart';
import 'package:mss_app/core/widgets/page_header.dart';
import 'package:mss_app/features/shop/view_model/add_device_view_model.dart';

/// Add Device (Figma 366:3918).
class AddDeviceScreen extends StatefulWidget {
  const AddDeviceScreen({super.key});

  @override
  State<AddDeviceScreen> createState() => _AddDeviceScreenState();
}

class _AddDeviceScreenState extends State<AddDeviceScreen> {
  final _name = TextEditingController();
  final _address = TextEditingController();
  final _imei = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _address.dispose();
    _imei.dispose();
    super.dispose();
  }

  Future<void> _scan() async {
    final code = await context.push<String>(Routes.scanImei);
    if (code != null && mounted) {
      _imei.text = code.replaceAll(RegExp(r'\D'), '');
    }
  }

  Future<void> _submit(AddDeviceViewModel vm) async {
    FocusScope.of(context).unfocus();
    final l10n = context.l10n;
    final shop = await vm.submit(
      name: _name.text,
      address: _address.text,
      imei: _imei.text,
      l10n: l10n,
    );
    if (!mounted) return;
    if (shop != null) {
      showAppSnack(context, l10n.deviceAdded(shop.name));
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
      child: BaseView<AddDeviceViewModel>(
        create: (_) => locator<AddDeviceViewModel>(),
        builder: (context, vm, _) => SafeArea(
          child: CustomScrollView(
            slivers: <Widget>[
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                sliver: SliverFillRemaining(
                  hasScrollBody: false,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      LeadingHeader(
                        soft: true,
                        title: Text(l10n.addDevice, style: AppText.large()),
                      ),
                      const SizedBox(height: 20),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 14,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.red50,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          children: <Widget>[
                            const AppSvg(AppIcons.shieldRed, box: 24),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                l10n.addDeviceInfo,
                                style: AppText.small(color: AppColors.text),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      AppTextField(
                        label: l10n.shopName,
                        hint: l10n.shopNameHint,
                        controller: _name,
                        variant: AppFieldVariant.outlined,
                        errorText: vm.nameError,
                        textInputAction: TextInputAction.next,
                        textCapitalization: TextCapitalization.words,
                        leading: const AppSvg(AppIcons.fieldShop, box: 22),
                      ),
                      const SizedBox(height: 16),
                      AppTextField(
                        label: l10n.shopAddress,
                        hint: l10n.shopAddressHint,
                        controller: _address,
                        variant: AppFieldVariant.outlined,
                        errorText: vm.addressError,
                        textInputAction: TextInputAction.next,
                        textCapitalization: TextCapitalization.words,
                        leading: const AppSvg(AppIcons.fieldMap, box: 22),
                      ),
                      const SizedBox(height: 16),
                      AppTextField(
                        label: l10n.deviceImei,
                        hint: l10n.imeiHint,
                        controller: _imei,
                        variant: AppFieldVariant.outlined,
                        errorText: vm.imeiError,
                        helperText: l10n.imeiHelper,
                        keyboardType: TextInputType.number,
                        textInputAction: TextInputAction.done,
                        inputFormatters: <TextInputFormatter>[
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(15),
                        ],
                        onSubmitted: (_) => _submit(vm),
                        leading: const AppSvg(AppIcons.fieldMobile, box: 22),
                        trailing: Semantics(
                          button: true,
                          label: l10n.scanImei,
                          child: GestureDetector(
                            onTap: _scan,
                            child: const AppSvg(AppIcons.scan, box: 22),
                          ),
                        ),
                      ),
                      const Spacer(),
                      const SizedBox(height: 20),
                      AppButton(
                        label: l10n.addDevice,
                        height: 56,
                        loading: vm.isLoading,
                        onPressed: () => _submit(vm),
                      ),
                      const SizedBox(height: 24),
                    ],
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
