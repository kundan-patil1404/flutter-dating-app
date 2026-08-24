import 'package:flutter/material.dart';

/// Colors sampled from the reference screen recording.
/// Adjust the hex values here if you pick different exact pixels
/// from the video using a color-picker for a 1:1 match.
class AppColors {
  AppColors._();

  static const Color background = Color(0xFFF3ECE8); // warm off-white app bg
  static const Color surface = Color(0xFFFFFFFF);
  static const Color primary = Color(0xFFE94867); // rose/pink CTA color
  static const Color primaryDark = Color(0xFFD6335A);
  static const Color primarySoft = Color(0xFFFBE4E8);

  static const Color textPrimary = Color(0xFF1F1B1D);
  static const Color textSecondary = Color(0xFF6F6669);
  static const Color textMuted = Color(0xFFA79FA1);

  static const Color chipDark = Color(0x99000000); // translucent black chip on photo
  static const Color online = Color(0xFF3ECF6E);
  static const Color trust = Color(0xFF2FB6A3);
  static const Color match = Color(0xFF4C8DFF);
  static const Color reply = Color(0xFFE0A83B);

  static const Color divider = Color(0xFFEDE6E2);
  static const Color cardShadow = Color(0x1A000000);

  static const List<Color> datingGoalGradient = [
    Color(0xFFE9536F),
    Color(0xFFD53A63),
  ];
}
