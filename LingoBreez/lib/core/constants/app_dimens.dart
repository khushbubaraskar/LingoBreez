/// LingoBreeze design tokens — spacing, radii, durations.
///
/// Centralizing these values keeps layout rhythm consistent across every
/// screen and avoids magic numbers scattered through widget files.
class AppDimens {
  AppDimens._();

  // Spacing scale (4pt base grid)
  static const double space4 = 4;
  static const double space8 = 8;
  static const double space12 = 12;
  static const double space16 = 16;
  static const double space20 = 20;
  static const double space24 = 24;
  static const double space32 = 32;
  static const double space40 = 40;
  static const double space48 = 48;

  // Radii
  static const double radiusSmall = 12;
  static const double radiusMedium = 20;
  static const double radiusLarge = 28;
  static const double radiusPill = 100;

  // Elevation / blur
  static const double glassBlur = 16;
  static const double cardElevation = 0; // shadows handled manually

  // Icon sizes
  static const double iconSmall = 18;
  static const double iconMedium = 24;
  static const double iconLarge = 32;

  // Animation durations
  static const Duration animFast = Duration(milliseconds: 180);
  static const Duration animMedium = Duration(milliseconds: 320);
  static const Duration animSlow = Duration(milliseconds: 500);
}
