import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Renders a Figma-exported SVG at its intrinsic size, centred (or aligned)
/// inside a square [box] — mirroring how Figma frames its icon groups.
class AppSvg extends StatelessWidget {
  const AppSvg(
    this.asset, {
    super.key,
    this.box,
    this.alignment = Alignment.center,
  });

  final String asset;

  /// Size of the icon frame in Figma (e.g. 20, 22, 24). Null = intrinsic.
  final double? box;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    final svg = SvgPicture.asset(asset);
    if (box == null) return svg;
    return SizedBox.square(
      dimension: box,
      child: OverflowBox(
        // Loose constraints: draw at the SVG's own size, never stretched to
        // the frame (the frame only positions it).
        minWidth: 0,
        minHeight: 0,
        maxWidth: double.infinity,
        maxHeight: double.infinity,
        alignment: alignment,
        child: svg,
      ),
    );
  }
}

/// Alignments for Figma icons whose vector group isn't centred in its frame.
abstract final class IconAlign {
  /// wi-fi-router: inset 8.33 / 8.33 / 20.83 / 8.33.
  static const Alignment router = Alignment(0, -0.125);

  /// wallet-money: inset 12.5 / 8.33 / 8.33 / 8.33.
  static const Alignment wallet = Alignment(0, 0.0417);

  /// calendar: inset 10.42 / 8.33 / 8.33 / 8.33.
  static const Alignment calendar = Alignment(0, 0.0208);

  /// userplus: inset 8.33 / 8.33 / 8.33 / 16.67.
  static const Alignment userPlus = Alignment(0.0833, 0);
}
