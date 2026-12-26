import 'package:brewlog/domain/logic/freshness_calculator.dart';
import 'package:brewlog/domain/logic/validators.dart';
import 'package:brewlog/domain/models/brew_records.dart';
import 'package:brewlog/domain/models/freshness_status.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final now = DateTime(2026, 12, 26, 10, 0);

  group('FreshnessCalculator bands', () {
    test('null roast date is unknown', () {
      final report = FreshnessCalculator.evaluate(null, now: now);
      expect(report.status, FreshnessStatus.unknown);
      expect(report.daysSinceRoast, isNull);
      expect(report.ringProgress, 0.0);
      expect(report.needsAttention, isFalse);
    });

    test('future roast date is unknown', () {
      final report = FreshnessCalculator.evaluate(
        DateTime(2026, 12, 28),
        now: now,
      );
      expect(report.status, FreshnessStatus.unknown);
      expect(report.daysSinceRoast, isNull);
      expect(report.ringProgress, 0.0);
    });

    test('resting band covers days 0..3', () {
      for (final days in [0, 1, 2, 3]) {
        final roast = DateTime(2026, 12, 26 - days);
        final report = FreshnessCalculator.evaluate(roast, now: now);
        expect(report.status, FreshnessStatus.resting, reason: 'day $days');
        expect(report.daysSinceRoast, days);
        expect(report.needsAttention, isFalse);
      }
    });

    test('peak band covers days 4..21', () {
      for (final days in [4, 7, 14, 21]) {
        final roast = DateTime(2026, 12, 26 - days);
        final report = FreshnessCalculator.evaluate(roast, now: now);
        expect(report.status, FreshnessStatus.peak, reason: 'day $days');
        expect(report.daysSinceRoast, days);
        expect(report.needsAttention, isFalse);
      }
    });

    test('fading band covers days 22..35', () {
      for (final days in [22, 28, 35]) {
        final roast = DateTime(2026, 12, 26 - days);
        final report = FreshnessCalculator.evaluate(roast, now: now);
        expect(report.status, FreshnessStatus.fading, reason: 'day $days');
        expect(report.daysSinceRoast, days);
        expect(report.needsAttention, isFalse);
      }
    });

    test('stale band covers days 36+', () {
      for (final days in [36, 45, 90]) {
        final roast = DateTime(2026, 12, 26 - days);
        final report = FreshnessCalculator.evaluate(roast, now: now);
        expect(report.status, FreshnessStatus.stale, reason: 'day $days');
        expect(report.daysSinceRoast, days);
        expect(report.needsAttention, isTrue);
      }
    });

    test('ringProgress decreases monotonically from day 0 to day 45+', () {
      double prev = 2.0;
      for (int days = 0; days <= 50; days++) {
        final roast = DateTime(2026, 12, 26).subtract(Duration(days: days));
        final p = FreshnessCalculator.evaluate(roast, now: now).ringProgress;
        expect(p, inInclusiveRange(0.0, 1.0));
        expect(p <= prev, isTrue, reason: 'day $days should not exceed day ${days - 1}');
        prev = p;
      }
      expect(
        FreshnessCalculator.evaluate(DateTime(2026, 12, 26), now: now).ringProgress,
        1.0,
      );
      expect(
        FreshnessCalculator.evaluate(
          DateTime(2026, 12, 26).subtract(const Duration(days: 60)),
          now: now,
        ).ringProgress,
        0.0,
      );
    });

    test('isRunningLow and needsAttention respect active status', () {
      final lowActive = CoffeeBean(
        id: 1,
        name: 'Low',
        roastDate: DateTime(2026, 12, 16),
        bagSizeGrams: 250,
        remainingGrams: 40,
        createdAt: now,
        updatedAt: now,
      );
      final staleActive = lowActive.copyWith(
        roastDate: DateTime(2026, 11, 1),
        remainingGrams: 180,
      );
      final finishedLow = lowActive.copyWith(isFinished: true, remainingGrams: 0);
      final archivedStale = staleActive.copyWith(isArchived: true);

      expect(FreshnessCalculator.isRunningLow(lowActive), isTrue);
      expect(FreshnessCalculator.needsAttention(lowActive, now: now), isTrue);
      expect(FreshnessCalculator.isRunningLow(staleActive), isFalse);
      expect(FreshnessCalculator.needsAttention(staleActive, now: now), isTrue);
      expect(FreshnessCalculator.isRunningLow(finishedLow), isFalse);
      expect(FreshnessCalculator.needsAttention(finishedLow, now: now), isFalse);
      expect(FreshnessCalculator.needsAttention(archivedStale, now: now), isFalse);
    });

    test('adjustRemaining handles deductions, restores, and zero clamp', () {
      expect(FreshnessCalculator.adjustRemaining(250, -18), 232);
      expect(FreshnessCalculator.adjustRemaining(10, -18), 0);
      expect(FreshnessCalculator.adjustRemaining(0, -5), 0);
      expect(FreshnessCalculator.adjustRemaining(232, 18), 250);
      expect(FreshnessCalculator.adjustRemaining(100.3, -18.1), closeTo(82.2, 0.001));
    });
  });

  group('BrewValidators', () {
    test('requiredName validates empty, whitespace, length, valid', () {
      expect(BrewValidators.requiredName(null), isNotNull);
      expect(BrewValidators.requiredName(''), isNotNull);
      expect(BrewValidators.requiredName('   '), isNotNull);
      expect(BrewValidators.requiredName('a' * 81, maxLength: 80), isNotNull);
      expect(BrewValidators.requiredName('Colombia Pink Bourbon'), isNull);
    });

    test('positiveDouble checks required, finite, >0, max', () {
      expect(BrewValidators.positiveDouble('', field: 'Dose'), isNotNull);
      expect(BrewValidators.positiveDouble('abc', field: 'Dose'), isNotNull);
      expect(BrewValidators.positiveDouble('0', field: 'Dose'), isNotNull);
      expect(BrewValidators.positiveDouble('-5', field: 'Dose'), isNotNull);
      expect(BrewValidators.positiveDouble('NaN', field: 'Dose'), isNotNull);
      expect(BrewValidators.positiveDouble('Infinity', field: 'Dose'), isNotNull);
      expect(BrewValidators.positiveDouble('200000', field: 'Dose', max: 100000), isNotNull);
      expect(BrewValidators.positiveDouble('18.5', field: 'Dose'), isNull);
    });

    test('nonNegativeDouble allows 0 and optional empty', () {
      expect(BrewValidators.nonNegativeDouble('', field: 'Price'), isNull);
      expect(BrewValidators.nonNegativeDouble('', field: 'Price', required: true), isNotNull);
      expect(BrewValidators.nonNegativeDouble('0', field: 'Price'), isNull);
      expect(BrewValidators.nonNegativeDouble('-0.1', field: 'Price'), isNotNull);
      expect(BrewValidators.nonNegativeDouble('18.50', field: 'Price'), isNull);
    });

    test('optionalPositiveDouble skips blank and enforces >0 otherwise', () {
      expect(BrewValidators.optionalPositiveDouble('', field: 'Ratio'), isNull);
      expect(BrewValidators.optionalPositiveDouble('0', field: 'Ratio'), isNotNull);
      expect(BrewValidators.optionalPositiveDouble('16', field: 'Ratio'), isNull);
    });

    test('waterTempCelsius range check', () {
      expect(BrewValidators.waterTempCelsius(null), isNull);
      expect(BrewValidators.waterTempCelsius(0), isNull);
      expect(BrewValidators.waterTempCelsius(93), isNull);
      expect(BrewValidators.waterTempCelsius(100), isNull);
      expect(BrewValidators.waterTempCelsius(-1), isNotNull);
      expect(BrewValidators.waterTempCelsius(110), isNotNull);
      expect(BrewValidators.waterTempCelsius(double.nan), isNotNull);
    });

    test('remainingWithinBag prevents negative and overflow', () {
      expect(BrewValidators.remainingWithinBag(250, 250), isNull);
      expect(BrewValidators.remainingWithinBag(0, 250), isNull);
      expect(BrewValidators.remainingWithinBag(-1, 250), isNotNull);
      expect(BrewValidators.remainingWithinBag(260, 250), isNotNull);
      expect(BrewValidators.remainingWithinBag(0, 0), isNotNull);
    });

    test('rating enforces 1..5 in half-star steps', () {
      expect(BrewValidators.rating(null), isNull);
      for (final valid in [1.0, 1.5, 2.0, 2.5, 3.0, 3.5, 4.0, 4.5, 5.0]) {
        expect(BrewValidators.rating(valid), isNull, reason: 'rating $valid');
      }
      for (final invalid in [0.0, 0.5, 5.5, 3.3, 4.2, double.nan]) {
        expect(BrewValidators.rating(invalid), isNotNull, reason: 'rating $invalid');
      }
    });

    test('optionalDuration validates seconds and m:ss format', () {
      expect(BrewValidators.optionalDuration(''), isNull);
      expect(BrewValidators.optionalDuration('180'), isNull);
      expect(BrewValidators.optionalDuration('2:45'), isNull);
      expect(BrewValidators.optionalDuration('2:99'), isNotNull);
      expect(BrewValidators.optionalDuration('bad'), isNotNull);
      expect(BrewValidators.optionalDuration('999999'), isNotNull);
    });

    test('roastDate rejects future dates', () {
      expect(BrewValidators.roastDate(null, now: now), isNull);
      expect(BrewValidators.roastDate(now, now: now), isNull);
      expect(BrewValidators.roastDate(DateTime(2026, 12, 1), now: now), isNull);
      expect(BrewValidators.roastDate(DateTime(2026, 12, 27), now: now), isNotNull);
    });

    test('parseFlavourTags trims, deduplicates case-insensitively, caps length', () {
      final tags = BrewValidators.parseFlavourTags(
        ' Citrus , chocolate, citrus, , Floral, ${'x' * 50} ',
      );
      expect(tags.length, 4);
      expect(tags[0], 'Citrus');
      expect(tags[1], 'chocolate');
      expect(tags[2], 'Floral');
      expect(tags[3].length, 32);
    });
  });
}
