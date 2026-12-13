import 'package:flutter/material.dart';

import '../state/design_gallery_controller.dart';
import '../theme/design_palette.dart';

class DesignActionButton extends StatelessWidget {
  const DesignActionButton({
    super.key,
    required this.label,
    required this.palette,
    required this.controller,
    required this.screenIndex,
  });

  final String label;
  final DesignPalette palette;
  final DesignGalleryController controller;
  final int screenIndex;

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: controller,
    builder: (context, _) => Material(
      color: palette.accent,
      borderRadius: BorderRadius.circular(28),
      child: InkWell(
        onTap: () => controller.toggleAction(screenIndex),
        borderRadius: BorderRadius.circular(28),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                controller.isActionDone(screenIndex) ? 'Done' : label,
                style: TextStyle(
                  color: palette.bg,
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(width: 12),
              Icon(Icons.arrow_outward_rounded, size: 15, color: palette.bg),
            ],
          ),
        ),
      ),
    ),
  );
}
