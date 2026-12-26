import '../models/lab_records.dart';

/// Molar-mass conversion factors for brewing water chemistry.
///
/// All hardness (GH) and alkalinity (KH) values are expressed as ppm (mg/L)
/// of CaCO3 equivalent using standard anhydrous/hydrated molecular weights:
///
/// - CaCO3 molar mass: **100.09 g/mol**
/// - Epsom salt (MgSO4·7H2O): **246.47 g/mol** → 100.09 / 246.47 = 0.4061 mg CaCO3/mg salt
///   (406.1 ppm GH per g/L; Mg2+ ≈ 98.6 ppm, SO4^2- ≈ 389.7 ppm per g/L)
/// - Gypsum (CaSO4·2H2O): **172.17 g/mol** → 100.09 / 172.17 = 0.5813 mg CaCO3/mg salt
///   (581.3 ppm GH per g/L; Ca2+ ≈ 232.8 ppm, SO4^2- ≈ 557.9 ppm per g/L)
/// - Calcium chloride dihydrate (CaCl2·2H2O): **147.01 g/mol** → 100.09 / 147.01 = 0.6808
///   (680.8 ppm GH per g/L; Ca2+ ≈ 272.6 ppm, Cl- ≈ 482.3 ppm per g/L)
/// - Magnesium chloride hexahydrate (MgCl2·6H2O): **203.30 g/mol** → 100.09 / 203.30 = 0.4923
///   (492.3 ppm GH per g/L; Mg2+ ≈ 119.5 ppm, Cl- ≈ 348.7 ppm per g/L)
/// - Baking soda (NaHCO3): **84.01 g/mol** → 0.5 × 100.09 / 84.01 = 0.5957
///   (595.7 ppm KH per g/L; Na+ ≈ 273.6 ppm, HCO3- ≈ 726.4 ppm per g/L)
/// - Potassium bicarbonate (KHCO3): **100.12 g/mol** → 0.5 × 100.09 / 100.12 = 0.4999
///   (499.9 ppm KH per g/L; K+ ≈ 390.5 ppm, HCO3- ≈ 609.5 ppm per g/L)
///
/// Bicarbonate salts contribute 0.5 mol CaCO3 equivalent per mol salt because
/// HCO3- has a single negative charge versus CO3^2-.
abstract final class WaterMolarFactors {
  static const double caco3 = 100.0869;

  // Salt molar masses (g/mol)
  static const double epsomMolarMass = 246.47; // MgSO4·7H2O
  static const double gypsumMolarMass = 172.17; // CaSO4·2H2O
  static const double calciumChlorideMolarMass = 147.01; // CaCl2·2H2O
  static const double magnesiumChlorideMolarMass = 203.30; // MgCl2·6H2O
  static const double bakingSodaMolarMass = 84.007; // NaHCO3
  static const double potassiumBicarbonateMolarMass = 100.115; // KHCO3

  // Individual ion molar masses (g/mol)
  static const double caIon = 40.078;
  static const double mgIon = 24.305;
  static const double naIon = 22.990;
  static const double kIon = 39.098;
  static const double so4Ion = 96.06;
  static const double clIon = 35.453;
  static const double hco3Ion = 61.017;

  // GH / KH ppm as CaCO3 per 1 g/L of salt (1000 mg/L × factor)
  static const double epsomGhPerGpl = (caco3 / epsomMolarMass) * 1000.0;
  static const double gypsumGhPerGpl = (caco3 / gypsumMolarMass) * 1000.0;
  static const double calciumChlorideGhPerGpl =
      (caco3 / calciumChlorideMolarMass) * 1000.0;
  static const double magnesiumChlorideGhPerGpl =
      (caco3 / magnesiumChlorideMolarMass) * 1000.0;
  static const double bakingSodaKhPerGpl =
      (0.5 * caco3 / bakingSodaMolarMass) * 1000.0;
  static const double potassiumBicarbonateKhPerGpl =
      (0.5 * caco3 / potassiumBicarbonateMolarMass) * 1000.0;

  // Dissolved ion mass fractions (used for estimated TDS in mg/L)
  static const double epsomMgFraction = mgIon / epsomMolarMass;
  static const double epsomSo4Fraction = so4Ion / epsomMolarMass;
  static const double gypsumCaFraction = caIon / gypsumMolarMass;
  static const double gypsumSo4Fraction = so4Ion / gypsumMolarMass;
  static const double calciumChlorideCaFraction =
      caIon / calciumChlorideMolarMass;
  static const double calciumChlorideClFraction =
      (2 * clIon) / calciumChlorideMolarMass;
  static const double magnesiumChlorideMgFraction =
      mgIon / magnesiumChlorideMolarMass;
  static const double magnesiumChlorideClFraction =
      (2 * clIon) / magnesiumChlorideMolarMass;
  static const double bakingSodaNaFraction = naIon / bakingSodaMolarMass;
  static const double bakingSodaHco3Fraction = hco3Ion / bakingSodaMolarMass;
  static const double potassiumBicarbonateKFraction =
      kIon / potassiumBicarbonateMolarMass;
  static const double potassiumBicarbonateHco3Fraction =
      hco3Ion / potassiumBicarbonateMolarMass;
}

