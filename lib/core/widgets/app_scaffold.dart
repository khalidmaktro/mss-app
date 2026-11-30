import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mss_app/core/widgets/app_background.dart';

/// Standard page: blurred pink background, safe area, 20px side padding,
/// dark status-bar icons.
class AppPage extends StatelessWidget {
  const AppPage({
    super.key,
    required this.child,
    this.background = true,
    this.lightStatusBar = false,
    this.bottomNavigationBar,
    this.resizeToAvoidBottomInset = true,
  });

  final Widget child;
  final bool background;
  final bool lightStatusBar;
  final Widget? bottomNavigationBar;
  final bool resizeToAvoidBottomInset;

  @override
  Widget build(BuildContext context) {
    final overlay = lightStatusBar
        ? SystemUiOverlayStyle.light.copyWith(
            statusBarColor: const Color(0x00000000),
          )
        : SystemUiOverlayStyle.dark.copyWith(
            statusBarColor: const Color(0x00000000),
          );
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: overlay,
      child: Scaffold(
        backgroundColor: const Color(0xFFFFFFFF),
        resizeToAvoidBottomInset: resizeToAvoidBottomInset,
        bottomNavigationBar: bottomNavigationBar,
        body: background ? AppBackground(child: child) : child,
      ),
    );
  }
}

/// Scrollable body with the design's standard insets (20 side, 16 top).
class PageBody extends StatelessWidget {
  const PageBody({
    super.key,
    required this.children,
    this.gap = 16,
    this.padding = const EdgeInsets.fromLTRB(20, 16, 20, 24),
    this.onRefresh,
  });

  final List<Widget> children;
  final double gap;
  final EdgeInsets padding;
  final Future<void> Function()? onRefresh;

  @override
  Widget build(BuildContext context) {
    final spaced = <Widget>[];
    for (var i = 0; i < children.length; i++) {
      if (i > 0) spaced.add(SizedBox(height: gap));
      spaced.add(children[i]);
    }
    final list = ListView(
      padding: padding,
      physics: const AlwaysScrollableScrollPhysics(
        parent: BouncingScrollPhysics(),
      ),
      children: spaced,
    );
    return SafeArea(
      bottom: false,
      child: onRefresh == null
          ? list
          : RefreshIndicator(
              color: const Color(0xFFD8184C),
              onRefresh: onRefresh!,
              child: list,
            ),
    );
  }
}
