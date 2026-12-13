import 'package:flutter/material.dart';

import '../models/screen_spec.dart';
import '../state/design_gallery_controller.dart';

class DesignBottomBar extends StatelessWidget {
  const DesignBottomBar({
    super.key,
    required this.spec,
    required this.controller,
    required this.screenIndex,
  });

  final ScreenSpec spec;
  final DesignGalleryController controller;
  final int screenIndex;

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: controller,
    builder: (context, _) => Container(
      height: 72,
      decoration: BoxDecoration(
        color: spec.bg,
        border: Border(top: BorderSide(color: spec.ink.withValues(alpha: .12))),
      ),
      padding: const EdgeInsets.fromLTRB(12, 7, 12, 4),
      child: Row(
        children: List.generate(spec.nav.length, (i) {
          final selected = controller.selectedNavFor(screenIndex) == i;
          return Expanded(
            child: InkWell(
              onTap: () => controller.selectNav(screenIndex, i),
              borderRadius: BorderRadius.circular(12),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: selected ? spec.surface : Colors.transparent,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Icon(
                      spec.icons[i],
                      size: 19,
                      color: selected ? spec.accent : spec.muted,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    spec.nav[i],
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: selected ? spec.accent : spec.muted,
                      fontSize: 9,
                      fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    ),
  );
}
