import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mss_app/core/di/locator.dart';
import 'package:mss_app/core/localization/l10n/app_localizations.dart';
import 'package:mss_app/core/localization/locale_provider.dart';
import 'package:mss_app/core/theme/app_theme.dart';
import 'package:mss_app/core/utils/extensions.dart';
import 'package:provider/provider.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    final locale = context.watch<LocaleProvider>().locale;

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      onGenerateTitle: (context) => context.l10n.appTitle,
      theme: AppTheme.light,
      // The design is light-only.
      themeMode: ThemeMode.light,
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      // Not `AppLocalizations.localizationsDelegates`: that list uses
      // flutter_localizations' delegate for the deprecated
      // `package:flutter/material.dart`. Widgets from `package:material_ui`
      // need material_ui's own GlobalMaterialLocalizations.
      localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
        AppLocalizations.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],
      routerConfig: locator<GoRouter>(),
    );
  }
}
