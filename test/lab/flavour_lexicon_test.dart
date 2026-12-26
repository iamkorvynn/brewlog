import 'package:brewlog/domain/logic/flavour_lexicon.dart';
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
}
