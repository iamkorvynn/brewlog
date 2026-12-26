import 'package:material_ui/material_ui.dart';

import '../../domain/logic/recipe_versioning.dart';
import '../../domain/models/lab_records.dart';
import '../../state/brewlog_controller.dart';
import '../../theme/brew_colors.dart';
import '../../widgets/lab/lab_components.dart';
import '../../widgets/phosphor_shim.dart';

/// Recipe versioning with diffs, plus A/B experiment notes: snapshot a
/// recipe before tweaking it, see exactly what changed, and record which
/// variant won.
class RecipeVersionsScreen extends StatefulWidget {
  const RecipeVersionsScreen({super.key});

  @override
  State<RecipeVersionsScreen> createState() => _RecipeVersionsScreenState();
}

class _RecipeVersionsScreenState extends State<RecipeVersionsScreen> {
  final _changeSummary = TextEditingController();
  final _expName = TextEditingController();
  final _expVariable = TextEditingController();
  final _expA = TextEditingController();
  final _expB = TextEditingController();
  final _expHypothesis = TextEditingController();
  int? _recipeId;
  double _ratingA = 3;
  double _ratingB = 3;
  bool _rateA = false;
  bool _rateB = false;
  String? _error;

  @override
  void dispose() {
    for (final c in [
      _changeSummary,
      _expName,
      _expVariable,
      _expA,
      _expB,
      _expHypothesis,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _snapshot(BrewLogController controller) async {
    final recipe = controller.recipes
        .where((r) => r.id == _recipeId)
        .firstOrNull;
    if (recipe == null) {
      setState(() => _error = 'Save a recipe first, then snapshot it here.');
      return;
    }
    final version = RecipeVersioning.snapshot(
      recipe,
      versionNumber: RecipeVersioning.nextVersionNumber(
        controller.recipeVersions,
        recipe.id,
      ),
      changeSummary: _changeSummary.text.trim().isEmpty
          ? null
          : _changeSummary.text.trim(),
    );
    await controller.addRecipeVersion(version);
    if (!mounted) return;
    setState(() {
      _error = null;
      _changeSummary.clear();
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Saved ${recipe.name} v${version.versionNumber}')),
    );
  }

  Future<void> _saveExperiment(BrewLogController controller) async {
    final error = RecipeVersioning.validateExperiment(
      name: _expName.text,
      variable: _expVariable.text,
      variantA: _expA.text,
      variantB: _expB.text,
    );
    if (error != null) {
      setState(() => _error = error);
      return;
    }
    final now = DateTime.now();
    await controller.addExperimentNote(
      ExperimentNote(
        id: 0,
        name: _expName.text.trim(),
        recipeId: _recipeId,
        variable: _expVariable.text.trim(),
        hypothesis: _expHypothesis.text.trim().isEmpty
            ? null
            : _expHypothesis.text.trim(),
        variantA: _expA.text.trim(),
        variantB: _expB.text.trim(),
        ratingA: _rateA ? _ratingA : null,
        ratingB: _rateB ? _ratingB : null,
        createdAt: now,
        updatedAt: now,
      ),
    );
    if (!mounted) return;
    setState(() {
      _error = null;
      _expName.clear();
      _expVariable.clear();
      _expA.clear();
      _expB.clear();
      _expHypothesis.clear();
      _rateA = false;
      _rateB = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final controller = BrewLogScope.of(context);
    _recipeId ??= controller.recipes.isEmpty
        ? null
        : controller.recipes.first.id;
    final versions = _recipeId == null
        ? const <RecipeVersion>[]
        : RecipeVersioning.forRecipe(controller.recipeVersions, _recipeId!);

    return Scaffold(
      appBar: AppBar(title: const Text('Versions & experiments')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
        children: [
          LabSectionCard(
            title: 'Recipe versions',
            icon: PhosphorIconsRegular.clockCounterClockwise,
            child: controller.recipes.isEmpty
                ? const LabEmptyState(
                    icon: PhosphorIconsRegular.bookmarkSimple,
                    title: 'No recipes yet',
                    message:
                        'Save a favourite brew as a recipe, then snapshot '
                        'versions here before you tweak it.',
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      DropdownButtonFormField<int?>(
                        initialValue: _recipeId,
                        decoration: labInputDecoration(
                          'Recipe',
                          icon: PhosphorIconsRegular.bookmarkSimple,
                        ),
                        items: [
                          for (final recipe in controller.recipes)
                            DropdownMenuItem<int?>(
                              value: recipe.id,
                              child: Text(recipe.name),
                            ),
                        ],
                        onChanged: (value) => setState(() => _recipeId = value),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _changeSummary,
                        decoration: labInputDecoration(
                          'Change summary (optional)',
                          hint: 'Ground finer, +1°C',
                        ),
                      ),
                      const SizedBox(height: 12),
                      LabSaveButton(
                        label: 'Snapshot current recipe',
                        icon: PhosphorIconsRegular.camera,
                        onPressed: () => _snapshot(controller),
                      ),
                      const Divider(height: 28),
                      if (versions.isEmpty)
                        const LabEmptyState(
                          icon: PhosphorIconsRegular.camera,
                          title: 'No versions saved',
                          message:
                              'Snapshot the recipe now; later tweaks will '
                              'diff against this baseline.',
                        )
                      else
                        for (var i = 0; i < versions.length; i++)
                          _versionTile(context, controller, versions, i),
                    ],
                  ),
          ),
          const SizedBox(height: 16),
          LabSectionCard(
            title: 'A/B experiment',
            icon: PhosphorIconsRegular.flask,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextField(
                  controller: _expName,
                  decoration: labInputDecoration(
                    'Experiment name',
                    hint: 'Bloom length test',
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _expVariable,
                  decoration: labInputDecoration(
                    'Variable changed',
                    hint: 'Bloom time',
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _expA,
                        decoration: labInputDecoration('Variant A'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextField(
                        controller: _expB,
                        decoration: labInputDecoration('Variant B'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _expHypothesis,
                  decoration: labInputDecoration(
                    'Hypothesis (optional)',
                    hint: 'Longer bloom = sweeter cup',
                  ),
                ),
                const SizedBox(height: 8),
                _ratingRow(
                  'Rate variant A',
                  _rateA,
                  _ratingA,
                  (enabled) => setState(() => _rateA = enabled),
                  (value) => setState(() => _ratingA = value),
                ),
                _ratingRow(
                  'Rate variant B',
                  _rateB,
                  _ratingB,
                  (enabled) => setState(() => _rateB = enabled),
                  (value) => setState(() => _ratingB = value),
                ),
                if (_error != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    _error!,
                    style: TextStyle(
                      color: Theme.of(context).brightness == Brightness.dark
                          ? BrewColors.darkBerry
                          : BrewColors.berry,
                    ),
                  ),
                ],
                const SizedBox(height: 12),
                LabSaveButton(
                  label: 'Save experiment',
                  onPressed: () => _saveExperiment(controller),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          LabSectionCard(
            title: 'Experiment history',
            icon: PhosphorIconsRegular.trophy,
            child: controller.experimentNotes.isEmpty
                ? const LabEmptyState(
                    icon: PhosphorIconsRegular.flask,
                    title: 'No experiments yet',
                    message:
                        'Change one variable, brew A and B, rate both — '
                        'the verdict is recorded here.',
                  )
                : Column(
                    children: [
                      for (
                        var i = 0;
                        i < controller.experimentNotes.length;
                        i++
                      )
                        _experimentTile(context, controller, i),
                    ],
                  ),
          ),
        ],
      ),
    );
  }

  Widget _ratingRow(
    String label,
    bool enabled,
    double value,
    ValueChanged<bool> onToggle,
    ValueChanged<double> onValue,
  ) {
    return Row(
      children: [
        Switch(value: enabled, onChanged: onToggle),
        Expanded(child: Text('$label: ${value.toStringAsFixed(1)}')),
        Expanded(
          flex: 2,
          child: Slider(
            value: value,
            min: 1,
            max: 5,
            divisions: 8,
            onChanged: enabled ? onValue : null,
          ),
        ),
      ],
    );
  }

  Widget _versionTile(
    BuildContext context,
    BrewLogController controller,
    List<RecipeVersion> versions,
    int index,
  ) {
    final version = versions[index];
    final previous = index + 1 < versions.length ? versions[index + 1] : null;
    final diffs = previous == null
        ? const <RecipeFieldDiff>[]
        : RecipeVersioning.diff(previous, version);
    return LabRecordTile(
      index: index,
      icon: PhosphorIconsRegular.bookmarkSimple,
      title:
          'v${version.versionNumber} · ${version.doseGrams.toStringAsFixed(0)}g → ${version.yieldGrams.toStringAsFixed(0)}g'
          '${version.grindSetting != null ? ' · grind ${version.grindSetting}' : ''}',
      subtitle: [
        labDateLabel(version.createdAt),
        if (version.changeSummary != null) version.changeSummary!,
        if (diffs.isNotEmpty) diffs.map((d) => d.summary).join('; '),
        if (previous == null) 'baseline version',
      ].join(' · '),
      onDelete: () => controller.deleteRecipeVersion(version.id),
    );
  }

  Widget _experimentTile(
    BuildContext context,
    BrewLogController controller,
    int index,
  ) {
    final experiment = controller.experimentNotes[index];
    final verdict = RecipeVersioning.experimentVerdict(experiment);
    return LabRecordTile(
      index: index,
      icon: PhosphorIconsRegular.flask,
      title: experiment.name,
      subtitle: [
        'Variable: ${experiment.variable}',
        'A: ${experiment.variantA}'
            '${experiment.ratingA != null ? ' (${experiment.ratingA!.toStringAsFixed(1)})' : ''}',
        'B: ${experiment.variantB}'
            '${experiment.ratingB != null ? ' (${experiment.ratingB!.toStringAsFixed(1)})' : ''}',
        if (verdict != null) 'Winner: $verdict',
        if (experiment.hypothesis != null) experiment.hypothesis!,
      ].join(' · '),
      onDelete: () => controller.deleteExperimentNote(experiment.id),
    );
  }
}
