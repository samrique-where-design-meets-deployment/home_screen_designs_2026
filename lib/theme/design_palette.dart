import 'package:flutter/material.dart';

class DesignPalette {
  const DesignPalette({
    required this.bg,
    required this.surface,
    required this.ink,
    required this.accent,
    required this.muted,
  });
  final Color bg, surface, ink, accent, muted;
}
