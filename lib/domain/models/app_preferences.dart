/// Persisted theme preference.
enum AppThemePref {
  system('system', 'System'),
  light('light', 'Light'),
  dark('dark', 'Dark');

  const AppThemePref(this.code, this.label);

  final String code;
  final String label;

  static AppThemePref fromCode(String? code) {
    for (final value in AppThemePref.values) {
      if (value.code == code) return value;
    }
    return AppThemePref.system;
  }

  static bool isValidCode(String? code) =>
      AppThemePref.values.any((v) => v.code == code);
}

/// Persisted mass/weight display unit. Internal storage is always grams.
enum WeightUnit {
  grams('g', 'g'),
  ounces('oz', 'oz');

  const WeightUnit(this.code, this.label);

  final String code;
  final String label;

  static WeightUnit fromCode(String? code) {
    for (final value in WeightUnit.values) {
      if (value.code == code) return value;
    }
    return WeightUnit.grams;
  }

  static bool isValidCode(String? code) =>
      WeightUnit.values.any((v) => v.code == code);
}

/// Persisted temperature display unit. Internal storage is always Celsius.
enum TempUnit {
  celsius('C', '°C'),
  fahrenheit('F', '°F');

  const TempUnit(this.code, this.label);

  final String code;
  final String label;

  static TempUnit fromCode(String? code) {
    for (final value in TempUnit.values) {
      if (value.code == code) return value;
    }
    return TempUnit.celsius;
  }

  static bool isValidCode(String? code) =>
      TempUnit.values.any((v) => v.code == code);
}

/// Singleton persisted user preferences.
class AppPreferences {
  const AppPreferences({
    this.themePref = AppThemePref.system,
    this.weightUnit = WeightUnit.grams,
    this.tempUnit = TempUnit.celsius,
    this.notificationsEnabled = false,
    this.onboardingCompleted = false,
    this.digestEnabled = false,
    this.digestHour = 8,
    this.lowStockThresholdGrams = 60,
    this.freshnessAlertDays = 7,
  });

  final AppThemePref themePref;
  final WeightUnit weightUnit;
  final TempUnit tempUnit;
  final bool notificationsEnabled;
  final bool onboardingCompleted;

  /// Whether the in-app reminder digest is enabled (preference only; the
  /// digest is computed on-device, no notification plugin is bundled).
  final bool digestEnabled;

  /// Hour of day (0-23) the digest is aimed at.
  final int digestHour;

  /// Remaining grams at or below which a bean counts as low stock.
  final double lowStockThresholdGrams;

  /// Days of peak freshness left that trigger a freshness alert.
  final int freshnessAlertDays;

  AppPreferences copyWith({
    AppThemePref? themePref,
    WeightUnit? weightUnit,
    TempUnit? tempUnit,
    bool? notificationsEnabled,
    bool? onboardingCompleted,
    bool? digestEnabled,
    int? digestHour,
    double? lowStockThresholdGrams,
    int? freshnessAlertDays,
  }) {
    return AppPreferences(
      themePref: themePref ?? this.themePref,
      weightUnit: weightUnit ?? this.weightUnit,
      tempUnit: tempUnit ?? this.tempUnit,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
      digestEnabled: digestEnabled ?? this.digestEnabled,
      digestHour: (digestHour ?? this.digestHour).clamp(0, 23),
      lowStockThresholdGrams:
          (lowStockThresholdGrams ?? this.lowStockThresholdGrams)
              .clamp(0, 5000)
              .toDouble(),
      freshnessAlertDays: (freshnessAlertDays ?? this.freshnessAlertDays).clamp(
        0,
        60,
      ),
    );
  }
}
