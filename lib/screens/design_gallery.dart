import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data/screen_specs.dart';
import '../state/design_gallery_controller.dart';
import 'concept_home.dart';

class DesignGallery extends StatefulWidget {
  const DesignGallery({super.key});
  @override
  State<DesignGallery> createState() => _DesignGalleryState();
}

class _DesignGalleryState extends State<DesignGallery> {
  final PageController _pageController = PageController();
  final DesignGalleryController _galleryController = DesignGalleryController();

  @override
  void dispose() {
    _pageController.dispose();
    _galleryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnnotatedRegion<SystemUiOverlayStyle>(
    value: SystemUiOverlayStyle.dark.copyWith(
      systemNavigationBarColor: Colors.transparent,
      systemNavigationBarDividerColor: Colors.transparent,
    ),
    child: Scaffold(
      body: Focus(
        autofocus: true,
        onKeyEvent: (node, event) {
          if (event is! KeyDownEvent) return KeyEventResult.ignored;

          final direction = switch (event.logicalKey) {
            LogicalKeyboardKey.arrowRight => 1,
            LogicalKeyboardKey.arrowLeft => -1,
            _ => 0,
          };
          if (direction == 0) return KeyEventResult.ignored;

          final nextIndex = (_galleryController.currentScreenIndex + direction)
              .clamp(0, screenSpecs.length - 1);
          _pageController.animateToPage(
            nextIndex,
            duration: const Duration(milliseconds: 260),
            curve: Curves.easeOutCubic,
          );
          return KeyEventResult.handled;
        },
        child: PageView.builder(
          controller: _pageController,
          itemCount: screenSpecs.length,
          onPageChanged: _galleryController.showScreen,
          itemBuilder: (context, index) => ConceptHome(
            spec: screenSpecs[index],
            controller: _galleryController,
            screenIndex: index,
          ),
        ),
      ),
    ),
  );
}
