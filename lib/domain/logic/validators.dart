import 'date_utils.dart';

/// Shared inline form validation helpers returning human-readable errors or `null`.
abstract final class BrewValidators {
  static String? requiredName(
    String? raw, {
    String field = 'Name',
    int maxLength = 80,
  }) {
    final trimmed = raw?.trim() ?? '';
    if (trimmed.isEmpty) return '$field is required.';
    if (trimmed.length > maxLength) {
      return '$field must be $maxLength characters or fewer.';
    }
    return null;
  }

  static String? optionalText(
    String? raw, {
    String field = 'Field',
    int maxLength = 120,
  }) {
    final trimmed = raw?.trim() ?? '';
    if (trimmed.length > maxLength) {
      return '$field must be $maxLength characters or fewer.';
    }
    return null;
  }

  static String? positiveDouble(
    String? raw, {
    required String field,
    double max = 100000,
  }) {
    final trimmed = raw?.trim() ?? '';
    if (trimmed.isEmpty) return '$field is required.';
    final parsed = double.tryParse(trimmed);
    if (parsed == null || !parsed.isFinite) {
      return 'Enter a valid number for $field.';
    }
    if (parsed <= 0) return '$field must be greater than 0.';
    if (parsed > max) return '$field seems too large (max $max).';
    return null;
  }

  static String? nonNegativeDouble(
    String? raw, {
    required String field,
    bool required = false,
    double max = 100000,
  }) {
    final trimmed = raw?.trim() ?? '';
    if (trimmed.isEmpty) return required ? '$field is required.' : null;
    final parsed = double.tryParse(trimmed);
    if (parsed == null || !parsed.isFinite) {
      return 'Enter a valid number for $field.';
    }
    if (parsed < 0) return '$field cannot be negative.';
    if (parsed > max) return '$field seems too large (max $max).';
    return null;
  }

  static String? optionalPositiveDouble(
    String? raw, {
    required String field,
    double max = 100000,
  }) {
    final trimmed = raw?.trim() ?? '';
    if (trimmed.isEmpty) return null;
    return positiveDouble(trimmed, field: field, max: max);
  }

  static String? waterTempCelsius(double? tempC) {
    if (tempC == null) return null;
    if (!tempC.isFinite) return 'Enter a valid water temperature.';
    if (tempC < 0 || tempC > 105) {
      return 'Temperature must be between 0°C and 105°C.';
    }
    return null;
  }

  static String? remainingWithinBag(double remainingGrams, double bagSizeGrams) {
    if (remainingGrams < 0) return 'Remaining weight cannot be negative.';
    if (bagSizeGrams <= 0) return 'Bag size must be greater than 0.';
    if (remainingGrams > bagSizeGrams + 0.01) {
      return 'Remaining weight cannot exceed bag size.';
    }
    return null;
  }

  static String? rating(double? value) {
    if (value == null) return null;
    if (!value.isFinite) return 'Invalid rating.';
    if (value < 1.0 || value > 5.0) {
      return 'Rating must be between 1 and 5.';
    }
    final twice = value * 2;
    if ((twice - twice.round()).abs() > 0.001) {
      return 'Rating must be in half-star steps (e.g. 3.5).';
    }
    return null;
  }

  static String? optionalDuration(String? raw) {
    final trimmed = raw?.trim() ?? '';
    if (trimmed.isEmpty) return null;
    final parsed = BrewDateUtils.parseDurationSeconds(trimmed);
    if (parsed == null) {
      return 'Use seconds (e.g. 165) or m:ss (e.g. 2:45).';
    }
    if (parsed > 86400 * 3) {
      return 'Duration cannot exceed 72 hours.';
    }
    return null;
  }

  static String? roastDate(DateTime? date, {DateTime? now}) {
    if (date == null) return null;
    final ref = now ?? DateTime.now();
    if (BrewDateUtils.daysBetween(ref, date) > 0) {
      return 'Roast date cannot be in the future.';
    }
    return null;
  }

  /// Parses comma-separated flavour tags into a clean, deduplicated list.
  static List<String> parseFlavourTags(String raw) {
    final seen = <String>{};
    final result = <String>[];
    for (final part in raw.split(',')) {
      final tag = part.trim();
      if (tag.isEmpty) continue;
      final lower = tag.toLowerCase();
      if (seen.add(lower)) {
        result.add(tag.length > 32 ? tag.substring(0, 32) : tag);
      }
    }
    return result;
  }
}
