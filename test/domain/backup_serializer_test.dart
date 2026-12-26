import 'dart:convert';

import 'package:brewlog/domain/logic/backup_serializer.dart';
import 'package:brewlog/domain/models/app_preferences.dart';
import 'package:brewlog/domain/models/brew_records.dart';
import 'package:brewlog/domain/models/equipment_type.dart';
import 'package:brewlog/domain/models/roast_level.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final ts = DateTime.utc(2026, 12, 26, 8, 30);

  BackupPayload samplePayload() => BackupPayload(
        schemaVersion: BackupSerializer.currentSchemaVersion,
        exportedAt: ts,
        preferences: const AppPreferences(
          themePref: AppThemePref.dark,
          weightUnit: WeightUnit.ounces,
          tempUnit: TempUnit.fahrenheit,
          notificationsEnabled: true,
          onboardingCompleted: true,
        ),
        beans: [
          CoffeeBean(
            id: 1,
            name: 'Ethiopia Worka',
            roaster: 'Roast House',
            origin: 'Ethiopia',
            roastDate: ts.subtract(const Duration(days: 7)),
            roastLevel: RoastLevel.light,
            bagSizeGrams: 250,
            remainingGrams: 196,
            price: 19.5,
            notes: 'Washed heirloom',
            createdAt: ts,
            updatedAt: ts,
          ),
        ],
        methods: [
          BrewMethod(
            id: 1,
            name: 'Cone dripper',
            notes: 'Paper filter',
            defaultRatio: 16,
            defaultTempC: 93,
            createdAt: ts,
            updatedAt: ts,
          ),
        ],
        brews: [
          BrewSession(
            id: 1,
            beanId: 1,
            methodId: 1,
            brewedAt: ts,
            doseGrams: 18,
            yieldGrams: 288,
            waterTempC: 93,
            grindSetting: '22 clicks',
            brewTimeSeconds: 170,
            rating: 4.5,
            tastingNotes: 'Peach tea',
            flavourTags: const ['peach', 'tea'],
            isFavourite: true,
            createdAt: ts,
            updatedAt: ts,
          ),
        ],
        recipes: [
          BrewRecipe(
            id: 1,
            name: 'Bright morning',
            methodId: 1,
            doseGrams: 18,
            yieldGrams: 288,
            waterTempC: 93,
            grindSetting: '22 clicks',
            brewTimeSeconds: 170,
            notes: '30s bloom',
            sourceBrewId: 1,
            createdAt: ts,
            updatedAt: ts,
          ),
        ],
        equipment: [
          EquipmentItem(
            id: 1,
            name: 'Hand grinder',
            type: EquipmentType.grinder,
            brandModel: 'Burr Pro',
            notes: 'Dialed for filter',
            createdAt: ts,
            updatedAt: ts,
          ),
        ],
      );

  Map<String, Object?> encodeMap(BackupPayload p) =>
      jsonDecode(BackupSerializer.encode(p)) as Map<String, Object?>;

  group('BackupSerializer round-trip', () {
    test('encodes and decodes full payload with fidelity', () {
      final raw = BackupSerializer.encode(samplePayload());
      final decoded = BackupSerializer.decode(raw);

      expect(decoded.schemaVersion, 1);
      expect(decoded.preferences.themePref, AppThemePref.dark);
      expect(decoded.preferences.weightUnit, WeightUnit.ounces);
      expect(decoded.preferences.tempUnit, TempUnit.fahrenheit);
      expect(decoded.preferences.notificationsEnabled, isTrue);
      expect(decoded.preferences.onboardingCompleted, isTrue);

      expect(decoded.beans.single.name, 'Ethiopia Worka');
      expect(decoded.beans.single.roastLevel, RoastLevel.light);
      expect(decoded.beans.single.remainingGrams, 196);
      expect(decoded.methods.single.name, 'Cone dripper');
      expect(decoded.brews.single.flavourTags, ['peach', 'tea']);
      expect(decoded.brews.single.isFavourite, isTrue);
      expect(decoded.recipes.single.sourceBrewId, 1);
      expect(decoded.equipment.single.type, EquipmentType.grinder);
    });

    test('encodes and decodes completely empty payload', () {
      final empty = BackupPayload(
        schemaVersion: 1,
        exportedAt: ts,
        preferences: const AppPreferences(),
        beans: const [],
        methods: const [],
        brews: const [],
        recipes: const [],
        equipment: const [],
      );
      final decoded = BackupSerializer.decode(BackupSerializer.encode(empty));
      expect(decoded.isEmpty, isTrue);
    });
  });

  group('BackupSerializer strict validation', () {
    test('rejects empty string, bad JSON, non-object root', () {
      expect(() => BackupSerializer.decode(''), throwsA(isA<BackupValidationException>()));
      expect(() => BackupSerializer.decode('not json'), throwsA(isA<BackupValidationException>()));
      expect(() => BackupSerializer.decode('[]'), throwsA(isA<BackupValidationException>()));
    });

    test('rejects wrong app identifier and schemaVersion', () {
      final m = encodeMap(samplePayload());
      m['app'] = 'OtherApp';
      m['schemaVersion'] = 99;
      expect(
        () => BackupSerializer.decode(jsonEncode(m)),
        throwsA(isA<BackupValidationException>()),
      );
    });

    test('rejects duplicate IDs across entities', () {
      final m = encodeMap(samplePayload());
      final beans = m['beans']! as List<Object?>;
      beans.add(Map<String, Object?>.from(beans.first as Map));
      expect(
        () => BackupSerializer.decode(jsonEncode(m)),
        throwsA(isA<BackupValidationException>()),
      );
    });

    test('rejects dangling foreign key references in brews and recipes', () {
      final m1 = encodeMap(samplePayload());
      final b1 = (m1['brews']! as List<Object?>).first as Map<String, Object?>;
      b1['beanId'] = 999;
      expect(
        () => BackupSerializer.decode(jsonEncode(m1)),
        throwsA(isA<BackupValidationException>()),
      );

      final m2 = encodeMap(samplePayload());
      final b2 = (m2['brews']! as List<Object?>).first as Map<String, Object?>;
      b2['methodId'] = 999;
      expect(
        () => BackupSerializer.decode(jsonEncode(m2)),
        throwsA(isA<BackupValidationException>()),
      );

      final m3 = encodeMap(samplePayload());
      final r3 = (m3['recipes']! as List<Object?>).first as Map<String, Object?>;
      r3['sourceBrewId'] = 888;
      expect(
        () => BackupSerializer.decode(jsonEncode(m3)),
        throwsA(isA<BackupValidationException>()),
      );
    });

    test('rejects remainingGrams exceeding bagSizeGrams', () {
      final m = encodeMap(samplePayload());
      final bean = (m['beans']! as List<Object?>).first as Map<String, Object?>;
      bean['remainingGrams'] = 300;
      expect(
        () => BackupSerializer.decode(jsonEncode(m)),
        throwsA(isA<BackupValidationException>()),
      );
    });

    test('rejects invalid enum codes in bean, equipment, and preferences', () {
      final m1 = encodeMap(samplePayload());
      ((m1['beans']! as List<Object?>).first as Map<String, Object?>)['roastLevel'] = 'burnt';
      expect(() => BackupSerializer.decode(jsonEncode(m1)), throwsA(isA<BackupValidationException>()));

      final m2 = encodeMap(samplePayload());
      ((m2['equipment']! as List<Object?>).first as Map<String, Object?>)['type'] = 'toaster';
      expect(() => BackupSerializer.decode(jsonEncode(m2)), throwsA(isA<BackupValidationException>()));

      final m3 = encodeMap(samplePayload());
      (m3['preferences']! as Map<String, Object?>)['weightUnit'] = 'stone';
      expect(() => BackupSerializer.decode(jsonEncode(m3)), throwsA(isA<BackupValidationException>()));
    });

    test('rejects out-of-range rating, temp, negative dose, and bad dates', () {
      final m = encodeMap(samplePayload());
      final brew = (m['brews']! as List<Object?>).first as Map<String, Object?>;
      brew['rating'] = 6.0;
      brew['waterTempC'] = 150.0;
      brew['doseGrams'] = -5;
      brew['brewedAt'] = 'not-a-date';
      try {
        BackupSerializer.decode(jsonEncode(m));
        fail('Expected BackupValidationException');
      } on BackupValidationException catch (e) {
        expect(e.details.length, greaterThanOrEqualTo(4));
      }
    });

    test('rejects non-string entries inside flavourTags', () {
      final m = encodeMap(samplePayload());
      final brew = (m['brews']! as List<Object?>).first as Map<String, Object?>;
      brew['flavourTags'] = ['citrus', 42];
      expect(
        () => BackupSerializer.decode(jsonEncode(m)),
        throwsA(isA<BackupValidationException>()),
      );
    });
  });
}
