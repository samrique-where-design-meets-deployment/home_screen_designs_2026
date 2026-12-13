import 'package:flutter/material.dart';

import '../theme/design_palette.dart';

class ScreenSpec {
  const ScreenSpec({
    required this.brand,
    required this.badge,
    required this.kicker,
    required this.title,
    required this.subtitle,
    required this.section,
    required this.items,
    required this.nav,
    required this.icons,
    required this.palette,
    this.hero,
    this.kind = 'editorial',
    this.featureTitle,
    this.featureSubtitle,
    this.action,
  });

  final String brand, badge, kicker, title, subtitle, section, kind;
  final List<String> items, nav;
  final List<IconData> icons;
  final DesignPalette palette;
  Color get bg => palette.bg;
  Color get surface => palette.surface;
  Color get ink => palette.ink;
  Color get accent => palette.accent;
  Color get muted => palette.muted;
  final String? hero, featureTitle, featureSubtitle, action;
}
