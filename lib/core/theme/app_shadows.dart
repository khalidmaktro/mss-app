import 'package:flutter/widgets.dart';

/// Shadow tokens. Figma "radius" maps to Flutter `blurRadius`.
abstract final class AppShadows {
  /// Shadow/Card — cards, list groups, circle buttons.
  static const List<BoxShadow> card = <BoxShadow>[
    BoxShadow(color: Color(0x1A000000), offset: Offset(0, 6), blurRadius: 24),
  ];

  /// Shadow/Card Soft — inputs and back button on form screens.
  static const List<BoxShadow> soft = <BoxShadow>[
    BoxShadow(color: Color(0x12000000), offset: Offset(0, 4), blurRadius: 16),
  ];

  /// Shadow/Brand CTA — primary buttons, add button, current bill.
  static const List<BoxShadow> brand = <BoxShadow>[
    BoxShadow(color: Color(0x4DD9174D), offset: Offset(0, 8), blurRadius: 24),
  ];

  /// Logo circle on About.
  static const List<BoxShadow> logo = <BoxShadow>[
    BoxShadow(color: Color(0x4DD9174D), offset: Offset(0, 8), blurRadius: 20),
  ];

  /// Shadow/Modal — sign-in card.
  static const List<BoxShadow> modal = <BoxShadow>[
    BoxShadow(
      color: Color(0x2E000000),
      offset: Offset(0, 24),
      blurRadius: 60,
      spreadRadius: -8,
    ),
  ];

  /// Profile customer card.
  static const List<BoxShadow> darkCard = <BoxShadow>[
    BoxShadow(color: Color(0x2E000000), offset: Offset(0, 8), blurRadius: 24),
  ];

  /// Bottom navigation bar (shadow cast upwards).
  static const List<BoxShadow> nav = <BoxShadow>[
    BoxShadow(color: Color(0x0F000000), offset: Offset(0, -4), blurRadius: 16),
  ];
}
