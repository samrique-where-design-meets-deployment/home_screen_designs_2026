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
      body: PageView.builder(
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
  );
}
