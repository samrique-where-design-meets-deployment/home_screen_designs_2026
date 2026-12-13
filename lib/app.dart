import 'package:flutter/material.dart';

import 'screens/design_gallery.dart';
import 'theme/app_theme.dart';

class HomeDesignsApp extends StatelessWidget {
  const HomeDesignsApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'Home screen studies',
    theme: AppTheme.light,
    home: const DesignGallery(),
  );
}
