import 'dart:ui' as ui;

import 'package:flutter/widgets.dart';
import 'package:mss_app/core/theme/app_assets.dart';
import 'package:mss_app/core/widgets/app_svg.dart';

/// The soft pink page background used across the app: four brand-red
/// ellipses under a 300px blur and a 72 % white wash (Figma 366:2626–2630).
class AppBackground extends StatelessWidget {
  const AppBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: const Color(0xFFFFFFFF),
      child: Stack(
        fit: StackFit.expand,
        children: <Widget>[
          Positioned.fill(
            child: LayoutBuilder(
              builder: (context, c) {
                final w = c.maxWidth;
                return ImageFiltered(
                  imageFilter: ui.ImageFilter.blur(
                    sigmaX: 150,
                    sigmaY: 150,
                    tileMode: TileMode.decal,
                  ),
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: <Widget>[
                      Positioned(
                        left: w * 0.6 + 23.2,
                        top: 84,
                        child: const AppSvg(AppIcons.bgEllipseLarge),
                      ),
                      const Positioned(
                        left: -26,
                        top: 183,
                        child: AppSvg(AppIcons.bgEllipseSmallA),
                      ),
                      const Positioned(
                        left: -43,
                        top: 754,
                        child: AppSvg(AppIcons.bgEllipseLarge),
                      ),
                      Positioned(
                        left: w * 0.4 + 64.8,
                        top: 499,
                        child: const AppSvg(AppIcons.bgEllipseSmallB),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          const Positioned.fill(child: ColoredBox(color: Color(0xB8FFFFFF))),
          child,
        ],
      ),
    );
  }
}