/// General hardness classification relative to typical filter coffee targets.
enum HardnessBand {
  soft('Soft'),
  balanced('Balanced'),
  hard('Hard');

  const HardnessBand(this.label);
  final String label;
}

/// Alkalinity (buffer) classification relative to typical SCA-ish targets.
enum BufferBand {
  low('Low buffer'),
  ideal('Ideal buffer'),
  high('High buffer');

  const BufferBand(this.label);
  final String label;
}

/// Computed mineral profile for a brewing water recipe (all values in ppm / mg/L).
class WaterChemistryProfile {
  const WaterChemistryProfile({
    required this.magnesiumHardnessPpm,
    required this.calciumHardnessPpm,
    required this.totalHardnessGhPpm,
    required this.alkalinityKhPpm,
    required this.estimatedTdsPpm,
    required this.sodiumPpm,
    required this.potassiumPpm,
    required this.sulfatePpm,
    required this.chloridePpm,
    required this.bicarbonatePpm,
    required this.caToMgRatio,
    required this.hardnessBand,
    required this.bufferBand,
  });

  final double magnesiumHardnessPpm;
  final double calciumHardnessPpm;
  final double totalHardnessGhPpm;
  final double alkalinityKhPpm;
  final double estimatedTdsPpm;
  final double sodiumPpm;
  final double potassiumPpm;
  final double sulfatePpm;
  final double chloridePpm;
  final double bicarbonatePpm;

  /// Ratio of calcium hardness to magnesium hardness (as CaCO3). Null when Mg = 0.
  final double? caToMgRatio;

  final HardnessBand hardnessBand;
  final BufferBand bufferBand;

  bool get isTdsInScaRange =>
      estimatedTdsPpm >= WaterChemistry.scaTdsMinPpm &&
      estimatedTdsPpm <= WaterChemistry.scaTdsMaxPpm;
}

/// Pure water chemistry math, classifications, and reference profiles.
abstract final class WaterChemistry {
  // SCA-inspired reference copy values (ppm as CaCO3 / mg/L).
  static const double scaTdsMinPpm = 50.0;
  static const double scaTdsMaxPpm = 175.0;
  static const double scaTargetGhPpm = 68.0;
  static const double scaTargetKhPpm = 40.0;

  // Classification thresholds (ppm as CaCO3).
  static const double softGhMax = 45.0;
  static const double balancedGhMax = 90.0;
  static const double lowKhMax = 25.0;
  static const double idealKhMax = 55.0;

