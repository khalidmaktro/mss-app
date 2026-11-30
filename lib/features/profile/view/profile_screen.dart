import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mss_app/core/base/base_view.dart';
import 'package:mss_app/core/di/locator.dart';
import 'package:mss_app/core/localization/language_names.dart';
import 'package:mss_app/core/localization/locale_provider.dart';
import 'package:mss_app/core/routing/routes.dart';
import 'package:mss_app/core/theme/app_assets.dart';
import 'package:mss_app/core/theme/app_colors.dart';
import 'package:mss_app/core/theme/app_shadows.dart';
import 'package:mss_app/core/theme/app_text.dart';
import 'package:mss_app/core/utils/css_gradient.dart';
import 'package:mss_app/core/utils/extensions.dart';
import 'package:mss_app/core/utils/formatters.dart';
import 'package:mss_app/core/widgets/app_card.dart';
import 'package:mss_app/core/widgets/app_feedback.dart';
import 'package:mss_app/core/widgets/app_svg.dart';
import 'package:mss_app/features/profile/view/widgets.dart';
import 'package:mss_app/features/profile/view_model/profile_view_model.dart';
import 'package:provider/provider.dart';

/// Profile tab (Figma 366:3205).
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView<ProfileViewModel>(
      create: (_) => locator<ProfileViewModel>()..init(),
      builder: (context, vm, _) {
        final l10n = context.l10n;
        final bill = vm.openBill;
        final localeCode = context.watch<LocaleProvider>().locale.languageCode;

        return SafeArea(
          bottom: false,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
            children: <Widget>[
              Text(l10n.navProfile, style: AppText.xLarge()),
              const SizedBox(height: 12),
              _CustomerCard(vm: vm),
              const SizedBox(height: 12),
              _Section(
                title: l10n.sectionAccount,
                rows: <_RowData>[
                  _RowData(
                    icon: AppIcons.shopBlue20,
                    tint: AppColors.blue,
                    title: l10n.myShopsDevices,
                    trailing: l10n.shopsCount(vm.shops.length),
                    onTap: () => context.push(Routes.myShops),
                  ),
                  _RowData(
                    icon: AppIcons.walletOrange20,
                    tint: AppColors.orange,
                    align: IconAlign.wallet,
                    title: l10n.billing,
                    trailing: bill == null
                        ? l10n.allPaid
                        : l10n.amountDue(Fmt.taka(bill.amount)),
                    onTap: () => context.push(Routes.billing),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              _Section(
                title: l10n.sectionPreferences,
                rows: <_RowData>[
                  _RowData(
                    icon: AppIcons.globeGreen20,
                    tint: AppColors.green,
                    title: l10n.language,
                    trailing: LanguageNames.native(localeCode),
                    onTap: () => context.push(Routes.language),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              _Section(
                title: l10n.sectionSupport,
                rows: <_RowData>[
                  _RowData(
                    icon: AppIcons.headphonesRed20,
                    tint: AppColors.primary,
                    title: l10n.helpSupport,
                    onTap: () => context.push(Routes.help),
                  ),
                  _RowData(
                    icon: AppIcons.infoPurple20,
                    tint: AppColors.purple,
                    title: l10n.aboutMaktro,
                    onTap: () => context.push(Routes.about),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              AppCard(
                radius: 24,
                padding: const EdgeInsets.symmetric(vertical: 16),
                onTap: () async {
                  final ok = await confirmSheet(
                    context,
                    title: l10n.logOutConfirmTitle,
                    body: l10n.logOutConfirmBody,
                    confirmLabel: l10n.logOut,
                    cancelLabel: l10n.cancel,
                  );
                  if (ok) await vm.signOut();
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    const AppSvg(AppIcons.logoutRed, box: 22),
                    const SizedBox(width: 10),
                    Text(
                      l10n.logOut,
                      style: AppText.medium(color: AppColors.primary),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _CustomerCard extends StatelessWidget {
  const _CustomerCard({required this.vm});

  final ProfileViewModel vm;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final fmt = Fmt.of(context);
    final user = vm.user;
    return CssGradientBox(
      angleDeg: 115.43062954610097,
      colors: const <Color>[
        Color(0xFF1A1D1A),
        Color(0xFF1F171A),
        Color(0xFF6E1233),
      ],
      stops: const <double>[0, 0.44, 0.8],
      borderRadius: BorderRadius.circular(24),
      boxShadow: AppShadows.darkCard,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Stack(
          children: <Widget>[
            const Positioned(
              right: -12,
              top: -70,
              child: AppSvg(AppIcons.profileRing170),
            ),
            const Positioned(
              right: 13,
              top: -45,
              child: AppSvg(AppIcons.profileRing120),
            ),
            const Positioned(
              right: 33,
              top: -25,
              child: AppSvg(AppIcons.profileRing80),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      UserAvatar(user: user, size: 72, border: true),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              user?.name ?? '',
                              style: AppText.xLarge(color: AppColors.white),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 2),
                            StatusPill(
                              label: Fmt.phone(user?.phone ?? ''),
                              textColor: AppColors.white,
                              background: const Color(0x24FFFFFF),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 3,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: _Stat(
                          icon: AppIcons.shopWhite18,
                          value: '${vm.shops.length}',
                          label: l10n.statShops,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _Stat(
                          icon: AppIcons.sirenWhite18,
                          value: '${vm.shops.length}',
                          label: l10n.statDevices,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _Stat(
                          icon: AppIcons.calendarWhite18,
                          align: IconAlign.calendar,
                          value: user == null
                              ? ''
                              : fmt.monthYearShort(user.memberSince),
                          small: true,
                          label: l10n.memberSince,
                        ),
                      ),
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

class _Stat extends StatelessWidget {
  const _Stat({
    required this.icon,
    required this.value,
    required this.label,
    this.small = false,
    this.align = Alignment.center,
  });

  final String icon;
  final String value;
  final String label;
  final bool small;
  final Alignment align;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0x1AFFFFFF),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          SizedBox(
            height: 27,
            child: Row(
              children: <Widget>[
                AppSvg(icon, box: 18, alignment: align),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    value,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: small
                        ? AppText.smallMedium(color: AppColors.white)
                        : AppText.medium(color: AppColors.white),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 4),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              label,
              style: AppText.small(color: AppColors.white600),
              maxLines: 1,
            ),
          ),
        ],
      ),
    );
  }
}

class _RowData {
  const _RowData({
    required this.icon,
    required this.tint,
    required this.title,
    required this.onTap,
    this.trailing,
    this.align = Alignment.center,
  });

  final String icon;
  final Color tint;
  final String title;
  final String? trailing;
  final VoidCallback onTap;
  final Alignment align;
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.rows});

  final String title;
  final List<_RowData> rows;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.only(left: 4),
          child: Text(
            title,
            style: AppText.regularMedium(color: AppColors.textSecondary),
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(22),
            boxShadow: AppShadows.card,
          ),
          child: Column(
            children: <Widget>[
              for (var i = 0; i < rows.length; i++) ...<Widget>[
                if (i > 0) const AppDivider(indent: 70, endIndent: 16),
                _SettingsRow(data: rows[i]),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _SettingsRow extends StatelessWidget {
  const _SettingsRow({required this.data});

  final _RowData data;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: data.onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
        child: Row(
          children: <Widget>[
            IconTile(
              size: 40,
              radius: 13,
              color: AppColors.tint(data.tint),
              child: AppSvg(data.icon, box: 20, alignment: data.align),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                data.title,
                style: AppText.medium(),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (data.trailing != null) ...<Widget>[
              const SizedBox(width: 14),
              Text(data.trailing!, style: AppText.small()),
            ],
            const SizedBox(width: 14),
            const AppSvg(AppIcons.chevronRight, box: 20),
          ],
        ),
      ),
    );
  }
}
