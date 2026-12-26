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
  });

  final AppThemePref themePref;
  final WeightUnit weightUnit;
  final TempUnit tempUnit;
  final bool notificationsEnabled;
  final bool onboardingCompleted;

  AppPreferences copyWith({
    AppThemePref? themePref,
    WeightUnit? weightUnit,
    TempUnit? tempUnit,
    bool? notificationsEnabled,
    bool? onboardingCompleted,
  }) {
    return AppPreferences(
      themePref: themePref ?? this.themePref,
      weightUnit: weightUnit ?? this.weightUnit,
      tempUnit: tempUnit ?? this.tempUnit,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
    );
  }
}