  /// Computes the mineral profile from salt masses and batch volume.
  static WaterChemistryProfile analyze({
    required double volumeMl,
    double epsomGrams = 0,
    double gypsumGrams = 0,
    double bakingSodaGrams = 0,
    double calciumChlorideGrams = 0,
    double magnesiumChlorideGrams = 0,
    double potassiumBicarbonateGrams = 0,
  }) {
    if (volumeMl <= 0 || !volumeMl.isFinite) {
      return const WaterChemistryProfile(
        magnesiumHardnessPpm: 0,
        calciumHardnessPpm: 0,
        totalHardnessGhPpm: 0,
        alkalinityKhPpm: 0,
        estimatedTdsPpm: 0,
        sodiumPpm: 0,
        potassiumPpm: 0,
        sulfatePpm: 0,
        chloridePpm: 0,
        bicarbonatePpm: 0,
        caToMgRatio: null,
        hardnessBand: HardnessBand.soft,
        bufferBand: BufferBand.low,
      );
    }

    final litres = volumeMl / 1000.0;
    final epsomGpl = epsomGrams / litres;
    final gypsumGpl = gypsumGrams / litres;
    final sodaGpl = bakingSodaGrams / litres;
    final cacl2Gpl = calciumChlorideGrams / litres;
    final mgcl2Gpl = magnesiumChlorideGrams / litres;
    final khco3Gpl = potassiumBicarbonateGrams / litres;

    final mgHardness =
        epsomGpl * WaterMolarFactors.epsomGhPerGpl +
        mgcl2Gpl * WaterMolarFactors.magnesiumChlorideGhPerGpl;
    final caHardness =
        gypsumGpl * WaterMolarFactors.gypsumGhPerGpl +
        cacl2Gpl * WaterMolarFactors.calciumChlorideGhPerGpl;
    final totalGh = mgHardness + caHardness;
    final alkalinityKh =
        sodaGpl * WaterMolarFactors.bakingSodaKhPerGpl +
        khco3Gpl * WaterMolarFactors.potassiumBicarbonateKhPerGpl;

    final caPpm =
        (gypsumGpl * WaterMolarFactors.gypsumCaFraction +
            cacl2Gpl * WaterMolarFactors.calciumChlorideCaFraction) *
        1000.0;
    final mgPpm =
        (epsomGpl * WaterMolarFactors.epsomMgFraction +
            mgcl2Gpl * WaterMolarFactors.magnesiumChlorideMgFraction) *
        1000.0;
    final naPpm = sodaGpl * WaterMolarFactors.bakingSodaNaFraction * 1000.0;
    final kPpm =
        khco3Gpl * WaterMolarFactors.potassiumBicarbonateKFraction * 1000.0;
    final so4Ppm =
        (epsomGpl * WaterMolarFactors.epsomSo4Fraction +
            gypsumGpl * WaterMolarFactors.gypsumSo4Fraction) *
        1000.0;
    final clPpm =
        (cacl2Gpl * WaterMolarFactors.calciumChlorideClFraction +
            mgcl2Gpl * WaterMolarFactors.magnesiumChlorideClFraction) *
        1000.0;
    final hco3Ppm =
        (sodaGpl * WaterMolarFactors.bakingSodaHco3Fraction +
            khco3Gpl * WaterMolarFactors.potassiumBicarbonateHco3Fraction) *
        1000.0;

    // Sum of dissolved anhydrous ions gives an accurate conductivity-free TDS estimate.
    final estimatedTds =
        caPpm + mgPpm + naPpm + kPpm + so4Ppm + clPpm + hco3Ppm;

    final caToMg = mgHardness > 0.0001 ? caHardness / mgHardness : null;

    return WaterChemistryProfile(
      magnesiumHardnessPpm: mgHardness,
      calciumHardnessPpm: caHardness,
      totalHardnessGhPpm: totalGh,
      alkalinityKhPpm: alkalinityKh,
      estimatedTdsPpm: estimatedTds,
      sodiumPpm: naPpm,
      potassiumPpm: kPpm,
      sulfatePpm: so4Ppm,
      chloridePpm: clPpm,
      bicarbonatePpm: hco3Ppm,
      caToMgRatio: caToMg,
      hardnessBand: classifyHardness(totalGh),
      bufferBand: classifyBuffer(alkalinityKh),
    );
  }

  /// Convenience wrapper for a saved [WaterRecipe].
  static WaterChemistryProfile analyzeRecipe(WaterRecipe recipe) => analyze(
    volumeMl: recipe.volumeMl,
    epsomGrams: recipe.epsomGrams,
    gypsumGrams: recipe.gypsumGrams,
    bakingSodaGrams: recipe.bakingSodaGrams,
    calciumChlorideGrams: recipe.calciumChlorideGrams,
    magnesiumChlorideGrams: recipe.magnesiumChlorideGrams,
    potassiumBicarbonateGrams: recipe.potassiumBicarbonateGrams,
  );

  /// Classifies total hardness (ppm as CaCO3).
  static HardnessBand classifyHardness(double ghPpm) {
    if (ghPpm < softGhMax) return HardnessBand.soft;
    if (ghPpm <= balancedGhMax) return HardnessBand.balanced;
    return HardnessBand.hard;
  }

  /// Classifies alkalinity / buffer (ppm as CaCO3).
  static BufferBand classifyBuffer(double khPpm) {
    if (khPpm < lowKhMax) return BufferBand.low;
    if (khPpm <= idealKhMax) return BufferBand.ideal;
    return BufferBand.high;
  }

