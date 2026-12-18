import 'package:flutter/material.dart';

final lightTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.light,
  colorScheme: ColorScheme.fromSeed(
    seedColor: const Color(0xFF6750A4),
    brightness: Brightness.light,
  ),
  scaffoldBackgroundColor: const Color(0xFFF8F7FC),
  appBarTheme: const AppBarTheme(
    backgroundColor: Color(0xFFF8F7FC),
    elevation: 0,
  ),
);