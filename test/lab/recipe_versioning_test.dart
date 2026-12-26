import 'package:brewlog/domain/logic/recipe_versioning.dart';
import 'package:brewlog/domain/models/brew_records.dart';
import 'package:brewlog/domain/models/lab_records.dart';
import 'package:flutter_test/flutter_test.dart';

BrewRecipe recipe({double dose = 15, double yieldGrams = 250, String? grind}) =>
    BrewRecipe(
      id: 1,
      name: 'House V60',
      doseGrams: dose,
      yieldGrams: yieldGrams,
      waterTempC: 93,
      grindSetting: grind ?? '18',
      brewTimeSeconds: 180,
      createdAt: DateTime(2026, 12, 1),
      updatedAt: DateTime(2026, 12, 1),
    );

ExperimentNote experiment({double? a, double? b, String? winner}) =>
    ExperimentNote(
      id: 1,
      name: 'Bloom test',
      variable: 'Bloom time',
      variantA: '30s bloom',
      variantB: '60s bloom',
      ratingA: a,
      ratingB: b,
      winner: winner,
      createdAt: DateTime(2026, 12, 1),
      updatedAt: DateTime(2026, 12, 1),
    );

void main() {
  test('snapshot copies recipe parameters', () {
    final v = RecipeVersioning.snapshot(recipe(), versionNumber: 1);
    expect(v.recipeId, 1);
    expect(v.doseGrams, 15);
    expect(v.grindSetting, '18');
  });
  test('nextVersionNumber increments per recipe', () {
    final versions = [
      RecipeVersioning.snapshot(recipe(), versionNumber: 1),
      RecipeVersioning.snapshot(recipe(), versionNumber: 2),
    ];
    expect(RecipeVersioning.nextVersionNumber(versions, 1), 3);
    expect(RecipeVersioning.nextVersionNumber(versions, 99), 1);
    expect(RecipeVersioning.nextVersionNumber(const [], 1), 1);
  });
  test('diff reports only changed fields with ratio', () {
    final before = RecipeVersioning.snapshot(recipe(), versionNumber: 1);
    final after = RecipeVersioning.snapshot(
      recipe(dose: 18, grind: '16'),
      versionNumber: 2,
    );
    final diffs = RecipeVersioning.diff(before, after);
    final fields = diffs.map((d) => d.field).toList();
    expect(fields, containsAll(['Dose', 'Ratio', 'Grind']));
    expect(fields, isNot(contains('Yield')));
    expect(diffs.first.summary, contains('→'));
  });
  test('identical versions diff empty and no unsaved changes', () {
    final v = RecipeVersioning.snapshot(recipe(), versionNumber: 1);
    expect(RecipeVersioning.diff(v, v), isEmpty);
    expect(RecipeVersioning.hasUnsavedChanges(recipe(), [v]), isFalse);
    expect(RecipeVersioning.hasUnsavedChanges(recipe(dose: 20), [v]), isTrue);
    expect(RecipeVersioning.hasUnsavedChanges(recipe(), const []), isTrue);
  });
  test('experiment verdict from ratings', () {
    expect(
      RecipeVersioning.experimentVerdict(experiment(a: 4.5, b: 3.5)),
      contains('A:'),
    );
    expect(
      RecipeVersioning.experimentVerdict(experiment(a: 3, b: 4.5)),
      contains('B:'),
    );
    expect(
      RecipeVersioning.experimentVerdict(experiment(a: 4, b: 4.2)),
      contains('Tie'),
    );
    expect(RecipeVersioning.experimentVerdict(experiment()), isNull);
    expect(
      RecipeVersioning.experimentVerdict(experiment(winner: 'A by taste')),
      'A by taste',
    );
  });
  test('validateExperiment', () {
    expect(
      RecipeVersioning.validateExperiment(
        name: '',
        variable: 'x',
        variantA: 'a',
        variantB: 'b',
      ),
      isNotNull,
    );
    expect(
      RecipeVersioning.validateExperiment(
        name: 'n',
        variable: 'x',
        variantA: 'same',
        variantB: 'same',
      ),
      contains('identical'),
    );
    expect(
      RecipeVersioning.validateExperiment(
        name: 'n',
        variable: 'x',
        variantA: 'a',
        variantB: 'b',
      ),
      isNull,
    );
  });
}
