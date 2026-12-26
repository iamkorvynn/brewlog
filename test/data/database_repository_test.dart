import 'package:brewlog/data/brewlog_database.dart';
import 'package:brewlog/data/brewlog_repository.dart';
import 'package:brewlog/domain/logic/backup_serializer.dart';
import 'package:brewlog/domain/models/app_preferences.dart';
import 'package:brewlog/domain/models/equipment_type.dart';
import 'package:brewlog/domain/models/roast_level.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late BrewLogDatabase db;
  late BrewLogRepository repo;

  setUp(() {
    db = BrewLogDatabase.inMemory();
    repo = BrewLogRepository(db);
  });

  tearDown(() async {
    await repo.close();
  });

  group('Clean empty initial state', () {
    test('starts completely empty with zero seeded rows', () async {
      expect(await repo.getAllBeans(), isEmpty);
      expect(await repo.getAllMethods(), isEmpty);
      expect(await repo.getAllBrews(), isEmpty);
      expect(await repo.getAllRecipes(), isEmpty);
      expect(await repo.getAllEquipment(), isEmpty);

      final prefs = await repo.getPreferences();
      expect(prefs.themePref, AppThemePref.system);
      expect(prefs.weightUnit, WeightUnit.grams);
      expect(prefs.tempUnit, TempUnit.celsius);
      expect(prefs.notificationsEnabled, isFalse);
      expect(prefs.onboardingCompleted, isFalse);
    });
  });

  group('Beans CRUD and status toggles', () {
    test('creates, reads, updates, finishes, archives, and deletes beans', () async {
      final id = await repo.createBean(
        BeanDraft(
          name: 'Kenya AA',
          roaster: 'Hillside',
          origin: 'Kenya',
          roastDate: DateTime(2026, 12, 15),
          roastLevel: RoastLevel.light,
          bagSizeGrams: 250,
          remainingGrams: 250,
          price: 22.0,
          notes: 'Blackcurrant',
        ),
      );

      final created = await repo.getBeanById(id);
      expect(created, isNotNull);
      expect(created!.name, 'Kenya AA');
      expect(created.roastLevel, RoastLevel.light);
      expect(created.remainingGrams, 250);

      await repo.updateBean(
        id,
        const BeanDraft(
          name: 'Kenya AA Updated',
          bagSizeGrams: 250,
          remainingGrams: 200,
          roastLevel: RoastLevel.mediumLight,
        ),
      );
      final updated = await repo.getBeanById(id);
      expect(updated!.name, 'Kenya AA Updated');
      expect(updated.remainingGrams, 200);
      expect(updated.roastLevel, RoastLevel.mediumLight);

      await repo.setBeanFinished(id, true);
      final finished = await repo.getBeanById(id);
      expect(finished!.isFinished, isTrue);
      expect(finished.remainingGrams, 0);

      await repo.setBeanArchived(id, true);
      final archived = await repo.getBeanById(id);
      expect(archived!.isArchived, isTrue);

      await repo.deleteBean(id);
      expect(await repo.getBeanById(id), isNull);
    });
  });

  group('Brew sessions transactional remaining-grams ledger', () {
    test('logging brew deducts exact dose from linked bean', () async {
      final beanId = await repo.createBean(
        const BeanDraft(name: 'Test Bean', bagSizeGrams: 250, remainingGrams: 250),
      );
      final methodId = await repo.createMethod(
        const MethodDraft(name: 'Manual drip'),
      );

      await repo.logBrew(
        BrewDraft(
          beanId: beanId,
          methodId: methodId,
          brewedAt: DateTime(2026, 12, 26, 8, 0),
          doseGrams: 18,
          yieldGrams: 288,
          rating: 4.5,
          flavourTags: const ['berry', 'honey'],
        ),
      );

      final bean = await repo.getBeanById(beanId);
      expect(bean!.remainingGrams, 232);
    });

    test('logging brew with dose exceeding remaining clamps at 0', () async {
      final beanId = await repo.createBean(
        const BeanDraft(name: 'Nearly Empty', bagSizeGrams: 250, remainingGrams: 10),
      );
      await repo.logBrew(
        BrewDraft(
          beanId: beanId,
          brewedAt: DateTime(2026, 12, 26, 8, 0),
          doseGrams: 20,
          yieldGrams: 320,
        ),
      );
      final bean = await repo.getBeanById(beanId);
      expect(bean!.remainingGrams, 0);
    });

    test('editing brew dose reconciles remaining delta accurately', () async {
      final beanId = await repo.createBean(
        const BeanDraft(name: 'Dial In', bagSizeGrams: 250, remainingGrams: 250),
      );
      final brewId = await repo.logBrew(
        BrewDraft(
          beanId: beanId,
          brewedAt: DateTime(2026, 12, 26, 8, 0),
          doseGrams: 18,
          yieldGrams: 288,
        ),
      );
      expect((await repo.getBeanById(beanId))!.remainingGrams, 232);

      // Lower dose from 18g to 12g -> restores +6g -> 238g
      await repo.updateBrew(
        brewId,
        BrewDraft(
          beanId: beanId,
          brewedAt: DateTime(2026, 12, 26, 8, 0),
          doseGrams: 12,
          yieldGrams: 200,
        ),
      );
      expect((await repo.getBeanById(beanId))!.remainingGrams, 238);

      // Raise dose from 12g to 22g -> deducts -10g -> 228g
      await repo.updateBrew(
        brewId,
        BrewDraft(
          beanId: beanId,
          brewedAt: DateTime(2026, 12, 26, 8, 0),
          doseGrams: 22,
          yieldGrams: 352,
        ),
      );
      expect((await repo.getBeanById(beanId))!.remainingGrams, 228);
    });

    test('editing brew to switch bean restores old bean and deducts new bean', () async {
      final beanA = await repo.createBean(
        const BeanDraft(name: 'Bean A', bagSizeGrams: 250, remainingGrams: 250),
      );
      final beanB = await repo.createBean(
        const BeanDraft(name: 'Bean B', bagSizeGrams: 250, remainingGrams: 200),
      );
      final brewId = await repo.logBrew(
        BrewDraft(
          beanId: beanA,
          brewedAt: DateTime(2026, 12, 26, 8, 0),
          doseGrams: 18,
          yieldGrams: 288,
        ),
      );
      expect((await repo.getBeanById(beanA))!.remainingGrams, 232);
      expect((await repo.getBeanById(beanB))!.remainingGrams, 200);

      await repo.updateBrew(
        brewId,
        BrewDraft(
          beanId: beanB,
          brewedAt: DateTime(2026, 12, 26, 8, 0),
          doseGrams: 15,
          yieldGrams: 240,
        ),
      );
      expect((await repo.getBeanById(beanA))!.remainingGrams, 250);
      expect((await repo.getBeanById(beanB))!.remainingGrams, 185);

      // Unlink bean -> restores Bean B back to 200
      await repo.updateBrew(
        brewId,
        BrewDraft(
          beanId: null,
          brewedAt: DateTime(2026, 12, 26, 8, 0),
          doseGrams: 15,
          yieldGrams: 240,
        ),
      );
      expect((await repo.getBeanById(beanB))!.remainingGrams, 200);
    });

    test('deleting brew restores dose clamped to bagSizeGrams', () async {
      final beanId = await repo.createBean(
        const BeanDraft(name: 'Restore Test', bagSizeGrams: 250, remainingGrams: 250),
      );
      final brewId = await repo.logBrew(
        BrewDraft(
          beanId: beanId,
          brewedAt: DateTime(2026, 12, 26, 8, 0),
          doseGrams: 18,
          yieldGrams: 288,
        ),
      );
      expect((await repo.getBeanById(beanId))!.remainingGrams, 232);

      final deleted = await repo.deleteBrew(brewId);
      expect(deleted, 1);
      expect((await repo.getBeanById(beanId))!.remainingGrams, 250);
    });

    test('toggleBrewFavourite persists', () async {
      final brewId = await repo.logBrew(
        BrewDraft(
          brewedAt: DateTime(2026, 12, 26, 8, 0),
          doseGrams: 18,
          yieldGrams: 36,
        ),
      );
      await repo.toggleBrewFavourite(brewId, true);
      expect((await repo.getBrewById(brewId))!.isFavourite, isTrue);
      await repo.toggleBrewFavourite(brewId, false);
      expect((await repo.getBrewById(brewId))!.isFavourite, isFalse);
    });
  });

  group('Foreign key ON DELETE SET NULL behavior', () {
    test('deleting method nullifies brew.methodId and recipe.methodId without deleting history', () async {
      final methodId = await repo.createMethod(const MethodDraft(name: 'Temp Method'));
      final brewId = await repo.logBrew(
        BrewDraft(
          methodId: methodId,
          brewedAt: DateTime(2026, 12, 26, 8, 0),
          doseGrams: 16,
          yieldGrams: 256,
        ),
      );
      await repo.createRecipe(
        RecipeDraft(
          name: 'Temp Recipe',
          methodId: methodId,
          doseGrams: 16,
          yieldGrams: 256,
          sourceBrewId: brewId,
        ),
      );

      await repo.deleteMethod(methodId);

      expect(await repo.getAllMethods(), isEmpty);
      final brew = await repo.getBrewById(brewId);
      expect(brew, isNotNull);
      expect(brew!.methodId, isNull);
      final recipes = await repo.getAllRecipes();
      expect(recipes.single.methodId, isNull);
    });

    test('deleting bean nullifies brew.beanId preserving brew history', () async {
      final beanId = await repo.createBean(
        const BeanDraft(name: 'Old Bag', bagSizeGrams: 250, remainingGrams: 100),
      );
      final brewId = await repo.logBrew(
        BrewDraft(
          beanId: beanId,
          brewedAt: DateTime(2026, 12, 26, 8, 0),
          doseGrams: 18,
          yieldGrams: 288,
        ),
      );

      await repo.deleteBean(beanId);
      final brew = await repo.getBrewById(brewId);
      expect(brew, isNotNull);
      expect(brew!.beanId, isNull);
    });
  });

  group('Methods, recipes, equipment, and preferences CRUD', () {
    test('equipment CRUD works independently', () async {
      final id = await repo.createEquipment(
        const EquipmentDraft(
          name: 'Flat burr grinder',
          type: EquipmentType.grinder,
          brandModel: 'Model X',
          notes: 'Aligned',
        ),
      );
      expect((await repo.getAllEquipment()).single.type, EquipmentType.grinder);

      await repo.updateEquipment(
        id,
        const EquipmentDraft(
          name: 'Gooseneck kettle',
          type: EquipmentType.kettle,
          brandModel: 'PID 900',
        ),
      );
      final updated = (await repo.getAllEquipment()).single;
      expect(updated.name, 'Gooseneck kettle');
      expect(updated.type, EquipmentType.kettle);

      await repo.deleteEquipment(id);
      expect(await repo.getAllEquipment(), isEmpty);
    });

    test('preferences persist across reads', () async {
      const next = AppPreferences(
        themePref: AppThemePref.dark,
        weightUnit: WeightUnit.ounces,
        tempUnit: TempUnit.fahrenheit,
        notificationsEnabled: true,
        onboardingCompleted: true,
      );
      await repo.savePreferences(next);
      final read = await repo.getPreferences();
      expect(read.themePref, AppThemePref.dark);
      expect(read.weightUnit, WeightUnit.ounces);
      expect(read.tempUnit, TempUnit.fahrenheit);
      expect(read.notificationsEnabled, isTrue);
      expect(read.onboardingCompleted, isTrue);
    });
  });

  group('Backup export/import and clearAllData', () {
    test('export JSON -> clear -> import JSON restores full graph atomically', () async {
      final beanId = await repo.createBean(
        const BeanDraft(
          name: 'Guatemala Huehue',
          roaster: 'Valley',
          bagSizeGrams: 250,
          remainingGrams: 250,
        ),
      );
      final methodId = await repo.createMethod(
        const MethodDraft(name: 'Flat bed', defaultRatio: 16, defaultTempC: 94),
      );
      final brewId = await repo.logBrew(
        BrewDraft(
          beanId: beanId,
          methodId: methodId,
          brewedAt: DateTime(2026, 12, 26, 8, 0),
          doseGrams: 18,
          yieldGrams: 288,
          rating: 4.5,
          flavourTags: const ['caramel', 'apple'],
          isFavourite: true,
        ),
      );
      await repo.createRecipe(
        RecipeDraft(
          name: 'Weekday cup',
          methodId: methodId,
          doseGrams: 18,
          yieldGrams: 288,
          sourceBrewId: brewId,
        ),
      );
      await repo.createEquipment(
        const EquipmentDraft(name: 'Scale', type: EquipmentType.scale),
      );
      await repo.savePreferences(
        const AppPreferences(
          themePref: AppThemePref.light,
          weightUnit: WeightUnit.ounces,
          tempUnit: TempUnit.fahrenheit,
          onboardingCompleted: true,
        ),
      );

      final exported = await repo.exportJson();
      await repo.clearAllData();

      expect(await repo.getAllBeans(), isEmpty);
      expect(await repo.getAllMethods(), isEmpty);
      expect(await repo.getAllBrews(), isEmpty);
      expect(await repo.getAllRecipes(), isEmpty);
      expect(await repo.getAllEquipment(), isEmpty);
      // clearAllData preserves preferences
      expect((await repo.getPreferences()).onboardingCompleted, isTrue);

      final decoded = BackupSerializer.decode(exported);
      await repo.importBackup(decoded);

      expect((await repo.getAllBeans()).single.remainingGrams, 232);
      expect((await repo.getAllMethods()).single.name, 'Flat bed');
      expect((await repo.getAllBrews()).single.flavourTags, ['caramel', 'apple']);
      expect((await repo.getAllRecipes()).single.name, 'Weekday cup');
      expect((await repo.getAllEquipment()).single.type, EquipmentType.scale);
      expect((await repo.getPreferences()).weightUnit, WeightUnit.ounces);
    });
  });
}