  /// Human-readable guidance comparing the profile to SCA-ish targets
  /// (TDS 50–175 ppm, GH ~68 ppm, KH ~40 ppm).
  static String advice(WaterChemistryProfile profile) {
    final notes = <String>[];
    switch (profile.hardnessBand) {
      case HardnessBand.soft:
        notes.add(
          'Soft water highlights delicacy, but may taste flat or thin. '
          'Add Epsom or gypsum toward ~68 ppm GH for fuller sweetness.',
        );
      case HardnessBand.balanced:
        notes.add(
          'Hardness sits in the balanced zone near the ~68 ppm SCA reference.',
        );
      case HardnessBand.hard:
        notes.add(
          'Hard water can feel heavy or chalky and risks kettle scale. '
          'Dilute with distilled/RO water or reduce Ca/Mg salts.',
        );
    }

    switch (profile.bufferBand) {
      case BufferBand.low:
        notes.add(
          'Low buffer lets bright acids pop, though very light roasts may '
          'taste sharp. Add a touch of baking soda or KHCO3 toward ~40 ppm KH.',
        );
      case BufferBand.ideal:
        notes.add('Buffer is in the ideal zone near ~40 ppm KH.');
      case BufferBand.high:
        notes.add(
          'High buffer mutes fruitiness and can taste flat. Lower bicarbonate '
          'salts or blend with soft water.',
        );
    }

    if (profile.estimatedTdsPpm > scaTdsMaxPpm) {
      notes.add(
        'Estimated TDS exceeds the 50–175 ppm reference range.',
      );
    }
    return notes.join(' ');
  }

  /// Scales every salt mass in [recipe] proportionally to [targetVolumeMl].
  /// Returns the original recipe unchanged when volumes are non-positive.
  static WaterRecipe scaleToVolume(WaterRecipe recipe, double targetVolumeMl) {
    if (recipe.volumeMl <= 0 ||
        targetVolumeMl <= 0 ||
        !recipe.volumeMl.isFinite ||
        !targetVolumeMl.isFinite) {
      return recipe;
    }
    final factor = targetVolumeMl / recipe.volumeMl;
    return recipe.copyWith(
      volumeMl: targetVolumeMl,
      epsomGrams: recipe.epsomGrams * factor,
      gypsumGrams: recipe.gypsumGrams * factor,
      bakingSodaGrams: recipe.bakingSodaGrams * factor,
      calciumChlorideGrams: recipe.calciumChlorideGrams * factor,
      magnesiumChlorideGrams: recipe.magnesiumChlorideGrams * factor,
      potassiumBicarbonateGrams: recipe.potassiumBicarbonateGrams * factor,
    );
  }

  /// Computes how much of two source waters to mix to hit [targetTdsPpm]
  /// in [totalVolumeMl]. Returns null when inputs are invalid or when
  /// [targetTdsPpm] lies outside `[min(low, high), max(low, high)]`.
  static WaterBlendResult? blendToTargetTds({
    required double waterATdsPpm,
    required double waterBTdsPpm,
    required double targetTdsPpm,
    required double totalVolumeMl,
  }) {
    if (!waterATdsPpm.isFinite ||
        !waterBTdsPpm.isFinite ||
        !targetTdsPpm.isFinite ||
        !totalVolumeMl.isFinite) {
      return null;
    }
    if (waterATdsPpm < 0 ||
        waterBTdsPpm < 0 ||
        targetTdsPpm < 0 ||
        totalVolumeMl <= 0) {
      return null;
    }
    final diff = waterBTdsPpm - waterATdsPpm;
    if (diff.abs() < 1e-9) {
      if ((targetTdsPpm - waterATdsPpm).abs() < 1e-6) {
        return WaterBlendResult(
          volumeAMl: totalVolumeMl / 2,
          volumeBMl: totalVolumeMl / 2,
          fractionA: 0.5,
          resultingTdsPpm: waterATdsPpm,
        );
      }
      return null;
    }
    final fractionB = (targetTdsPpm - waterATdsPpm) / diff;
    if (fractionB < -1e-9 || fractionB > 1.0 + 1e-9) {
      return null;
    }
    final clampedB = fractionB.clamp(0.0, 1.0);
    final fractionA = 1.0 - clampedB;
    return WaterBlendResult(
      volumeAMl: totalVolumeMl * fractionA,
      volumeBMl: totalVolumeMl * clampedB,
      fractionA: fractionA,
      resultingTdsPpm:
          waterATdsPpm * fractionA + waterBTdsPpm * clampedB,
    );
  }

  /// Validates water recipe form inputs. Returns an error message or null.
  static String? validate({
    required String name,
    required double? volumeMl,
    double? epsomGrams,
    double? gypsumGrams,
    double? bakingSodaGrams,
    double? calciumChlorideGrams,
    double? magnesiumChlorideGrams,
    double? potassiumBicarbonateGrams,
  }) {
    if (name.trim().isEmpty) {
      return 'Enter a recipe name before saving.';
    }
    if (volumeMl == null || volumeMl <= 0 || !volumeMl.isFinite) {
      return 'Enter a positive batch volume in mL.';
    }
    final salts = <String, double?>{
      'Epsom salt': epsomGrams,
      'Gypsum': gypsumGrams,
      'Baking soda': bakingSodaGrams,
      'Calcium chloride': calciumChlorideGrams,
      'Magnesium chloride': magnesiumChlorideGrams,
      'Potassium bicarbonate': potassiumBicarbonateGrams,
    };
    for (final entry in salts.entries) {
      final value = entry.value;
      if (value != null && (!value.isFinite || value < 0)) {
        return '${entry.key} must be zero or a positive number.';
      }
    }
    return null;
  }

