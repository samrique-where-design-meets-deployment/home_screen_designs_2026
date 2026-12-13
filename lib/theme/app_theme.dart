import 'package:flutter/material.dart';

class AppTheme {
  static final ThemeData light = ThemeData(
    useMaterial3: true,
    splashFactory: InkSparkle.splashFactory,
    colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xff347a70)),
  );
}
