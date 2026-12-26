import 'package:brewlog/domain/logic/flavour_lexicon.dart';
import 'package:brewlog/domain/models/brew_records.dart';
import 'package:brewlog/domain/models/lab_records.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('FlavourLexicon taxonomy & lookup', () {
    test('contains expected core categories with descriptors', () {
      final names = FlavourLexicon.categoryNames;
      expect(
        names,
        containsAll([
          'Fruity',
          'Floral',
          'Sweet',
          'Nutty',
          'Cocoa',
          'Spice',
          'Roasted',
          'Sour-Green',
          'Other',
        ]),
      );
      for (final category in FlavourLexicon.categories) {
        expect(category.descriptors.length, greaterThanOrEqualTo(5));
      }
    });

    test('descriptorsFor returns matching category case-insensitively', () {
      expect(
        FlavourLexicon.descriptorsFor('fruity'),
        containsAll(['Berry', 'Citrus']),
      );
      expect(FlavourLexicon.descriptorsFor('Unknown'), isEmpty);
    });

    test('categoryForDescriptor resolves known descriptors', () {
      expect(FlavourLexicon.categoryForDescriptor('jasmine'), 'Floral');
      expect(FlavourLexicon.categoryForDescriptor('Dark chocolate'), 'Cocoa');
      expect(FlavourLexicon.categoryForDescriptor('Cardamom'), 'Spice');
    });

    test('categoryForDescriptor falls back to Other for unknown/blank', () {
      expect(FlavourLexicon.categoryForDescriptor('Sea salt'), 'Other');
      expect(FlavourLexicon.categoryForDescriptor('   '), 'Other');
    });

    test('searchDescriptors matches descriptor and category substrings', () {
      final choc = FlavourLexicon.searchDescriptors('choc');
      expect(choc.length, greaterThanOrEqualTo(2));
      expect(choc.every((r) => r.category == 'Cocoa'), isTrue);

      final floral = FlavourLexicon.searchDescriptors('floral');
      expect(floral.length, FlavourLexicon.descriptorsFor('Floral').length);
    });

    test('searchDescriptors with empty query returns full lexicon', () {
      final total = FlavourLexicon.categories.fold<int>(
        0,
        (sum, c) => sum + c.descriptors.length,
      );
      expect(FlavourLexicon.searchDescriptors('').length, total);
    });

    test('validate accepts valid drafts', () {
      expect(
        FlavourLexicon.validate(
          category: 'Fruity',
          descriptor: 'Berry',
          intensity: 3.5,
        ),
        isNull,
      );
      expect(
        FlavourLexicon.validate(
          category: 'Sweet',
          descriptor: 'Honey',
          intensity: 0,
        ),
        isNull,
      );
    });

    test('validate rejects blank fields and out-of-range intensity', () {
      expect(
        FlavourLexicon.validate(
          category: '',
          descriptor: 'Berry',
          intensity: 3,
        ),
        isNotNull,
      );
      expect(
        FlavourLexicon.validate(
          category: 'Fruity',
          descriptor: '  ',
          intensity: 3,
        ),
        isNotNull,
      );
      expect(
        FlavourLexicon.validate(
          category: 'Fruity',
          descriptor: 'Berry',
          intensity: -0.5,
        ),
        isNotNull,
      );
      expect(
        FlavourLexicon.validate(
          category: 'Fruity',
          descriptor: 'Berry',
          intensity: 5.1,
        ),
        isNotNull,
      );
    });
  });

  group('FlavourLexicon palate trends', () {
    final base = DateTime(2026, 12, 1);

    FlavourEntry entry(
      int id,
      String category,
      String descriptor, {
      double intensity = 3,
      int? brewId,
      int dayOffset = 0,
    }) {
      final ts = base.add(Duration(days: dayOffset));
      return FlavourEntry(
        id: id,
        brewId: brewId,
        category: category,
        descriptor: descriptor,
        intensity: intensity,
        tastedAt: ts,
        createdAt: ts,
        updatedAt: ts,
      );
    }

    BrewSession brew(
      int id, {
      double? rating,
      List<String> tags = const [],
      int dayOffset = 0,
    }) {
      final ts = base.add(Duration(days: dayOffset));
      return BrewSession(
        id: id,
        brewedAt: ts,
        doseGrams: 18,
        yieldGrams: 300,
        rating: rating,
        flavourTags: tags,
        createdAt: ts,
        updatedAt: ts,
      );
    }

    test('empty inputs produce empty summary', () {
      final summary = FlavourLexicon.analyzePalate(
        entries: const [],
        brews: const [],
      );
      expect(summary.isEmpty, isTrue);
      expect(summary.totalObservations, 0);
      expect(summary.topDescriptors, isEmpty);
      expect(summary.recentTrend, isNull);
    });

    test('computes category counts and shares summing to 1', () {
      final summary = FlavourLexicon.analyzePalate(
        entries: [
          entry(1, 'Fruity', 'Berry'),
          entry(2, 'Fruity', 'Citrus'),
          entry(3, 'Floral', 'Jasmine'),
          entry(4, 'Cocoa', 'Mocha'),
        ],
        brews: const [],
      );
      expect(summary.totalObservations, 4);
      expect(summary.categoryShares['Fruity'], closeTo(0.5, 0.001));
      expect(summary.categoryShares['Floral'], closeTo(0.25, 0.001));
      expect(summary.categoryShares['Cocoa'], closeTo(0.25, 0.001));
      final sum = summary.categoryShares.values.fold<double>(
        0,
        (a, b) => a + b,
      );
      expect(sum, closeTo(1.0, 0.001));
    });

    test('computes average intensity per category from entries only', () {
      final summary = FlavourLexicon.analyzePalate(
        entries: [
          entry(1, 'Fruity', 'Berry', intensity: 2),
          entry(2, 'Fruity', 'Citrus', intensity: 4),
          entry(3, 'Sweet', 'Honey', intensity: 5),
        ],
        brews: [
          brew(1, tags: const ['Berry']),
        ],
      );
      expect(summary.averageIntensityByCategory['Fruity'], closeTo(3.0, 0.001));
      expect(summary.averageIntensityByCategory['Sweet'], closeTo(5.0, 0.001));
    });

    test('combines entries and brew flavourTags in topDescriptors', () {
      final summary = FlavourLexicon.analyzePalate(
        entries: [entry(1, 'Fruity', 'Berry'), entry(2, 'Sweet', 'Caramel')],
        brews: [
          brew(1, tags: const ['berry', 'Jasmine']),
          brew(2, tags: const ['Berry']),
        ],
      );
      expect(summary.topDescriptors.first.descriptor, 'Berry');
      expect(summary.topDescriptors.first.count, 3);
      expect(summary.totalObservations, 5);
    });

    test('identifies descriptors associated with high-rated brews', () {
      final summary = FlavourLexicon.analyzePalate(
        entries: [
          entry(1, 'Floral', 'Jasmine', brewId: 1),
          entry(2, 'Roasted', 'Ash', brewId: 2),
        ],
        brews: [
          brew(1, rating: 4.5, tags: const ['Bergamot']),
          brew(2, rating: 2.5, tags: const ['Smoky']),
          brew(3, rating: 5.0, tags: const ['Bergamot']),
        ],
      );
      final assoc = summary.highRatingAssociations;
      expect(
        assoc.map((a) => a.descriptor),
        containsAll(['Jasmine', 'Bergamot']),
      );
      expect(assoc.map((a) => a.descriptor), isNot(contains('Ash')));
      expect(assoc.map((a) => a.descriptor), isNot(contains('Smoky')));
      final bergamot = assoc.firstWhere((a) => a.descriptor == 'Bergamot');
      expect(bergamot.averageRating, closeTo(4.75, 0.001));
      expect(bergamot.count, 2);
    });

    test('detects recent-vs-earlier intensity increase', () {
      final summary = FlavourLexicon.analyzePalate(
        entries: [
          entry(1, 'Cocoa', 'Mocha', intensity: 1.5, dayOffset: 0),
          entry(2, 'Cocoa', 'Fudge', intensity: 2.0, dayOffset: 1),
          entry(3, 'Fruity', 'Berry', intensity: 4.0, dayOffset: 5),
          entry(4, 'Fruity', 'Citrus', intensity: 4.5, dayOffset: 6),
        ],
        brews: const [],
      );
      final trend = summary.recentTrend!;
      expect(trend.earlierTopCategory, 'Cocoa');
      expect(trend.recentTopCategory, 'Fruity');
      expect(trend.intensityDelta, closeTo(2.5, 0.001));
      expect(trend.directionLabel, 'More intense');
    });

    test('detects steady intensity trend when delta is small', () {
      final summary = FlavourLexicon.analyzePalate(
        entries: [
          entry(1, 'Sweet', 'Honey', intensity: 3.0, dayOffset: 0),
          entry(2, 'Sweet', 'Caramel', intensity: 3.1, dayOffset: 2),
        ],
        brews: const [],
      );
      expect(summary.recentTrend!.directionLabel, 'Steady');
    });

    test('single entry has null recentTrend', () {
      final summary = FlavourLexicon.analyzePalate(
        entries: [entry(1, 'Nutty', 'Almond')],
        brews: const [],
      );
      expect(summary.recentTrend, isNull);
    });
  });
}
