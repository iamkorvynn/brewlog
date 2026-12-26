import '../models/app_preferences.dart';

/// Exact unit conversion and formatting helpers.
///
/// Internal storage is always **grams** for mass and **Celsius** for temperature.
abstract final class UnitConverter {
  static const double gramsPerOunce = 28.349523125;

  static double gramsToOunces(double grams) => grams / gramsPerOunce;

  static double ouncesToGrams(double ounces) => ounces * gramsPerOunce;

  static double celsiusToFahrenheit(double celsius) => celsius * 9 / 5 + 32;

  static double fahrenheitToCelsius(double fahrenheit) =>
      (fahrenheit - 32) * 5 / 9;

  static double displayWeight(double grams, WeightUnit unit) {
    return unit == WeightUnit.ounces ? gramsToOunces(grams) : grams;
  }

  static double storageWeight(double displayedValue, WeightUnit unit) {
    return unit == WeightUnit.ounces
        ? ouncesToGrams(displayedValue)
        : displayedValue;
  }

  static double displayTemp(double celsius, TempUnit unit) {
    return unit == TempUnit.fahrenheit ? celsiusToFahrenheit(celsius) : celsius;
  }

  static double storageTemp(double displayedValue, TempUnit unit) {
    return unit == TempUnit.fahrenheit
        ? fahrenheitToCelsius(displayedValue)
        : displayedValue;
  }

  /// Formats a numeric value cleanly (strips trailing `.0` when whole).
  static String formatNumber(double value, {int decimals = 1}) {
    final fixed = value.toStringAsFixed(decimals);
    if (!fixed.contains('.')) return fixed;
    return fixed
        .replaceAll(RegExp(r'0+$'), '')
        .replaceAll(RegExp(r'\.$'), '');
  }

  /// Formats a stored gram mass in the user's preferred [unit].
  static String formatWeight(
    double grams,
    WeightUnit unit, {
    bool compact = false,
  }) {
    if (unit == WeightUnit.ounces) {
      final oz = gramsToOunces(grams);
      final decimals = oz >= 10 && compact ? 1 : 2;
      return '${formatNumber(oz, decimals: decimals)} oz';
    }
    return '${formatNumber(grams, decimals: 1)} g';
  }

  /// Formats a stored gram mass without the unit suffix (for form fields).
  static String formatWeightValue(double grams, WeightUnit unit) {
    if (unit == WeightUnit.ounces) {
      return formatNumber(gramsToOunces(grams), decimals: 2);
    }
    return formatNumber(grams, decimals: 1);
  }

  /// Formats a stored Celsius temperature in the user's preferred [unit].
  static String formatTemp(double celsius, TempUnit unit) {
    if (unit == TempUnit.fahrenheit) {
      return '${formatNumber(celsiusToFahrenheit(celsius), decimals: 0)}°F';
    }
    return '${formatNumber(celsius, decimals: 1)}°C';
  }

  /// Formats a stored Celsius temperature without the unit suffix.
  static String formatTempValue(double celsius, TempUnit unit) {
    if (unit == TempUnit.fahrenheit) {
      return formatNumber(celsiusToFahrenheit(celsius), decimals: 1);
    }
    return formatNumber(celsius, decimals: 1);
  }

  /// Computes `yieldGrams / doseGrams`, returning `null` if invalid.
  static double? calculateRatio(double? doseGrams, double? yieldGrams) {
    if (doseGrams == null || yieldGrams == null) return null;
    if (doseGrams <= 0 || yieldGrams <= 0) return null;
    return yieldGrams / doseGrams;
  }

  /// Formats a ratio value as `1:X` (e.g., `1:16` or `1:2.2`).
  static String formatRatio(double ratio) {
    if (!ratio.isFinite || ratio <= 0) return '1:—';
    final decimals = ratio < 5 ? 2 : 1;
    return '1:${formatNumber(ratio, decimals: decimals)}';
  }

  /// Formats a brew rating (1.0–5.0, allowing halves) cleanly.
  static String formatRating(double rating) {
    return formatNumber(rating, decimals: 1);
  }
}
