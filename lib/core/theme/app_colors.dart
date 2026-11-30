import 'package:flutter/widgets.dart';

/// Colour tokens from the Figma file (LORD RAIN – APP / Customer App).
abstract final class AppColors {
  static const Color primary = Color(0xFFD8184C);
  static const Color primaryDark = Color(0xFF6C0822);
  static const Color red50 = Color(0xFFFBE8ED);

  static const Color text = Color(0xFF0C0C0C);
  static const Color textSecondary = Color(0xFF7D7D7D);
  static const Color white = Color(0xFFFFFFFF);
  static const Color white600 = Color(0xFFCBCBCB);
  static const Color white500 = Color(0xFFDFDFDF);
  static const Color grey50 = Color(0xFFE9E9E9);
  static const Color stroke = Color(0xFFE0E0E0);
  static const Color cardBackground = Color(0xFFF4F4F4);
  static const Color buttonBlack = Color(0xFF1A1D1A);

  static const Color blue = Color(0xFF2A6DE4);
  static const Color green = Color(0xFF2FBF71);
  static const Color orange = Color(0xFFDB643D);
  static const Color purple = Color(0xFF4C2D7C);

  /// 10 % tints used behind icon tiles and status pills.
  static Color tint(Color color) => color.withValues(alpha: 0.1);

  /// Dark protection / profile card gradients.
  static const LinearGradient protectionCard = LinearGradient(
    begin: Alignment(-0.89, -0.45),
    end: Alignment(0.89, 0.45),
    colors: <Color>[Color(0xFF1A1D1A), Color(0xFF1F171A), Color(0xFF53001E)],
    stops: <double>[0, 0.41163, 0.8],
  );

  static const LinearGradient profileCard = LinearGradient(
    begin: Alignment(-0.9, -0.43),
    end: Alignment(0.9, 0.43),
    colors: <Color>[Color(0xFF1A1D1A), Color(0xFF1F171A), Color(0xFF6E1233)],
    stops: <double>[0, 0.44, 0.8],
  );

  static const LinearGradient onboardingImage = LinearGradient(
    begin: Alignment(-0.7, -0.71),
    end: Alignment(0.7, 0.71),
    colors: <Color>[primary, primaryDark],
    stops: <double>[0, 0.71429],
  );
}
