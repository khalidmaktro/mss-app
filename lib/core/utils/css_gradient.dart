import 'dart:math' as math;

import 'package:flutter/widgets.dart';

/// Builds a [LinearGradient] equivalent to CSS `linear-gradient(<angle>deg, …)`
/// for a box of [size]. CSS measures the angle in pixel space and stretches
/// the gradient line to the box corners, which [Alignment] alone can't express.
LinearGradient cssLinearGradient({
  required double angleDeg,
  required Size size,
  required List<Color> colors,
  List<double>? stops,
}) {
  final rad = angleDeg * math.pi / 180;
  final dx = math.sin(rad);
  final dy = -math.cos(rad);
  final w = size.width <= 0 ? 1.0 : size.width;
  final h = size.height <= 0 ? 1.0 : size.height;
  final halfLength = ((w * dx).abs() + (h * dy).abs()) / 2;
  final ax = dx * halfLength / (w / 2);
  final ay = dy * halfLength / (h / 2);
  return LinearGradient(
    begin: Alignment(-ax, -ay),
    end: Alignment(ax, ay),
    colors: colors,
    stops: stops,
  );
}

/// A box painted with a CSS-accurate linear gradient.
class CssGradientBox extends StatelessWidget {
  const CssGradientBox({
    super.key,
    required this.angleDeg,
    required this.colors,
    this.stops,
    this.borderRadius,
    this.boxShadow,
    this.child,
  });

  final double angleDeg;
  final List<Color> colors;
  final List<double>? stops;
  final BorderRadius? borderRadius;
  final List<BoxShadow>? boxShadow;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _CssGradientPainter(
        angleDeg: angleDeg,
        colors: colors,
        stops: stops,
        borderRadius: borderRadius ?? BorderRadius.zero,
        boxShadow: boxShadow ?? const <BoxShadow>[],
      ),
      child: child,
    );
  }
}

class _CssGradientPainter extends CustomPainter {
  _CssGradientPainter({
    required this.angleDeg,
    required this.colors,
    required this.stops,
    required this.borderRadius,
    required this.boxShadow,
  });

  final double angleDeg;
  final List<Color> colors;
  final List<double>? stops;
  final BorderRadius borderRadius;
  final List<BoxShadow> boxShadow;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final rrect = borderRadius.toRRect(rect);
    for (final shadow in boxShadow) {
      canvas.drawRRect(
        rrect.shift(shadow.offset).inflate(shadow.spreadRadius),
        shadow.toPaint(),
      );
    }
    final gradient = cssLinearGradient(
      angleDeg: angleDeg,
      size: size,
      colors: colors,
      stops: stops,
    );
    canvas.drawRRect(rrect, Paint()..shader = gradient.createShader(rect));
  }

  @override
  bool shouldRepaint(_CssGradientPainter old) =>
      old.angleDeg != angleDeg ||
      old.colors != colors ||
      old.borderRadius != borderRadius;
}
