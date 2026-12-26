import 'package:brewlog/domain/logic/date_utils.dart';
import 'package:brewlog/domain/logic/unit_converter.dart';
import 'package:brewlog/domain/models/app_preferences.dart';
import 'package:brewlog/domain/models/brew_records.dart';
import 'package:brewlog/domain/models/equipment_type.dart';
import 'package:brewlog/domain/models/freshness_status.dart';
import 'package:brewlog/domain/models/roast_level.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Domain enums', () {
    for (final level in RoastLevel.values) {
      test('RoastLevel.${level.name} round-trips code', () {
        expect(RoastLevel.fromCode(level.code), level);
        expect(RoastLevel.isValidCode(level.code), isTrue);
        expect(level.label, isNotEmpty);
        expect(level.shortLabel, isNotEmpty);
      });
    }

    test('RoastLevel rejects unknown codes safely', () {
      expect(RoastLevel.fromCode('charred'), RoastLevel.other);
      expect(RoastLevel.fromCode(null), RoastLevel.other);
      expect(RoastLevel.isValidCode('charred'), isFalse);
    });

    for (final type in EquipmentType.values) {
      test('EquipmentType.${type.name} round-trips code', () {
        expect(EquipmentType.fromCode(type.code), type);
        expect(EquipmentType.isValidCode(type.code), isTrue);
        expect(type.label, isNotEmpty);
      });
    }

    test('EquipmentType rejects unknown codes safely', () {
      expect(EquipmentType.fromCode('espresso_machine'), EquipmentType.other);
      expect(EquipmentType.isValidCode('invalid'), isFalse);
    });

    for (final status in FreshnessStatus.values) {
      test('FreshnessStatus.${status.name} round-trips code', () {
        expect(FreshnessStatus.fromCode(status.code), status);
        expect(status.label, isNotEmpty);
      });
    }

    test('FreshnessStatus unknown fallback', () {
      expect(FreshnessStatus.fromCode('mystery'), FreshnessStatus.unknown);
      expect(FreshnessStatus.fromCode(null), FreshnessStatus.unknown);
    });

    for (final pref in AppThemePref.values) {
      test('AppThemePref.${pref.name} round-trips code', () {
        expect(AppThemePref.fromCode(pref.code), pref);
        expect(AppThemePref.isValidCode(pref.code), isTrue);
      });
    }

    test('WeightUnit and TempUnit round-trip and fallback', () {
      expect(WeightUnit.fromCode('g'), WeightUnit.grams);
      expect(WeightUnit.fromCode('oz'), WeightUnit.ounces);
      expect(WeightUnit.fromCode('lb'), WeightUnit.grams);
      expect(WeightUnit.isValidCode('oz'), isTrue);
      expect(WeightUnit.isValidCode('kg'), isFalse);

      expect(TempUnit.fromCode('C'), TempUnit.celsius);
      expect(TempUnit.fromCode('F'), TempUnit.fahrenheit);
      expect(TempUnit.fromCode('K'), TempUnit.celsius);
      expect(TempUnit.isValidCode('F'), isTrue);
      expect(TempUnit.isValidCode('K'), isFalse);
    });
  });

  group('Domain models computed properties and copyWith', () {
    final now = DateTime(2026, 12, 26, 8, 30);

    test('CoffeeBean remainingRatio, isActive, pricePerGram', () {
      final bean = CoffeeBean(
        id: 1,
        name: 'Kenya Nyeri',
        roaster: 'Roast Co',
        origin: 'Kenya',
        roastDate: DateTime(2026, 12, 16),
        roastLevel: RoastLevel.light,
        bagSizeGrams: 250,
        remainingGrams: 125,
        price: 20,
        createdAt: now,
        updatedAt: now,
      );
      expect(bean.remainingRatio, 0.5);
      expect(bean.isActive, isTrue);
      expect(bean.pricePerGram, closeTo(0.08, 0.0001));
      expect(bean.copyWith(isFinished: true).isActive, isFalse);
      expect(bean.copyWith(isArchived: true).isActive, isFalse);
      expect(bean.copyWith(roaster: null).roaster, isNull);
      expect(bean.copyWith(roastDate: null).roastDate, isNull);
      expect(bean.copyWith(bagSizeGrams: 0).remainingRatio, 0);
      expect(bean.copyWith(price: null).pricePerGram, isNull);
    });

    test('BrewSession ratio and copyWith sentinel clearing', () {
      final brew = BrewSession(
        id: 1,
        beanId: 2,
        methodId: 3,
        brewedAt: now,
        doseGrams: 18,
        yieldGrams: 288,
        waterTempC: 93,
        rating: 4.5,
        createdAt: now,
        updatedAt: now,
      );
      expect(brew.ratio, closeTo(16.0, 0.0001));
      expect(brew.copyWith(doseGrams: 0).ratio, 0);
      expect(brew.copyWith(beanId: null).beanId, isNull);
      expect(brew.copyWith(methodId: null).methodId, isNull);
      expect(brew.copyWith(rating: null).rating, isNull);
    });

    test('BrewRecipe ratio and copyWith', () {
      final recipe = BrewRecipe(
        id: 1,
        name: 'Morning Cup',
        doseGrams: 15,
        yieldGrams: 240,
        createdAt: now,
        updatedAt: now,
      );
      expect(recipe.ratio, closeTo(16.0, 0.0001));
      expect(recipe.copyWith(name: 'Updated').name, 'Updated');
      expect(recipe.copyWith(doseGrams: 0).ratio, 0);
    });
  });

  group('UnitConverter', () {
    test('grams <-> ounces round-trip accuracy', () {
      for (final g in [0.0, 18.0, 250.0, 340.194, 1000.0]) {
        final oz = UnitConverter.gramsToOunces(g);
        expect(UnitConverter.ouncesToGrams(oz), closeTo(g, 0.0001));
      }
      expect(UnitConverter.gramsToOunces(28.349523125), closeTo(1.0, 0.00001));
    });

    test('celsius <-> fahrenheit round-trip accuracy', () {
      expect(UnitConverter.celsiusToFahrenheit(0), closeTo(32, 0.001));
      expect(UnitConverter.celsiusToFahrenheit(100), closeTo(212, 0.001));
      expect(UnitConverter.celsiusToFahrenheit(93), closeTo(199.4, 0.001));
      expect(UnitConverter.fahrenheitToCelsius(212), closeTo(100, 0.001));
      expect(UnitConverter.fahrenheitToCelsius(32), closeTo(0, 0.001));
      for (final c in [20.0, 85.0, 90.5, 96.0, 100.0]) {
        final f = UnitConverter.celsiusToFahrenheit(c);
        expect(UnitConverter.fahrenheitToCelsius(f), closeTo(c, 0.0001));
      }
    });

    test('display/storage weight & temp helpers honor unit enum', () {
      expect(UnitConverter.displayWeight(250, WeightUnit.grams), 250);
      expect(
        UnitConverter.displayWeight(250, WeightUnit.ounces),
        closeTo(8.818, 0.01),
      );
      expect(
        UnitConverter.storageWeight(1, WeightUnit.ounces),
        closeTo(28.3495, 0.001),
      );
      expect(UnitConverter.displayTemp(93, TempUnit.celsius), 93);
      expect(
        UnitConverter.displayTemp(93, TempUnit.fahrenheit),
        closeTo(199.4, 0.1),
      );
      expect(
        UnitConverter.storageTemp(199.4, TempUnit.fahrenheit),
        closeTo(93, 0.1),
      );
    });

    test('formatWeight, formatTemp, formatRatio, formatRating', () {
      expect(UnitConverter.formatWeight(250, WeightUnit.grams), '250 g');
      expect(UnitConverter.formatWeight(18.5, WeightUnit.grams), '18.5 g');
      expect(UnitConverter.formatWeight(28.349523125, WeightUnit.ounces), '1 oz');
      expect(UnitConverter.formatWeight(340, WeightUnit.ounces, compact: true), '12 oz');
      expect(UnitConverter.formatTemp(93, TempUnit.celsius), '93°C');
      expect(UnitConverter.formatTemp(93.5, TempUnit.celsius), '93.5°C');
      expect(UnitConverter.formatTemp(93.3, TempUnit.fahrenheit), '200°F');
      expect(UnitConverter.formatRatio(16.0), '1:16');
      expect(UnitConverter.formatRatio(2.25), '1:2.25');
      expect(UnitConverter.formatRatio(0), '1:—');
      expect(UnitConverter.formatRatio(double.nan), '1:—');
      expect(UnitConverter.formatRating(4.0), '4');
      expect(UnitConverter.formatRating(4.5), '4.5');
      expect(UnitConverter.calculateRatio(18, 36), closeTo(2.0, 0.0001));
      expect(UnitConverter.calculateRatio(0, 36), isNull);
      expect(UnitConverter.calculateRatio(18, null), isNull);
      expect(UnitConverter.calculateRatio(-18, 300), isNull);
    });
  });

  group('BrewDateUtils', () {
    test('daysBetween handles same day, forward, backward, month/year roll', () {
      expect(
        BrewDateUtils.daysBetween(DateTime(2026, 3, 10), DateTime(2026, 3, 10)),
        0,
      );
      expect(
        BrewDateUtils.daysBetween(DateTime(2026, 3, 1), DateTime(2026, 3, 15)),
        14,
      );
      expect(
        BrewDateUtils.daysBetween(DateTime(2026, 3, 15), DateTime(2026, 3, 1)),
        -14,
      );
      expect(
        BrewDateUtils.daysBetween(DateTime(2025, 12, 31), DateTime(2026, 1, 2)),
        2,
      );
      // Leap year 2024
      expect(
        BrewDateUtils.daysBetween(DateTime(2024, 2, 28), DateTime(2024, 3, 1)),
        2,
      );
    });

    test('startOfWeek returns Monday and startOfMonth returns 1st', () {
      // 2026-12-26 is Saturday
      final mon = BrewDateUtils.startOfWeek(DateTime(2026, 12, 26, 15, 45));
      expect(mon, DateTime(2026, 12, 21));
      expect(mon.weekday, DateTime.monday);
      final m = BrewDateUtils.startOfMonth(DateTime(2026, 12, 26));
      expect(m, DateTime(2026, 12, 1));
    });

    test('formatDurationSeconds handles short, long, and negative values', () {
      expect(BrewDateUtils.formatDurationSeconds(0), '0:00');
      expect(BrewDateUtils.formatDurationSeconds(28), '0:28');
      expect(BrewDateUtils.formatDurationSeconds(165), '2:45');
      expect(BrewDateUtils.formatDurationSeconds(3665), '1:01:05');
      expect(BrewDateUtils.formatDurationSeconds(-5), '0:00');
    });

    test('parseDurationSeconds accepts seconds, m:ss, h:mm:ss and rejects bad input', () {
      expect(BrewDateUtils.parseDurationSeconds('165'), 165);
      expect(BrewDateUtils.parseDurationSeconds('2:45'), 165);
      expect(BrewDateUtils.parseDurationSeconds('0:30'), 30);
      expect(BrewDateUtils.parseDurationSeconds('1:05:10'), 3910);
      expect(BrewDateUtils.parseDurationSeconds(''), isNull);
      expect(BrewDateUtils.parseDurationSeconds('-5'), isNull);
      expect(BrewDateUtils.parseDurationSeconds('2:75'), isNull);
      expect(BrewDateUtils.parseDurationSeconds('1:60:00'), isNull);
      expect(BrewDateUtils.parseDurationSeconds('1:2:3:4'), isNull);
      expect(BrewDateUtils.parseDurationSeconds('abc'), isNull);
    });

    test('format helpers and relative days', () {
      final ref = DateTime(2026, 12, 26);
      expect(BrewDateUtils.formatShortDate(ref), '26 Dec 2026');
      expect(BrewDateUtils.formatDayMonth(ref), '26 Dec');
      expect(BrewDateUtils.formatDateTime(DateTime(2026, 12, 26, 7, 5)), '26 Dec, 07:05');
      expect(BrewDateUtils.formatRelativeDays(ref, now: ref), 'Today');
      expect(
        BrewDateUtils.formatRelativeDays(DateTime(2026, 12, 25), now: ref),
        'Yesterday',
      );
      expect(
        BrewDateUtils.formatRelativeDays(DateTime(2026, 12, 20), now: ref),
        '6d ago',
      );
      expect(
        BrewDateUtils.formatRelativeDays(DateTime(2026, 12, 27), now: ref),
        'Tomorrow',
      );
      expect(
        BrewDateUtils.formatRelativeDays(DateTime(2026, 12, 30), now: ref),
        'In 4d',
      );
    });
  });
}
