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

    test('magnesium chloride hexahydrate contributes Mg hardness and chloride', () {
      final p = WaterChemistry.analyze(
        volumeMl: 1000,
        magnesiumChlorideGrams: 0.1,
      );
      expect(p.magnesiumHardnessPpm, closeTo(49.23, 0.05));
      expect(p.chloridePpm, closeTo(34.87, 0.05));
      expect(p.alkalinityKhPpm, 0);
    });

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
}
