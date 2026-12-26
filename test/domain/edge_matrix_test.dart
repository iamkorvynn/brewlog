import 'package:brewlog/domain/logic/date_utils.dart';
import 'package:brewlog/domain/logic/freshness_calculator.dart';
import 'package:brewlog/domain/logic/unit_converter.dart';
import 'package:brewlog/domain/logic/validators.dart';
import 'package:brewlog/domain/models/app_preferences.dart';
import 'package:brewlog/domain/models/freshness_status.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final baseNow = DateTime(2026, 12, 26, 12, 0);

  group('Freshness exact day-by-day matrix (days 0..45)', () {
    for (int day = 0; day <= 45; day++) {
      test('day $day maps to expected freshness status', () {
        final roast = DateTime(2026, 12, 26).subtract(Duration(days: day));
        final report = FreshnessCalculator.evaluate(roast, now: baseNow);
        final expected = day <= 3
            ? FreshnessStatus.resting
            : day <= 21
                ? FreshnessStatus.peak
                : day <= 35
                    ? FreshnessStatus.fading
                    : FreshnessStatus.stale;
        expect(report.status, expected);
        expect(report.daysSinceRoast, day);
        expect(report.ringProgress, inInclusiveRange(0.0, 1.0));
        expect(report.summary, isNotEmpty);
      });
    }
  });

  group('Weight conversion matrix (g <-> oz)', () {
    const weights = [
      1.0,
      7.5,
      12.0,
      15.0,
      18.0,
      20.0,
      22.5,
      30.0,
      50.0,
      100.0,
      150.0,
      200.0,
      250.0,
      340.0,
      454.0,
      500.0,
      1000.0,
    ];
    for (final grams in weights) {
      test('round-trips $grams g via oz accurately', () {
        final oz = UnitConverter.displayWeight(grams, WeightUnit.ounces);
        final back = UnitConverter.storageWeight(oz, WeightUnit.ounces);
        expect(back, closeTo(grams, 0.0001));
        expect(UnitConverter.formatWeight(grams, WeightUnit.grams), contains('g'));
        expect(UnitConverter.formatWeight(grams, WeightUnit.ounces), contains('oz'));
      });
    }
  });

  group('Temperature conversion matrix (°C <-> °F)', () {
    const tempsC = [
      0.0,
      4.0,
      20.0,
      60.0,
      75.0,
      80.0,
      85.0,
      88.0,
      90.0,
      92.0,
      93.0,
      94.0,
      95.0,
      96.0,
      98.0,
      100.0,
    ];
    for (final c in tempsC) {
      test('round-trips $c°C via °F accurately', () {
        final f = UnitConverter.displayTemp(c, TempUnit.fahrenheit);
        final back = UnitConverter.storageTemp(f, TempUnit.fahrenheit);
        expect(back, closeTo(c, 0.0001));
        expect(UnitConverter.formatTemp(c, TempUnit.celsius), contains('°C'));
        expect(UnitConverter.formatTemp(c, TempUnit.fahrenheit), contains('°F'));
      });
    }
  });

  group('Ratio calculation matrix', () {
    const cases = [
      (dose: 18.0, yieldG: 36.0, expected: 2.0, label: '1:2'),
      (dose: 18.0, yieldG: 45.0, expected: 2.5, label: '1:2.5'),
      (dose: 18.0, yieldG: 54.0, expected: 3.0, label: '1:3'),
      (dose: 15.0, yieldG: 225.0, expected: 15.0, label: '1:15'),
      (dose: 15.0, yieldG: 240.0, expected: 16.0, label: '1:16'),
      (dose: 15.0, yieldG: 250.0, expected: 16.6667, label: '1:16.7'),
      (dose: 20.0, yieldG: 340.0, expected: 17.0, label: '1:17'),
      (dose: 30.0, yieldG: 500.0, expected: 16.6667, label: '1:16.7'),
      (dose: 100.0, yieldG: 800.0, expected: 8.0, label: '1:8'),
    ];
    for (final c in cases) {
      test('${c.dose}g -> ${c.yieldG}g formats as ${c.label}', () {
        final ratio = UnitConverter.calculateRatio(c.dose, c.yieldG);
        expect(ratio, isNotNull);
        expect(ratio!, closeTo(c.expected, 0.001));
        expect(UnitConverter.formatRatio(ratio), c.label);
      });
    }
  });

  group('Duration parse/format matrix', () {
    const durations = [
      (seconds: 0, formatted: '0:00'),
      (seconds: 25, formatted: '0:25'),
      (seconds: 30, formatted: '0:30'),
      (seconds: 59, formatted: '0:59'),
      (seconds: 60, formatted: '1:00'),
      (seconds: 95, formatted: '1:35'),
      (seconds: 150, formatted: '2:30'),
      (seconds: 165, formatted: '2:45'),
      (seconds: 210, formatted: '3:30'),
      (seconds: 240, formatted: '4:00'),
      (seconds: 600, formatted: '10:00'),
      (seconds: 3600, formatted: '1:00:00'),
      (seconds: 5025, formatted: '1:23:45'),
      (seconds: 43200, formatted: '12:00:00'),
    ];
    for (final d in durations) {
      test('${d.seconds}s round-trips as ${d.formatted}', () {
        final text = BrewDateUtils.formatDurationSeconds(d.seconds);
        expect(text, d.formatted);
        expect(BrewDateUtils.parseDurationSeconds(text), d.seconds);
      });
    }
  });

  group('Validator invalid input matrix', () {
    const badNumbers = ['', ' ', 'abc', '0', '-1', '-0.01', 'NaN', 'Infinity'];
    for (final bad in badNumbers) {
      test('positiveDouble rejects "$bad"', () {
        expect(BrewValidators.positiveDouble(bad, field: 'Dose'), isNotNull);
      });
    }

    const badDurations = ['1:60', '2:99', '-10', '1:2:3:4', 'abc', ':30', '10:'];
    for (final bad in badDurations) {
      test('optionalDuration rejects "$bad"', () {
        expect(BrewValidators.optionalDuration(bad), isNotNull);
      });
    }

    const validRatings = [1.0, 1.5, 2.0, 2.5, 3.0, 3.5, 4.0, 4.5, 5.0];
    for (final r in validRatings) {
      test('rating accepts $r', () {
        expect(BrewValidators.rating(r), isNull);
      });
    }

    const invalidRatings = [0.0, 0.5, 1.2, 2.75, 4.9, 5.5, -1.0];
    for (final r in invalidRatings) {
      test('rating rejects $r', () {
        expect(BrewValidators.rating(r), isNotNull);
      });
    }
  });
}
