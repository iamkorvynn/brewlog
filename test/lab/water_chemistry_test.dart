import 'package:brewlog/domain/logic/water_chemistry.dart';
import 'package:brewlog/domain/models/lab_records.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('WaterChemistry molar factors & analysis', () {
    test('zero volume or empty salts returns zeroed soft/low profile', () {
      final zeroVol = WaterChemistry.analyze(volumeMl: 0, epsomGrams: 1.0);
      expect(zeroVol.totalHardnessGhPpm, 0);
      expect(zeroVol.alkalinityKhPpm, 0);
      expect(zeroVol.estimatedTdsPpm, 0);
      expect(zeroVol.caToMgRatio, isNull);
      expect(zeroVol.hardnessBand, HardnessBand.soft);
      expect(zeroVol.bufferBand, BufferBand.low);

      final pureWater = WaterChemistry.analyze(volumeMl: 1000);
      expect(pureWater.totalHardnessGhPpm, 0);
      expect(pureWater.alkalinityKhPpm, 0);
      expect(pureWater.estimatedTdsPpm, 0);
    });

    test('epsom salt (MgSO4·7H2O) matches molar-mass Mg hardness', () {
      final p = WaterChemistry.analyze(volumeMl: 1000, epsomGrams: 0.1);
      expect(p.magnesiumHardnessPpm, closeTo(40.61, 0.05));
      expect(p.calciumHardnessPpm, 0);
      expect(p.totalHardnessGhPpm, closeTo(40.61, 0.05));
      expect(p.sulfatePpm, closeTo(38.97, 0.05));
      expect(p.caToMgRatio, 0);
    });

    test('gypsum (CaSO4·2H2O) matches molar-mass Ca hardness', () {
      final p = WaterChemistry.analyze(volumeMl: 1000, gypsumGrams: 0.1);
      expect(p.calciumHardnessPpm, closeTo(58.13, 0.05));
      expect(p.magnesiumHardnessPpm, 0);
      expect(p.sulfatePpm, closeTo(55.79, 0.05));
      expect(p.caToMgRatio, isNull);
    });

    test('calcium chloride dihydrate contributes Ca hardness and chloride', () {
      final p = WaterChemistry.analyze(
        volumeMl: 1000,
        calciumChlorideGrams: 0.1,
      );
      expect(p.calciumHardnessPpm, closeTo(68.08, 0.05));
      expect(p.chloridePpm, closeTo(48.23, 0.05));
      expect(p.alkalinityKhPpm, 0);
    });

    test(
      'magnesium chloride hexahydrate contributes Mg hardness and chloride',
      () {
        final p = WaterChemistry.analyze(
          volumeMl: 1000,
          magnesiumChlorideGrams: 0.1,
        );
        expect(p.magnesiumHardnessPpm, closeTo(49.23, 0.05));
        expect(p.chloridePpm, closeTo(34.87, 0.05));
        expect(p.alkalinityKhPpm, 0);
      },
    );

    test('baking soda (NaHCO3) contributes alkalinity KH and sodium', () {
      final p = WaterChemistry.analyze(volumeMl: 1000, bakingSodaGrams: 0.1);
      expect(p.alkalinityKhPpm, closeTo(59.57, 0.05));
      expect(p.sodiumPpm, closeTo(27.36, 0.05));
      expect(p.bicarbonatePpm, closeTo(72.63, 0.05));
      expect(p.totalHardnessGhPpm, 0);
    });

    test('potassium bicarbonate (KHCO3) contributes alkalinity KH and K', () {
      final p = WaterChemistry.analyze(
        volumeMl: 1000,
        potassiumBicarbonateGrams: 0.1,
      );
      expect(p.alkalinityKhPpm, closeTo(49.99, 0.05));
      expect(p.potassiumPpm, closeTo(39.05, 0.05));
      expect(p.bicarbonatePpm, closeTo(60.95, 0.05));
    });

    test('combined recipe computes total GH, Ca:Mg ratio, and TDS', () {
      final now = DateTime(2026, 12, 26);
      final recipe = WaterRecipe(
        id: 1,
        name: 'Balanced',
        volumeMl: 1000,
        epsomGrams: 0.0985,
        gypsumGrams: 0.0482,
        bakingSodaGrams: 0.0671,
        createdAt: now,
        updatedAt: now,
      );
      final p = WaterChemistry.analyzeRecipe(recipe);
      expect(p.magnesiumHardnessPpm, closeTo(40.0, 0.2));
      expect(p.calciumHardnessPpm, closeTo(28.0, 0.2));
      expect(p.totalHardnessGhPpm, closeTo(68.0, 0.3));
      expect(p.alkalinityKhPpm, closeTo(40.0, 0.2));
      expect(p.caToMgRatio, closeTo(0.7, 0.02));
      expect(p.isTdsInScaRange, isTrue);
      expect(p.hardnessBand, HardnessBand.balanced);
      expect(p.bufferBand, BufferBand.ideal);
    });

    test('classifies hardness and buffer bands with advice copy', () {
      expect(WaterChemistry.classifyHardness(20), HardnessBand.soft);
      expect(WaterChemistry.classifyHardness(68), HardnessBand.balanced);
      expect(WaterChemistry.classifyHardness(130), HardnessBand.hard);
      expect(WaterChemistry.classifyBuffer(15), BufferBand.low);
      expect(WaterChemistry.classifyBuffer(40), BufferBand.ideal);
      expect(WaterChemistry.classifyBuffer(80), BufferBand.high);

      final hardHigh = WaterChemistry.analyze(
        volumeMl: 1000,
        gypsumGrams: 0.3,
        bakingSodaGrams: 0.2,
      );
      final advice = WaterChemistry.advice(hardHigh);
      expect(advice, contains('Hard water'));
      expect(advice, contains('High buffer'));
      expect(advice, contains('exceeds'));
    });
  });

  group('WaterChemistry scaling, blending, presets & validation', () {
    test('scaleToVolume scales salts proportionally keeping ppm constant', () {
      final now = DateTime(2026, 12, 26);
      final base = WaterRecipe(
        id: 1,
        name: '1L batch',
        volumeMl: 1000,
        epsomGrams: 0.1,
        gypsumGrams: 0.05,
        bakingSodaGrams: 0.04,
        calciumChlorideGrams: 0.02,
        magnesiumChlorideGrams: 0.03,
        potassiumBicarbonateGrams: 0.01,
        createdAt: now,
        updatedAt: now,
      );
      final scaled = WaterChemistry.scaleToVolume(base, 2500);
      expect(scaled.volumeMl, 2500);
      expect(scaled.epsomGrams, closeTo(0.25, 1e-9));
      expect(scaled.gypsumGrams, closeTo(0.125, 1e-9));
      expect(scaled.bakingSodaGrams, closeTo(0.1, 1e-9));
      expect(scaled.calciumChlorideGrams, closeTo(0.05, 1e-9));
      expect(scaled.magnesiumChlorideGrams, closeTo(0.075, 1e-9));
      expect(scaled.potassiumBicarbonateGrams, closeTo(0.025, 1e-9));

      final p1 = WaterChemistry.analyzeRecipe(base);
      final p2 = WaterChemistry.analyzeRecipe(scaled);
      expect(p2.totalHardnessGhPpm, closeTo(p1.totalHardnessGhPpm, 1e-6));
      expect(p2.alkalinityKhPpm, closeTo(p1.alkalinityKhPpm, 1e-6));
      expect(p2.estimatedTdsPpm, closeTo(p1.estimatedTdsPpm, 1e-6));
    });

    test('scaleToVolume returns original recipe on non-positive volumes', () {
      final now = DateTime(2026, 12, 26);
      final base = WaterRecipe(
        id: 1,
        name: 'Bad target',
        volumeMl: 1000,
        epsomGrams: 0.1,
        createdAt: now,
        updatedAt: now,
      );
      expect(WaterChemistry.scaleToVolume(base, 0).epsomGrams, 0.1);
      expect(WaterChemistry.scaleToVolume(base, -500).volumeMl, 1000);
    });

    test('blendToTargetTds computes exact mixing volumes', () {
      final blend = WaterChemistry.blendToTargetTds(
        waterATdsPpm: 0,
        waterBTdsPpm: 200,
        targetTdsPpm: 50,
        totalVolumeMl: 1000,
      );
      expect(blend, isNotNull);
      expect(blend!.volumeAMl, closeTo(750, 1e-6));
      expect(blend.volumeBMl, closeTo(250, 1e-6));
      expect(blend.fractionA, closeTo(0.75, 1e-6));
      expect(blend.fractionB, closeTo(0.25, 1e-6));
      expect(blend.resultingTdsPpm, closeTo(50, 1e-6));
    });

    test('blendToTargetTds works when water A has higher TDS than B', () {
      final blend = WaterChemistry.blendToTargetTds(
        waterATdsPpm: 300,
        waterBTdsPpm: 100,
        targetTdsPpm: 150,
        totalVolumeMl: 800,
      );
      expect(blend, isNotNull);
      expect(blend!.volumeAMl, closeTo(200, 1e-6));
      expect(blend.volumeBMl, closeTo(600, 1e-6));
    });

    test('blendToTargetTds rejects unreachable targets and bad inputs', () {
      expect(
        WaterChemistry.blendToTargetTds(
          waterATdsPpm: 50,
          waterBTdsPpm: 150,
          targetTdsPpm: 200,
          totalVolumeMl: 1000,
        ),
        isNull,
      );
      expect(
        WaterChemistry.blendToTargetTds(
          waterATdsPpm: 100,
          waterBTdsPpm: 100,
          targetTdsPpm: 120,
          totalVolumeMl: 1000,
        ),
        isNull,
      );
      expect(
        WaterChemistry.blendToTargetTds(
          waterATdsPpm: 0,
          waterBTdsPpm: 100,
          targetTdsPpm: 50,
          totalVolumeMl: 0,
        ),
        isNull,
      );
    });

    test(
      'blendToTargetTds handles identical source waters matching target',
      () {
        final blend = WaterChemistry.blendToTargetTds(
          waterATdsPpm: 80,
          waterBTdsPpm: 80,
          targetTdsPpm: 80,
          totalVolumeMl: 500,
        );
        expect(blend, isNotNull);
        expect(blend!.volumeAMl, closeTo(250, 1e-6));
        expect(blend.volumeBMl, closeTo(250, 1e-6));
      },
    );

    test('reference target presets round-trip back to target GH/KH', () {
      for (final preset in WaterChemistry.referenceProfiles) {
        final salts = preset.saltsForVolume(1500);
        final profile = WaterChemistry.analyze(
          volumeMl: 1500,
          epsomGrams: salts.epsomGrams,
          gypsumGrams: salts.gypsumGrams,
          bakingSodaGrams: salts.bakingSodaGrams,
          calciumChlorideGrams: salts.calciumChlorideGrams,
          magnesiumChlorideGrams: salts.magnesiumChlorideGrams,
          potassiumBicarbonateGrams: salts.potassiumBicarbonateGrams,
        );
        expect(
          profile.magnesiumHardnessPpm,
          closeTo(preset.targetMgGhPpm, 0.1),
        );
        expect(profile.calciumHardnessPpm, closeTo(preset.targetCaGhPpm, 0.1));
        expect(profile.alkalinityKhPpm, closeTo(preset.targetKhPpm, 0.1));
      }
    });

    test(
      'validate accepts valid input and rejects blank name or negatives',
      () {
        expect(
          WaterChemistry.validate(
            name: 'Daily filter',
            volumeMl: 1000,
            epsomGrams: 0.1,
          ),
          isNull,
        );
        expect(
          WaterChemistry.validate(name: '   ', volumeMl: 1000),
          contains('recipe name'),
        );
        expect(
          WaterChemistry.validate(name: 'Test', volumeMl: 0),
          contains('volume'),
        );
        expect(
          WaterChemistry.validate(
            name: 'Test',
            volumeMl: 1000,
            gypsumGrams: -1,
          ),
          contains('Gypsum'),
        );
      },
    );
  });
}
