import 'package:flutter/material.dart';

/// LingoBreeze design tokens — color palette.
///
/// Palette rationale ("breeze" motif — warm sunrise meeting cool air):
/// - [coral]   primary action color, warm and energetic, used sparingly.
/// - [breeze]  teal accent representing the "breeze" in the brand name.
/// - [sun]     golden accent for highlights, badges, and the FAB glow.
/// - [cream]   warm off-white background, easier on the eyes than pure white.
/// - [ink]     near-black text color with a hint of warmth, not pure #000.
class AppColors {
  AppColors._();

  static const Color coral = Color(0xFFFF6F59);
  static const Color coralDark = Color(0xFFE85A45);
  static const Color breeze = Color(0xFF2EC4B6);
  static const Color breezeDark = Color(0xFF1FA89B);
  static const Color sun = Color(0xFFFFD166);

  static const Color cream = Color(0xFFFFF8F0);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color ink = Color(0xFF1B1B23);
  static const Color inkMuted = Color(0xFF6B6B76);
  static const Color divider = Color(0xFFEDE7DC);

  static const Color error = Color(0xFFE5484D);
  static const Color success = Color(0xFF2EC4B6);

  /// Glassmorphism card gradient — used on word cards.
  static const List<Color> glassGradient = [
    Color(0xCCFFFFFF),
    Color(0x99FFFFFF),
  ];

  /// Hero background gradient evoking a warm breeze at sunrise.
  static const List<Color> heroGradient = [
    Color(0xFFFFE8D6),
    Color(0xFFFFF8F0),
  ];
}
