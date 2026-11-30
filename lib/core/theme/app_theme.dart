import 'package:material_ui/material_ui.dart';
import 'package:mss_app/core/theme/app_colors.dart';
import 'package:mss_app/core/theme/app_text.dart';

abstract final class AppTheme {
  static ThemeData get light => ThemeData(
    fontFamily: AppText.outfit,
    fontFamilyFallback: AppText.fallback,
    scaffoldBackgroundColor: AppColors.white,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      primary: AppColors.primary,
      surface: AppColors.white,
    ),
    textSelectionTheme: TextSelectionThemeData(
      cursorColor: AppColors.primary,
      selectionColor: AppColors.primary.withValues(alpha: 0.2),
      selectionHandleColor: AppColors.primary,
    ),
    splashFactory: NoSplash.splashFactory,
    highlightColor: const Color(0x00000000),
    dividerTheme: const DividerThemeData(color: AppColors.stroke, thickness: 1),
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: AppColors.white,
      surfaceTintColor: Color(0x00000000),
    ),
  );
}