  /// Static reference copy profiles inspired by common specialty targets.
  /// These are never persisted automatically; users apply them to the form
  /// and save explicitly.
  static const List<WaterProfilePreset> referenceProfiles = [
    WaterProfilePreset(
      id: 'sca',
      label: 'SCA target',
      description: 'Reference ~68 GH / ~40 KH',
      targetMgGhPpm: 40,
      targetCaGhPpm: 28,
      targetKhPpm: 40,
      usePotashBuffer: false,
    ),
    WaterProfilePreset(
      id: 'bright',
      label: 'Light & bright',
      description: 'Lower buffer for floral pour-overs',
      targetMgGhPpm: 40,
      targetCaGhPpm: 15,
      targetKhPpm: 20,
      usePotashBuffer: true,
    ),
    WaterProfilePreset(
      id: 'balanced',
      label: 'Balanced filter',
      description: 'Sweet everyday brew water',
      targetMgGhPpm: 35,
      targetCaGhPpm: 30,
      targetKhPpm: 35,
      usePotashBuffer: false,
    ),
    WaterProfilePreset(
      id: 'espresso',
      label: 'Espresso soft',
      description: 'Lower scale risk with steady crema',
      targetMgGhPpm: 30,
      targetCaGhPpm: 15,
      targetKhPpm: 35,
      usePotashBuffer: true,
    ),
  ];
}

/// Mixing volumes for blending two waters to hit a target TDS.
class WaterBlendResult {
  const WaterBlendResult({
    required this.volumeAMl,
    required this.volumeBMl,
    required this.fractionA,
    required this.resultingTdsPpm,
  });

  final double volumeAMl;
  final double volumeBMl;
  final double fractionA;
  final double resultingTdsPpm;

  double get fractionB => 1.0 - fractionA;
}

/// Static reference target profile copy for filling the calculator form.
class WaterProfilePreset {
  const WaterProfilePreset({
    required this.id,
    required this.label,
    required this.description,
    required this.targetMgGhPpm,
    required this.targetCaGhPpm,
    required this.targetKhPpm,
    this.usePotashBuffer = false,
  });

  final String id;
  final String label;
  final String description;
  final double targetMgGhPpm;
  final double targetCaGhPpm;
  final double targetKhPpm;

  /// When true, computes KH using KHCO3; otherwise uses baking soda (NaHCO3).
  final bool usePotashBuffer;

  /// Computes salt gram weights needed for [volumeMl] of distilled/RO base.
  WaterRecipeSalts saltsForVolume(double volumeMl) {
    final litres = volumeMl > 0 && volumeMl.isFinite ? volumeMl / 1000.0 : 1.0;
    final epsom = (targetMgGhPpm / WaterMolarFactors.epsomGhPerGpl) * litres;
    final gypsum = (targetCaGhPpm / WaterMolarFactors.gypsumGhPerGpl) * litres;
    final bakingSoda = usePotashBuffer
        ? 0.0
        : (targetKhPpm / WaterMolarFactors.bakingSodaKhPerGpl) * litres;
    final khco3 = usePotashBuffer
        ? (targetKhPpm / WaterMolarFactors.potassiumBicarbonateKhPerGpl) *
              litres
        : 0.0;
    return WaterRecipeSalts(
      epsomGrams: epsom,
      gypsumGrams: gypsum,
      bakingSodaGrams: bakingSoda,
      calciumChlorideGrams: 0,
      magnesiumChlorideGrams: 0,
      potassiumBicarbonateGrams: khco3,
    );
  }
}

/// Gram weights for the six supported brewing water salts.
class WaterRecipeSalts {
  const WaterRecipeSalts({
    this.epsomGrams = 0,
    this.gypsumGrams = 0,
    this.bakingSodaGrams = 0,
    this.calciumChlorideGrams = 0,
    this.magnesiumChlorideGrams = 0,
    this.potassiumBicarbonateGrams = 0,
  });

  final double epsomGrams;
  final double gypsumGrams;
  final double bakingSodaGrams;
  final double calciumChlorideGrams;
  final double magnesiumChlorideGrams;
  final double potassiumBicarbonateGrams;
}
