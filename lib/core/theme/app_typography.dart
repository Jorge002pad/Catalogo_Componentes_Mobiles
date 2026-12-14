import 'package:flutter/material.dart';

TextTheme appTextTheme(Color primary, Color secondary) => TextTheme(
  headlineSmall: TextStyle(
    fontSize: 24,
    height: 1.2,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.5,
    color: primary,
  ),
  titleLarge: TextStyle(
    fontSize: 18,
    height: 1.3,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.3,
    color: primary,
  ),
  titleMedium: TextStyle(
    fontSize: 15,
    height: 1.35,
    fontWeight: FontWeight.w600,
    color: primary,
  ),
  bodyMedium: TextStyle(fontSize: 14, height: 1.45, color: secondary),
  labelLarge: TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w600,
    color: primary,
  ),
  labelSmall: TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.4,
    color: secondary,
  ),
);
