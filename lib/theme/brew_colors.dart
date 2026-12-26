import 'package:material_ui/material_ui.dart';

/// Locked BrewLog palette from DESIGN.md §2 with WCAG-verified contrast pairings.
///
/// Rules:
/// - [caramel] and [sage] are for fills, icons ≥20dp, rings, charts, and large
///   display elements ONLY — never small body/caption text on light backgrounds.
/// - Small text uses [ink], [espresso], [caramelDeep], [sageDeep], or [berry].
abstract final class BrewColors {
  // Primary locked brand colors (light theme)
  static const Color espresso = Color(0xFF2B1B12); // 14.52:1 on Cream
  static const Color caramel = Color(0xFFC07A3E); // 4.81:1 on Espresso; fills/rings only
  static const Color caramelDeep = Color(0xFF8A4F1D); // 5.72:1 on Cream, 4.83:1 on Latte
  static const Color latte = Color(0xFFE9DCC8); // card/section surface
  static const Color cream = Color(0xFFF7EFE3); // app background
  static const Color ink = Color(0xFF2E211A); // 13.65:1 on Cream, 11.52:1 on Latte
  static const Color sage = Color(0xFF6B7F59); // fills/icons/rings only
  static const Color sageDeep = Color(0xFF4A5C3B); // 6.38:1 on Cream, 5.38:1 on Latte
  static const Color berry = Color(0xFF8E3B46); // 6.43:1 on Cream, 5.42:1 on Latte

  // Derived light surface/tint helpers
  static const Color creamSubtle = Color(0xFFFBF7F0);
  static const Color latteDeep = Color(0xFFDECBB0);
  static const Color inkMuted = Color(0xFF5F4C40); // >= 6.4:1 on Cream
  static const Color espressoOutline8 = Color(0x142B1B12); // 8% Espresso
  static const Color espressoOutline16 = Color(0x292B1B12); // 16% Espresso
  static const Color caramelSoft = Color(0xFFF3E2D0);
  static const Color sageSoft = Color(0xFFE2E8DB);
  static const Color berrySoft = Color(0xFFF3DFE1);

  // Dark theme (Espresso-tinted surfaces, Cream text, Caramel accents)
  static const Color darkBg = Color(0xFF150E0A);
  static const Color darkSurfaceLow = Color(0xFF1C130E);
  static const Color darkSurface = Color(0xFF241811);
  static const Color darkSurfaceHigh = Color(0xFF302118);
  static const Color darkSurfaceHighest = Color(0xFF3E2C21);
  static const Color darkOnSurface = Color(0xFFF7EFE3);
  static const Color darkOnSurfaceMuted = Color(0xFFCBBBA8);
  static const Color darkOutline = Color(0x3DF7EFE3);
  static const Color darkOutlineVariant = Color(0x21F7EFE3);
  static const Color darkCaramel = Color(0xFFD59359);
  static const Color darkCaramelSoft = Color(0xFF3D2818);
  static const Color darkSage = Color(0xFF98B082);
  static const Color darkSageSoft = Color(0xFF222B1B);
  static const Color darkBerry = Color(0xFFE08894);
  static const Color darkBerrySoft = Color(0xFF3B1E23);

  // Chart palette in the locked Espresso/Caramel/Sage/Berry family
  static const List<Color> chartSeries = [
    caramel,
    espresso,
    sage,
    berry,
    Color(0xFF9E6435),
    Color(0xFF536644),
  ];

  static const List<Color> darkChartSeries = [
    darkCaramel,
    cream,
    darkSage,
    darkBerry,
    Color(0xFFC7A17A),
    Color(0xFF7D936B),
  ];
}
