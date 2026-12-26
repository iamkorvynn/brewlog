/// Stored roast level codes for coffee beans.
enum RoastLevel {
  light('light', 'Light', 'Light'),
  mediumLight('medium_light', 'Medium-light', 'Med-light'),
  medium('medium', 'Medium', 'Medium'),
  mediumDark('medium_dark', 'Medium-dark', 'Med-dark'),
  dark('dark', 'Dark', 'Dark'),
  other('other', 'Other / Unspecified', 'Other');

  const RoastLevel(this.code, this.label, this.shortLabel);

  final String code;
  final String label;
  final String shortLabel;

  static RoastLevel fromCode(String? code) {
    for (final value in RoastLevel.values) {
      if (value.code == code) return value;
    }
    return RoastLevel.other;
  }

  static bool isValidCode(String? code) {
    return RoastLevel.values.any((value) => value.code == code);
  }
}
