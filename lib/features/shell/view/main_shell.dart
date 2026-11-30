import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mss_app/core/theme/app_assets.dart';
import 'package:mss_app/core/utils/extensions.dart';
import 'package:mss_app/core/widgets/app_bottom_nav.dart';
import 'package:mss_app/core/widgets/app_scaffold.dart';

/// Hosts the Home / Activity / Profile tabs with the design's bottom nav.
class MainShell extends StatelessWidget {
  const MainShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AppPage(
      bottomNavigationBar: AppBottomNav(
        currentIndex: navigationShell.currentIndex,
        onTap: (i) => navigationShell.goBranch(
          i,
          initialLocation: i == navigationShell.currentIndex,
        ),
        items: <NavItemData>[
          NavItemData(
            label: l10n.navHome,
            icon: AppIcons.navHome,
            activeIcon: AppIcons.navHomeActive,
          ),
          NavItemData(
            label: l10n.navActivity,
            icon: AppIcons.navActivity,
            activeIcon: AppIcons.navActivityActive,
          ),
          NavItemData(
            label: l10n.navProfile,
            icon: AppIcons.navProfile,
            activeIcon: AppIcons.navProfileActive,
          ),
        ],
      ),
      child: navigationShell,
    );
  }
}
