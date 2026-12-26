import 'package:material_ui/material_ui.dart';

import 'brew_colors.dart';

/// Material 3 theme builder for BrewLog using Lora (display / headlines) and
/// Work Sans (body / UI), locked to DESIGN.md §2–§4.
abstract final class BrewTheme {
  static const String displayFont = 'Lora';
  static const String bodyFont = 'WorkSans';

  static const double screenPadding = 20.0;
  static const double cardGap = 14.0;
  static const double sectionGap = 24.0;

  static const double radiusInput = 14.0;
  static const double radiusButton = 16.0;
  static const double radiusCard = 20.0;
  static const double radiusSheet = 28.0;

  static ThemeData light() => _build(Brightness.light);

  static ThemeData dark() => _build(Brightness.dark);

  static BoxDecoration cardDecoration(
    BuildContext context, {
    Color? color,
    double radius = radiusCard,
    Color? borderColor,
    bool elevated = true,
  }) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return BoxDecoration(
      color: color ?? scheme.surfaceContainer,
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(
        color: borderColor ??
            (isDark
                ? BrewColors.darkOutlineVariant
                : BrewColors.espressoOutline8),
        width: 1,
      ),
      boxShadow: elevated && !isDark
          ? const [
              BoxShadow(
                color: Color(0x0F2B1B12),
                blurRadius: 18,
                offset: Offset(0, 6),
              ),
            ]
          : null,
    );
  }

  static ThemeData _build(Brightness brightness) {
    final isDark = brightness == Brightness.dark;

    final colorScheme = isDark
        ? const ColorScheme.dark(
            primary: BrewColors.darkCaramel,
            onPrimary: BrewColors.espresso,
            primaryContainer: BrewColors.darkCaramelSoft,
            onPrimaryContainer: BrewColors.cream,
            secondary: BrewColors.darkSage,
            onSecondary: BrewColors.espresso,
            secondaryContainer: BrewColors.darkSageSoft,
            onSecondaryContainer: BrewColors.cream,
            tertiary: BrewColors.darkCaramel,
            onTertiary: BrewColors.espresso,
            tertiaryContainer: BrewColors.darkCaramelSoft,
            onTertiaryContainer: BrewColors.darkCaramel,
            error: BrewColors.darkBerry,
            onError: Color(0xFF281014),
            errorContainer: BrewColors.darkBerrySoft,
            onErrorContainer: Color(0xFFF6D7DC),
            surface: BrewColors.darkBg,
            onSurface: BrewColors.darkOnSurface,
            onSurfaceVariant: BrewColors.darkOnSurfaceMuted,
            surfaceContainerLowest: Color(0xFF0E0906),
            surfaceContainerLow: BrewColors.darkSurfaceLow,
            surfaceContainer: BrewColors.darkSurface,
            surfaceContainerHigh: BrewColors.darkSurfaceHigh,
            surfaceContainerHighest: BrewColors.darkSurfaceHighest,
            outline: BrewColors.darkOutline,
            outlineVariant: BrewColors.darkOutlineVariant,
          )
        : const ColorScheme.light(
            primary: BrewColors.espresso,
            onPrimary: BrewColors.cream,
            primaryContainer: BrewColors.caramelSoft,
            onPrimaryContainer: BrewColors.espresso,
            secondary: BrewColors.sageDeep,
            onSecondary: Colors.white,
            secondaryContainer: BrewColors.sageSoft,
            onSecondaryContainer: BrewColors.sageDeep,
            tertiary: BrewColors.caramelDeep,
            onTertiary: Colors.white,
            tertiaryContainer: BrewColors.caramelSoft,
            onTertiaryContainer: BrewColors.caramelDeep,
            error: BrewColors.berry,
            onError: Colors.white,
            errorContainer: BrewColors.berrySoft,
            onErrorContainer: BrewColors.berry,
            surface: BrewColors.cream,
            onSurface: BrewColors.ink,
            onSurfaceVariant: BrewColors.inkMuted,
            surfaceContainerLowest: Colors.white,
            surfaceContainerLow: BrewColors.creamSubtle,
            surfaceContainer: BrewColors.latte,
            surfaceContainerHigh: BrewColors.latteDeep,
            surfaceContainerHighest: Color(0xFFD0B999),
            outline: BrewColors.espressoOutline16,
            outlineVariant: BrewColors.espressoOutline8,
          );

    final textColor = colorScheme.onSurface;
    final mutedColor = colorScheme.onSurfaceVariant;

    final textTheme = TextTheme(
      displayLarge: TextStyle(
        fontFamily: displayFont,
        fontSize: 34,
        height: 42 / 34,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.5,
        color: textColor,
      ),
      displayMedium: TextStyle(
        fontFamily: displayFont,
        fontSize: 32,
        height: 40 / 32,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.35,
        color: textColor,
      ),
      headlineMedium: TextStyle(
        fontFamily: displayFont,
        fontSize: 24,
        height: 32 / 24,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.2,
        color: textColor,
      ),
      headlineSmall: TextStyle(
        fontFamily: displayFont,
        fontSize: 20,
        height: 28 / 20,
        fontWeight: FontWeight.w600,
        color: textColor,
      ),
      titleLarge: TextStyle(
        fontFamily: bodyFont,
        fontSize: 18,
        height: 24 / 18,
        fontWeight: FontWeight.w600,
        color: textColor,
      ),
      titleMedium: TextStyle(
        fontFamily: bodyFont,
        fontSize: 16,
        height: 22 / 16,
        fontWeight: FontWeight.w600,
        color: textColor,
      ),
      titleSmall: TextStyle(
        fontFamily: bodyFont,
        fontSize: 14,
        height: 20 / 14,
        fontWeight: FontWeight.w600,
        color: textColor,
      ),
      bodyLarge: TextStyle(
        fontFamily: bodyFont,
        fontSize: 15,
        height: 22 / 15,
        fontWeight: FontWeight.w400,
        color: textColor,
      ),
      bodyMedium: TextStyle(
        fontFamily: bodyFont,
        fontSize: 14,
        height: 20 / 14,
        fontWeight: FontWeight.w400,
        color: textColor,
      ),
      bodySmall: TextStyle(
        fontFamily: bodyFont,
        fontSize: 12,
        height: 16 / 12,
        fontWeight: FontWeight.w500,
        color: mutedColor,
      ),
      labelLarge: TextStyle(
        fontFamily: bodyFont,
        fontSize: 14,
        height: 20 / 14,
        fontWeight: FontWeight.w600,
        color: textColor,
      ),
      labelMedium: TextStyle(
        fontFamily: bodyFont,
        fontSize: 12,
        height: 16 / 12,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.6,
        color: mutedColor,
      ),
      labelSmall: TextStyle(
        fontFamily: bodyFont,
        fontSize: 11,
        height: 14 / 11,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.75,
        color: mutedColor,
      ),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colorScheme.surface,
      textTheme: textTheme,
      fontFamily: bodyFont,
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: textTheme.headlineMedium,
      ),
      cardTheme: CardThemeData(
        color: colorScheme.surfaceContainer,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusCard),
          side: BorderSide(color: colorScheme.outlineVariant),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(0, 52),
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
          backgroundColor: isDark ? BrewColors.darkCaramel : BrewColors.espresso,
          foregroundColor: isDark ? BrewColors.espresso : BrewColors.cream,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusButton),
          ),
          textStyle: const TextStyle(
            fontFamily: bodyFont,
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(0, 48),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          side: BorderSide(color: colorScheme.outline),
          foregroundColor: colorScheme.onSurface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusButton),
          ),
          textStyle: const TextStyle(
            fontFamily: bodyFont,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          minimumSize: const Size(0, 44),
          foregroundColor:
              isDark ? BrewColors.darkCaramel : BrewColors.caramelDeep,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusButton),
          ),
          textStyle: const TextStyle(
            fontFamily: bodyFont,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: isDark ? BrewColors.darkCaramel : BrewColors.espresso,
        foregroundColor: isDark ? BrewColors.espresso : BrewColors.cream,
        elevation: 3,
        focusElevation: 4,
        hoverElevation: 4,
        highlightElevation: 5,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
        extendedTextStyle: const TextStyle(
          fontFamily: bodyFont,
          fontSize: 15,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.1,
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: colorScheme.surfaceContainer,
        surfaceTintColor: Colors.transparent,
        indicatorColor:
            isDark ? BrewColors.darkCaramelSoft : BrewColors.caramelSoft,
        height: 76,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontFamily: bodyFont,
            fontSize: 11.5,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            color: selected
                ? (isDark ? BrewColors.darkCaramel : BrewColors.espresso)
                : colorScheme.onSurfaceVariant,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            size: 23,
            color: selected
                ? (isDark ? BrewColors.darkCaramel : BrewColors.espresso)
                : colorScheme.onSurfaceVariant,
          );
        }),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: isDark ? BrewColors.darkSurfaceLow : BrewColors.creamSubtle,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusInput),
          borderSide: BorderSide(color: colorScheme.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusInput),
          borderSide: BorderSide(color: colorScheme.outline),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusInput),
          borderSide: BorderSide(color: colorScheme.primary, width: 1.8),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusInput),
          borderSide: BorderSide(color: colorScheme.error, width: 1.4),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusInput),
          borderSide: BorderSide(color: colorScheme.error, width: 1.8),
        ),
        errorStyle: TextStyle(
          fontFamily: bodyFont,
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: colorScheme.error,
        ),
        labelStyle: TextStyle(
          fontFamily: bodyFont,
          fontSize: 14,
          color: colorScheme.onSurfaceVariant,
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: colorScheme.surfaceContainer,
        selectedColor: isDark ? BrewColors.darkCaramel : BrewColors.espresso,
        checkmarkColor: isDark ? BrewColors.espresso : BrewColors.cream,
        labelStyle: TextStyle(
          fontFamily: bodyFont,
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: colorScheme.onSurface,
        ),
        secondaryLabelStyle: TextStyle(
          fontFamily: bodyFont,
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: isDark ? BrewColors.espresso : BrewColors.cream,
        ),
        side: BorderSide(color: colorScheme.outlineVariant),
        shape: const StadiumBorder(),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return isDark ? BrewColors.darkCaramel : BrewColors.espresso;
            }
            return colorScheme.surfaceContainerLow;
          }),
          foregroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return isDark ? BrewColors.espresso : BrewColors.cream;
            }
            return colorScheme.onSurface;
          }),
          side: WidgetStatePropertyAll(
            BorderSide(color: colorScheme.outline),
          ),
          textStyle: const WidgetStatePropertyAll(
            TextStyle(
              fontFamily: bodyFont,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return isDark ? BrewColors.espresso : BrewColors.cream;
          }
          return colorScheme.onSurfaceVariant;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return isDark ? BrewColors.darkCaramel : BrewColors.espresso;
          }
          return colorScheme.surfaceContainerHighest;
        }),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor:
            isDark ? BrewColors.darkSurfaceHighest : BrewColors.espresso,
        contentTextStyle: const TextStyle(
          fontFamily: bodyFont,
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: BrewColors.cream,
        ),
        actionTextColor: BrewColors.caramel,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: colorScheme.surface,
        surfaceTintColor: Colors.transparent,
        showDragHandle: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(radiusSheet)),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: colorScheme.surface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
        titleTextStyle: textTheme.headlineSmall,
        contentTextStyle: textTheme.bodyMedium,
      ),
      dividerTheme: DividerThemeData(
        color: colorScheme.outlineVariant,
        thickness: 1,
        space: 1,
      ),
    );
  }
}
