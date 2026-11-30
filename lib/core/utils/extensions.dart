import 'package:material_ui/material_ui.dart';
import 'package:mss_app/core/localization/l10n/app_localizations.dart';

extension BuildContextX on BuildContext {
  /// Short access to generated localizations: `context.l10n.homeTitle`.
  AppLocalizations get l10n => AppLocalizations.of(this);

  ThemeData get theme => Theme.of(this);

  ColorScheme get colors => Theme.of(this).colorScheme;
}
