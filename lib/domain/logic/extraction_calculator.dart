import '../models/lab_records.dart';

/// Strength/extraction classification on the classic brew-control chart.
enum ExtractionZone {
  underExtractedWeak('Under-extracted & weak'),
  underExtracted('Under-extracted'),
  ideal('Ideal box'),
  overExtracted('Over-extracted'),
  strong('Strong'),
  weak('Weak');

  const ExtractionZone(this.label);
  final String label;
}

/// Pure extraction-yield math for refractometer (TDS) readings.
///
/// Extraction yield EY% = TDS% x beverage mass / dose. The classic filter
/// ideal box is EY 18-22% at TDS 1.15-1.45%; espresso runs far stronger
/// (TDS roughly 7-12%) at a similar EY window.
abstract final class ExtractionCalculator {
  static const double idealEyMin = 18;
  static const double idealEyMax = 22;
  static const double idealTdsMin = 1.15;
  static const double idealTdsMax = 1.45;
  static const double espressoTdsMin = 7;
  static const double espressoTdsMax = 12;

  /// Extraction yield in percent, or null for invalid inputs.
  static double? extractionYieldPercent({
    required double doseGrams,
    required double yieldGrams,
    required double tdsPercent,
  }) {
    if (doseGrams <= 0 || yieldGrams <= 0 || tdsPercent <= 0) return null;
    if (!doseGrams.isFinite || !yieldGrams.isFinite || !tdsPercent.isFinite) {
      return null;
    }
    return tdsPercent * yieldGrams / doseGrams;
  }

  /// Brew ratio X in 1:X, or null for invalid inputs.
  static double? ratio({
    required double doseGrams,
    required double yieldGrams,
  }) {
    if (doseGrams <= 0 || yieldGrams <= 0) return null;
    return yieldGrams / doseGrams;
  }

  /// TDS needed to hit [targetEyPercent] at the given dose/yield.
  static double? tdsForTargetEy({
    required double doseGrams,
    required double yieldGrams,
    required double targetEyPercent,
  }) {
    if (doseGrams <= 0 || yieldGrams <= 0 || targetEyPercent <= 0) return null;
    return targetEyPercent * doseGrams / yieldGrams;
  }

  /// Yield needed to hit [targetEyPercent] at the given dose/TDS.
  static double? yieldForTargetEy({
    required double doseGrams,
    required double tdsPercent,
    required double targetEyPercent,
  }) {
    if (doseGrams <= 0 || tdsPercent <= 0 || targetEyPercent <= 0) return null;
    return targetEyPercent * doseGrams / tdsPercent;
  }

  /// Dose needed to hit [targetEyPercent] at the given yield/TDS.
  static double? doseForTargetEy({
    required double yieldGrams,
    required double tdsPercent,
    required double targetEyPercent,
  }) {
    if (yieldGrams <= 0 || tdsPercent <= 0 || targetEyPercent <= 0) return null;
    return tdsPercent * yieldGrams / targetEyPercent;
  }

  static bool isEspressoStrength(double tdsPercent) =>
      tdsPercent >= espressoTdsMin;

  /// Classifies a reading on the brew-control chart. Espresso-strength
  /// readings are judged on EY plus the espresso TDS window.
  static ExtractionZone classify({
    required double eyPercent,
    required double tdsPercent,
  }) {
    final eyLow = eyPercent < idealEyMin;
    final eyHigh = eyPercent > idealEyMax;
    if (isEspressoStrength(tdsPercent)) {
      if (eyLow) return ExtractionZone.underExtracted;
      if (eyHigh) return ExtractionZone.overExtracted;
      return tdsPercent <= espressoTdsMax
          ? ExtractionZone.ideal
          : ExtractionZone.strong;
    }
    final weak = tdsPercent < idealTdsMin;
    final strong = tdsPercent > idealTdsMax;
    if (eyLow && weak) return ExtractionZone.underExtractedWeak;
    if (eyLow) return ExtractionZone.underExtracted;
    if (eyHigh) return ExtractionZone.overExtracted;
    if (weak) return ExtractionZone.weak;
    if (strong) return ExtractionZone.strong;
    return ExtractionZone.ideal;
  }

  /// Plain-language dial-in advice for a classified reading.
  static String advice(ExtractionZone zone) {
    return switch (zone) {
      ExtractionZone.underExtractedWeak => 'Grind finer and/or extend contact time; consider a tighter ratio to lift strength.',
      ExtractionZone.underExtracted => 'Grind finer, raise water temperature, or extend brew time to extract more.',
      ExtractionZone.ideal => 'In the ideal box. Lock this recipe in and change one variable at a time.',
      ExtractionZone.overExtracted =>
        'Grind coarser, lower water temperature, or shorten brew time.',
      ExtractionZone.strong => 'Extraction is fine but strength is high: widen the ratio (more water per gram).',
      ExtractionZone.weak => 'Extraction is fine but strength is low: tighten the ratio (less water per gram).',
    };
  }

  /// EY for a saved reading, or null if its inputs are invalid.
  static double? eyForReading(ExtractionReading reading) =>
      extractionYieldPercent(
        doseGrams: reading.doseGrams,
        yieldGrams: reading.yieldGrams,
        tdsPercent: reading.tdsPercent,
      );

  /// Mean EY across readings with valid inputs, or null when none.
  static double? averageEy(List<ExtractionReading> readings) {
    final values = readings.map(eyForReading).whereType<double>().toList();
    if (values.isEmpty) return null;
    return values.reduce((a, b) => a + b) / values.length;
  }

  /// Share of readings landing in the ideal box, 0..1 (0 when empty).
  static double idealShare(List<ExtractionReading> readings) {
    if (readings.isEmpty) return 0;
    var ideal = 0;
    for (final r in readings) {
      final ey = eyForReading(r);
      if (ey != null &&
          classify(eyPercent: ey, tdsPercent: r.tdsPercent) ==
              ExtractionZone.ideal) {
        ideal++;
      }
    }
    return ideal / readings.length;
  }

  /// Validates raw form values; returns an error message or null.
  static String? validate({
    required double? doseGrams,
    required double? yieldGrams,
    required double? tdsPercent,
  }) {
    if (doseGrams == null || doseGrams <= 0) return 'Enter a dose above 0 g.';
    if (yieldGrams == null || yieldGrams <= 0) {
      return 'Enter a beverage yield above 0 g.';
    }
    if (tdsPercent == null || tdsPercent <= 0 || tdsPercent > 30) {
      return 'Enter a TDS between 0 and 30%.';
    }
    if (yieldGrams < doseGrams) {
      return 'Yield is below dose — check for a swapped entry.';
    }
    return null;
  }
}
