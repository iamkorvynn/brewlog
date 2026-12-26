import '../models/brew_records.dart';
import '../models/lab_records.dart';

/// One changed field between two recipe versions.
class RecipeFieldDiff {
  const RecipeFieldDiff({
    required this.field,
    required this.before,
    required this.after,
  });

  final String field;
  final String before;
  final String after;

  String get summary => '$field: $before → $after';
}

/// Recipe version snapshots, field diffs, and A/B experiment verdicts.
abstract final class RecipeVersioning {
  static List<RecipeVersion> forRecipe(
    List<RecipeVersion> versions,
    int recipeId,
  ) {
    return versions.where((v) => v.recipeId == recipeId).toList()
      ..sort((a, b) => b.versionNumber.compareTo(a.versionNumber));
  }

  static int nextVersionNumber(List<RecipeVersion> versions, int recipeId) {
    final existing = forRecipe(versions, recipeId);
    if (existing.isEmpty) return 1;
    return existing.first.versionNumber + 1;
  }

  /// Snapshot of a recipe's current parameters as a new version record.
  static RecipeVersion snapshot(
    BrewRecipe recipe, {
    required int versionNumber,
    String? changeSummary,
    DateTime? now,
  }) {
    return RecipeVersion(
      id: 0,
      recipeId: recipe.id,
      versionNumber: versionNumber,
      doseGrams: recipe.doseGrams,
      yieldGrams: recipe.yieldGrams,
      waterTempC: recipe.waterTempC,
      grindSetting: recipe.grindSetting,
      brewTimeSeconds: recipe.brewTimeSeconds,
      changeSummary: changeSummary,
      notes: recipe.notes,
      createdAt: now ?? DateTime.now(),
    );
  }

  static String _num(double? value, String unit) => value == null
      ? '—'
      : '${value.toStringAsFixed(value % 1 == 0 ? 0 : 1)}$unit';

  /// Field-by-field diff from [before] to [after] (changed fields only).
  static List<RecipeFieldDiff> diff(RecipeVersion before, RecipeVersion after) {
    final diffs = <RecipeFieldDiff>[];
    void check(String field, String a, String b) {
      if (a != b) {
        diffs.add(RecipeFieldDiff(field: field, before: a, after: b));
      }
    }

    check('Dose', _num(before.doseGrams, 'g'), _num(after.doseGrams, 'g'));
    check('Yield', _num(before.yieldGrams, 'g'), _num(after.yieldGrams, 'g'));
    check(
      'Ratio',
      '1:${(before.yieldGrams / before.doseGrams).toStringAsFixed(1)}',
      '1:${(after.yieldGrams / after.doseGrams).toStringAsFixed(1)}',
    );
    check(
      'Water temp',
      _num(before.waterTempC, '°C'),
      _num(after.waterTempC, '°C'),
    );
    check('Grind', before.grindSetting ?? '—', after.grindSetting ?? '—');
    check(
      'Brew time',
      before.brewTimeSeconds == null ? '—' : '${before.brewTimeSeconds}s',
      after.brewTimeSeconds == null ? '—' : '${after.brewTimeSeconds}s',
    );
    check('Notes', before.notes ?? '—', after.notes ?? '—');
    return diffs;
  }

  /// Whether a recipe differs from its latest saved version.
  static bool hasUnsavedChanges(
    BrewRecipe recipe,
    List<RecipeVersion> versions,
  ) {
    final existing = forRecipe(versions, recipe.id);
    if (existing.isEmpty) return true;
    final current = snapshot(recipe, versionNumber: 0);
    return diff(existing.first, current).isNotEmpty;
  }

  /// A/B verdict from ratings: winner label or null when undecided.
  static String? experimentVerdict(ExperimentNote experiment) {
    if (experiment.winner != null && experiment.winner!.isNotEmpty) {
      return experiment.winner;
    }
    final a = experiment.ratingA;
    final b = experiment.ratingB;
    if (a == null || b == null) return null;
    if ((a - b).abs() < 0.5) return 'Tie — no clear winner';
    return a > b ? 'A: ${experiment.variantA}' : 'B: ${experiment.variantB}';
  }

  static bool isDecided(ExperimentNote experiment) =>
      experimentVerdict(experiment) != null;

  static String? validateExperiment({
    required String name,
    required String variable,
    required String variantA,
    required String variantB,
  }) {
    if (name.trim().isEmpty) return 'Name the experiment.';
    if (variable.trim().isEmpty) {
      return 'Name the one variable you are changing.';
    }
    if (variantA.trim().isEmpty || variantB.trim().isEmpty) {
      return 'Describe both variants A and B.';
    }
    if (variantA.trim() == variantB.trim()) {
      return 'Variants A and B are identical — change one thing.';
    }
    return null;
  }
}
