import 'package:brewlog/domain/logic/extraction_calculator.dart';
import 'package:brewlog/domain/models/lab_records.dart';
import 'package:flutter_test/flutter_test.dart';

ExtractionReading reading({
  double dose = 15,
  double yieldGrams = 250,
  double tds = 1.35,
}) {
  final now = DateTime(2026, 12, 26);
  return ExtractionReading(
    id: 1,
    measuredAt: now,
    doseGrams: dose,
    yieldGrams: yieldGrams,
    tdsPercent: tds,
    createdAt: now,
    updatedAt: now,
  );
}

void main() {
  group('extractionYieldPercent', () {
    test('computes EY = TDS x yield / dose', () {
      expect(
        ExtractionCalculator.extractionYieldPercent(
          doseGrams: 15,
          yieldGrams: 250,
          tdsPercent: 1.35,
        ),
        closeTo(22.5, 0.001),
      );
    });
    test('espresso example lands near 20%', () {
      expect(
        ExtractionCalculator.extractionYieldPercent(
          doseGrams: 18,
          yieldGrams: 36,
          tdsPercent: 10,
        ),
        closeTo(20, 0.001),
      );
    });
    test('rejects zero and negative inputs', () {
      expect(
        ExtractionCalculator.extractionYieldPercent(
          doseGrams: 0,
          yieldGrams: 250,
          tdsPercent: 1.3,
        ),
        isNull,
      );
      expect(
        ExtractionCalculator.extractionYieldPercent(
          doseGrams: 15,
          yieldGrams: -1,
          tdsPercent: 1.3,
        ),
        isNull,
      );
      expect(
        ExtractionCalculator.extractionYieldPercent(
          doseGrams: 15,
          yieldGrams: 250,
          tdsPercent: 0,
        ),
        isNull,
      );
    });
    test('rejects non-finite inputs', () {
      expect(
        ExtractionCalculator.extractionYieldPercent(
          doseGrams: double.nan,
          yieldGrams: 250,
          tdsPercent: 1.3,
        ),
        isNull,
      );
      expect(
        ExtractionCalculator.extractionYieldPercent(
          doseGrams: 15,
          yieldGrams: double.infinity,
          tdsPercent: 1.3,
        ),
        isNull,
      );
    });
  });

  group('inverse solvers', () {
    test('tdsForTargetEy round-trips', () {
      final tds = ExtractionCalculator.tdsForTargetEy(
        doseGrams: 15,
        yieldGrams: 250,
        targetEyPercent: 20,
      )!;
      expect(tds, closeTo(1.2, 0.001));
      expect(
        ExtractionCalculator.extractionYieldPercent(
          doseGrams: 15,
          yieldGrams: 250,
          tdsPercent: tds,
        ),
        closeTo(20, 0.001),
      );
    });
    test('yieldForTargetEy round-trips', () {
      final y = ExtractionCalculator.yieldForTargetEy(
        doseGrams: 20,
        tdsPercent: 1.3,
        targetEyPercent: 19.5,
      )!;
      expect(y, closeTo(300, 0.001));
    });
    test('doseForTargetEy round-trips', () {
      final d = ExtractionCalculator.doseForTargetEy(
        yieldGrams: 36,
        tdsPercent: 9,
        targetEyPercent: 18,
      )!;
      expect(d, closeTo(18, 0.001));
    });
    test('ratio computes 1:X', () {
      expect(
        ExtractionCalculator.ratio(doseGrams: 15, yieldGrams: 240),
        closeTo(16, 0.001),
      );
      expect(ExtractionCalculator.ratio(doseGrams: 0, yieldGrams: 240), isNull);
    });
  });

  group('classify', () {
    test('ideal box centre', () {
      expect(
        ExtractionCalculator.classify(eyPercent: 20, tdsPercent: 1.3),
        ExtractionZone.ideal,
      );
    });
    test('ideal box edges are inclusive', () {
      expect(
        ExtractionCalculator.classify(eyPercent: 18, tdsPercent: 1.15),
        ExtractionZone.ideal,
      );
      expect(
        ExtractionCalculator.classify(eyPercent: 22, tdsPercent: 1.45),
        ExtractionZone.ideal,
      );
    });
    test('under-extracted and weak', () {
      expect(
        ExtractionCalculator.classify(eyPercent: 16, tdsPercent: 1.0),
        ExtractionZone.underExtractedWeak,
      );
    });
    test('under-extracted at normal strength', () {
      expect(
        ExtractionCalculator.classify(eyPercent: 16, tdsPercent: 1.3),
        ExtractionZone.underExtracted,
      );
    });
    test('over-extracted', () {
      expect(
        ExtractionCalculator.classify(eyPercent: 24, tdsPercent: 1.3),
        ExtractionZone.overExtracted,
      );
    });
    test('weak and strong at good EY', () {
      expect(
        ExtractionCalculator.classify(eyPercent: 20, tdsPercent: 1.0),
        ExtractionZone.weak,
      );
      expect(
        ExtractionCalculator.classify(eyPercent: 20, tdsPercent: 1.6),
        ExtractionZone.strong,
      );
    });
    test('espresso strength judged on espresso window', () {
      expect(
        ExtractionCalculator.classify(eyPercent: 20, tdsPercent: 9.5),
        ExtractionZone.ideal,
      );
      expect(
        ExtractionCalculator.classify(eyPercent: 16, tdsPercent: 9.5),
        ExtractionZone.underExtracted,
      );
      expect(
        ExtractionCalculator.classify(eyPercent: 20, tdsPercent: 13),
        ExtractionZone.strong,
      );
    });
    test('every zone has distinct advice', () {
      final advices = ExtractionZone.values
          .map(ExtractionCalculator.advice)
          .toSet();
      expect(advices.length, ExtractionZone.values.length);
    });
  });

  group('aggregates and validation', () {
    test('averageEy and idealShare over readings', () {
      final readings = [
        reading(tds: 1.2), // EY 20 ideal
        reading(tds: 0.96), // EY 16 under/weak
      ];
      expect(ExtractionCalculator.averageEy(readings), closeTo(18, 0.001));
      expect(ExtractionCalculator.idealShare(readings), closeTo(0.5, 0.001));
    });
    test('empty aggregates are safe', () {
      expect(ExtractionCalculator.averageEy(const []), isNull);
      expect(ExtractionCalculator.idealShare(const []), 0);
    });
    test('validate catches bad form values', () {
      expect(
        ExtractionCalculator.validate(
          doseGrams: null,
          yieldGrams: 250,
          tdsPercent: 1.3,
        ),
        isNotNull,
      );
      expect(
        ExtractionCalculator.validate(
          doseGrams: 15,
          yieldGrams: 250,
          tdsPercent: 45,
        ),
        isNotNull,
      );
      expect(
        ExtractionCalculator.validate(
          doseGrams: 250,
          yieldGrams: 15,
          tdsPercent: 1.3,
        ),
        contains('swapped'),
      );
      expect(
        ExtractionCalculator.validate(
          doseGrams: 15,
          yieldGrams: 250,
          tdsPercent: 1.3,
        ),
        isNull,
      );
    });
    test('reading JSON round-trips', () {
      final r = reading();
      final restored = ExtractionReading.fromJson(r.toJson());
      expect(restored.doseGrams, r.doseGrams);
      expect(restored.tdsPercent, r.tdsPercent);
      expect(restored.measuredAt, r.measuredAt);
    });
  });
}
