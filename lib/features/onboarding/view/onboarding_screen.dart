import 'package:material_ui/material_ui.dart';
import 'package:mss_app/core/base/base_view.dart';
import 'package:mss_app/core/di/locator.dart';
import 'package:mss_app/core/theme/app_assets.dart';
import 'package:mss_app/core/theme/app_colors.dart';
import 'package:mss_app/core/theme/app_shadows.dart';
import 'package:mss_app/core/theme/app_text.dart';
import 'package:mss_app/core/utils/css_gradient.dart';
import 'package:mss_app/core/utils/extensions.dart';
import 'package:mss_app/core/utils/formatters.dart';
import 'package:mss_app/core/widgets/app_buttons.dart';
import 'package:mss_app/core/widgets/app_scaffold.dart';
import 'package:mss_app/core/widgets/app_svg.dart';
import 'package:mss_app/features/onboarding/view_model/onboarding_view_model.dart';

/// Onboarding 1–3 (Figma 366:4130, 366:4158, 366:4185).
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pages = PageController();

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final slides = <_Slide>[
      _Slide(
        image: AppImages.onboarding1,
        imageSize: const Size(440, 595),
        imageAlign: Alignment.center,
        title: l10n.onboarding1Title,
        highlight: l10n.onboarding1Highlight,
        body: l10n.onboarding1Body,
      ),
      _Slide(
        image: AppImages.onboarding2,
        imageSize: const Size(467, 632),
        imageAlign: Alignment.topRight,
        title: l10n.onboarding2Title,
        highlight: l10n.onboarding2Highlight,
        body: l10n.onboarding2Body,
      ),
      _Slide(
        image: AppImages.onboarding3,
        imageSize: const Size(454, 615),
        imageAlign: Alignment.topLeft,
        title: l10n.onboarding3Title,
        highlight: l10n.onboarding3Highlight,
        body: l10n.onboarding3Body,
      ),
    ];

    return AppPage(
      background: false,
      lightStatusBar: true,
      child: BaseView<OnboardingViewModel>(
        create: (_) => locator<OnboardingViewModel>(),
        builder: (context, vm, _) {
          final bottomInset = MediaQuery.paddingOf(context).bottom;
          return LayoutBuilder(
            builder: (context, c) {
              // Image area is 580 of 926 in the design.
              final imageHeight = (c.maxHeight * 580 / 926).clamp(320.0, 580.0);
              return Stack(
                children: <Widget>[
                  PageView.builder(
                    controller: _pages,
                    itemCount: slides.length,
                    onPageChanged: vm.setPage,
                    itemBuilder: (context, i) =>
                        _SlideView(slide: slides[i], imageHeight: imageHeight),
                  ),
                  if (!vm.isLast)
                    Positioned(
                      top: MediaQuery.paddingOf(context).top + 12,
                      right: 20,
                      child: GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: vm.finish,
                        child: Padding(
                          padding: const EdgeInsets.all(4),
                          child: Text(
                            l10n.skip,
                            style: AppText.smallMedium(color: AppColors.white),
                          ),
                        ),
                      ),
                    ),
                  Positioned(
                    left: 24,
                    right: 24,
                    bottom: (bottomInset > 0 ? bottomInset : 0) + 44,
                    child: Row(
                      children: <Widget>[
                        _Dots(count: slides.length, index: vm.page),
                        const Spacer(),
                        CircleIconButton(
                          size: 48,
                          color: AppColors.primary,
                          shadow: AppShadows.brand,
                          semanticLabel: l10n.next,
                          icon: const AppSvg(AppIcons.nextArrow, box: 22),
                          onTap: () {
                            if (vm.isLast) {
                              vm.finish();
                            } else {
                              _pages.nextPage(
                                duration: const Duration(milliseconds: 320),
                                curve: Curves.easeOutCubic,
                              );
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}

class _Slide {
  const _Slide({
    required this.image,
    required this.imageSize,
    required this.imageAlign,
    required this.title,
    required this.highlight,
    required this.body,
  });

  final String image;
  final Size imageSize;
  final Alignment imageAlign;
  final String title;
  final String highlight;
  final String body;
}

class _SlideView extends StatelessWidget {
  const _SlideView({required this.slide, required this.imageHeight});

  final _Slide slide;
  final double imageHeight;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        SizedBox(
          height: imageHeight,
          width: double.infinity,
          child: ClipRRect(
            borderRadius: const BorderRadius.vertical(
              bottom: Radius.circular(40),
            ),
            child: CssGradientBox(
              angleDeg: 134.53526966964927,
              colors: const <Color>[AppColors.primary, AppColors.primaryDark],
              stops: const <double>[0, 0.71429],
              child: LayoutBuilder(
                builder: (context, c) {
                  // Scale the design's oversized image frame to the area.
                  final scale = c.maxWidth / 428;
                  return OverflowBox(
                    maxWidth: double.infinity,
                    maxHeight: double.infinity,
                    alignment: slide.imageAlign,
                    child: Image.asset(
                      slide.image,
                      width: slide.imageSize.width * scale,
                      height: slide.imageSize.height * scale,
                      fit: BoxFit.cover,
                    ),
                  );
                },
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 36, 24, 0),
          child: Column(
            children: <Widget>[
              Text.rich(
                TextSpan(
                  style: AppText.xLarge(),
                  children: highlightSpans(
                    slide.title,
                    slide.highlight,
                    highlightStyle: const TextStyle(color: AppColors.primary),
                  ),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Text(
                slide.body,
                textAlign: TextAlign.center,
                style: AppText.regular(),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Dots extends StatelessWidget {
  const _Dots({required this.count, required this.index});

  final int count;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        for (var i = 0; i < count; i++) ...<Widget>[
          if (i > 0) const SizedBox(width: 6),
          AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            width: i == index ? 22 : 8,
            height: 8,
            decoration: BoxDecoration(
              color: i == index ? AppColors.primary : AppColors.grey50,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        ],
      ],
    );
  }
}
