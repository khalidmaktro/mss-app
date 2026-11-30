import 'package:flutter/widgets.dart';
import 'package:mss_app/core/theme/app_colors.dart';

/// Text styles from the Figma type scale (Outfit, line-height 1.5).
abstract final class AppText {
  static const String outfit = 'Outfit';
  static const String urbanist = 'Urbanist';

  /// Bangla script isn't in Outfit: the design sets Bangla in Hind Siliguri
  /// (Noto Sans Bengali covers anything Hind lacks, e.g. ৳ in some weights).
  static const List<String> fallback = <String>[
    'HindSiliguri',
    'NotoSansBengali',
  ];

  /// Explicit Bangla style for the bilingual helper lines in the design.
  static TextStyle bangla({
    double size = 14,
    double? height,
    FontWeight weight = FontWeight.w500,
    Color color = AppColors.textSecondary,
  }) => TextStyle(
    fontFamily: 'HindSiliguri',
    fontFamilyFallback: const <String>['NotoSansBengali'],
    fontSize: size,
    fontWeight: weight,
    height: height ?? 1.5,
    leadingDistribution: TextLeadingDistribution.even,
    color: color,
  );

  static TextStyle _o(double size, FontWeight weight, Color color) => TextStyle(
    fontFamily: outfit,
    fontFamilyFallback: fallback,
    fontSize: size,
    fontWeight: weight,
    height: 1.5,
    leadingDistribution: TextLeadingDistribution.even,
    color: color,
  );

  // Body Small (14)
  static TextStyle small({Color color = AppColors.textSecondary}) =>
      _o(14, FontWeight.w400, color);
  static TextStyle smallMedium({Color color = AppColors.text}) =>
      _o(14, FontWeight.w500, color);

  // Body Regular (16)
  static TextStyle regular({Color color = AppColors.textSecondary}) =>
      _o(16, FontWeight.w400, color);
  static TextStyle regularMedium({Color color = AppColors.text}) =>
      _o(16, FontWeight.w500, color);
  static TextStyle regularSemiBold({Color color = AppColors.text}) =>
      _o(16, FontWeight.w600, color);

  // Body Medium (18)
  static TextStyle medium({Color color = AppColors.text}) =>
      _o(18, FontWeight.w500, color);
  static TextStyle mediumSemiBold({Color color = AppColors.text}) =>
      _o(18, FontWeight.w600, color);

  // Body Large (20)
  static TextStyle large({Color color = AppColors.text}) =>
      _o(20, FontWeight.w500, color);

  // Body Extra Large (24)
  static TextStyle xLarge({Color color = AppColors.text}) =>
      _o(24, FontWeight.w500, color);

  static TextStyle amountLarge({Color color = AppColors.white}) =>
      _o(40, FontWeight.w600, color);

  static TextStyle welcome() => const TextStyle(
    fontFamily: outfit,
    fontFamilyFallback: fallback,
    fontSize: 48,
    fontWeight: FontWeight.w500,
    height: 56 / 48,
    color: AppColors.white,
  );

  /// Bottom navigation labels (Urbanist SemiBold 14).
  static TextStyle nav({required Color color}) => TextStyle(
    fontFamily: urbanist,
    fontFamilyFallback: fallback,
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 1.5,
    leadingDistribution: TextLeadingDistribution.even,
    color: color,
  );
}
