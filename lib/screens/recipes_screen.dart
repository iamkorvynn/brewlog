import 'package:material_ui/material_ui.dart';

import '../data/brewlog_repository.dart';
import '../domain/logic/date_utils.dart';
import '../domain/logic/unit_converter.dart';
import '../domain/logic/validators.dart';
import '../domain/models/brew_records.dart';
import '../state/brewlog_controller.dart';
import '../theme/brew_colors.dart';
import '../theme/brew_theme.dart';
import '../widgets/animated_primitives.dart';
import '../widgets/brew_badges.dart';
import '../widgets/brew_components.dart';
import '../widgets/brew_illustrations.dart';
import '../widgets/phosphor_shim.dart';
import 'add_edit_brew_screen.dart';
import 'brew_detail_screen.dart';
import 'lab/recipe_versions_screen.dart';

/// Saved favourite recipes with brew-from-recipe prefill, create/edit/delete,
/// and a list of favourited brew sessions.
class RecipesScreen extends StatelessWidget {
  const RecipesScreen({super.key});

  Future<void> _openRecipeSheet(
    BuildContext context, {
    BrewRecipe? existing,
  }) async {
    final controller = BrewLogScope.of(context);
    final prefs = controller.preferences;
    final nameCtrl = TextEditingController(text: existing?.name ?? '');
    final doseCtrl = TextEditingController(
      text: existing == null
          ? ''
          : UnitConverter.formatWeightValue(
              existing.doseGrams,
              prefs.weightUnit,
            ),
    );
    final yieldCtrl = TextEditingController(
      text: existing == null
          ? ''
          : UnitConverter.formatWeightValue(
              existing.yieldGrams,
              prefs.weightUnit,
            ),
    );
    final tempCtrl = TextEditingController(
      text: existing?.waterTempC == null
          ? ''
          : UnitConverter.formatTempValue(
              existing!.waterTempC!,
              prefs.tempUnit,
            ),
    );
    final grindCtrl = TextEditingController(text: existing?.grindSetting ?? '');
    final timeCtrl = TextEditingController(
      text: existing?.brewTimeSeconds == null
          ? ''
          : BrewDateUtils.formatDurationSeconds(existing!.brewTimeSeconds!),
    );
    final notesCtrl = TextEditingController(text: existing?.notes ?? '');
    int? methodId = existing?.methodId;
    final formKey = GlobalKey<FormState>();

    final saved = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheetState) => Padding(
          padding: EdgeInsets.fromLTRB(
            20,
            4,
            20,
            MediaQuery.of(ctx).viewInsets.bottom + 20,
          ),
          child: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    existing == null ? 'New recipe' : 'Edit recipe',
                    style: Theme.of(ctx).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 14),
                  TextFormField(
                    controller: nameCtrl,
                    autofocus: true,
                    textCapitalization: TextCapitalization.words,
                    decoration: const InputDecoration(
                      labelText: 'Recipe name *',
                      hintText: 'e.g. Daily bright filter',
                    ),
                    validator: (v) =>
                        BrewValidators.requiredName(v, field: 'Recipe name'),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<int?>(
                    initialValue:
                        controller.methods.any((m) => m.id == methodId)
                        ? methodId
                        : null,
                    decoration: const InputDecoration(
                      labelText: 'Method (optional)',
                    ),
                    items: [
                      const DropdownMenuItem<int?>(
                        value: null,
                        child: Text('No method'),
                      ),
                      ...controller.methods.map(
                        (m) => DropdownMenuItem<int?>(
                          value: m.id,
                          child: Text(m.name),
                        ),
                      ),
                    ],
                    onChanged: (v) => setSheetState(() => methodId = v),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: doseCtrl,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          decoration: InputDecoration(
                            labelText: 'Dose (${prefs.weightUnit.label}) *',
                          ),
                          validator: (v) =>
                              BrewValidators.positiveDouble(v, field: 'Dose'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextFormField(
                          controller: yieldCtrl,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          decoration: InputDecoration(
                            labelText: 'Yield (${prefs.weightUnit.label}) *',
                          ),
                          validator: (v) =>
                              BrewValidators.positiveDouble(v, field: 'Yield'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: tempCtrl,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          decoration: InputDecoration(
                            labelText: 'Temp (${prefs.tempUnit.label})',
                          ),
                          validator: (v) =>
                              BrewValidators.optionalPositiveDouble(
                                v,
                                field: 'Temp',
                                max: 250,
                              ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextFormField(
                          controller: timeCtrl,
                          decoration: const InputDecoration(
                            labelText: 'Time (m:ss)',
                          ),
                          validator: BrewValidators.optionalDuration,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: grindCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Grind setting',
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: notesCtrl,
                    maxLines: 2,
                    decoration: const InputDecoration(labelText: 'Notes'),
                  ),
                  const SizedBox(height: 18),
                  FilledButton(
                    onPressed: () {
                      if (formKey.currentState!.validate()) {
                        Navigator.of(ctx).pop(true);
                      }
                    },
                    child: Text(existing == null ? 'Save recipe' : 'Update'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );

    if (saved != true || !context.mounted) return;
    final doseG = UnitConverter.storageWeight(
      double.parse(doseCtrl.text.trim()),
      prefs.weightUnit,
    );
    final yieldG = UnitConverter.storageWeight(
      double.parse(yieldCtrl.text.trim()),
      prefs.weightUnit,
    );
    double? tempC;
    if (tempCtrl.text.trim().isNotEmpty) {
      final parsed = double.tryParse(tempCtrl.text.trim());
      if (parsed != null) {
        tempC = UnitConverter.storageTemp(parsed, prefs.tempUnit);
      }
    }
    final draft = RecipeDraft(
      name: nameCtrl.text.trim(),
      methodId: methodId,
      doseGrams: doseG,
      yieldGrams: yieldG,
      waterTempC: tempC,
      grindSetting: grindCtrl.text.trim(),
      brewTimeSeconds: timeCtrl.text.trim().isEmpty
          ? null
          : BrewDateUtils.parseDurationSeconds(timeCtrl.text.trim()),
      notes: notesCtrl.text.trim(),
      sourceBrewId: existing?.sourceBrewId,
    );
    if (existing == null) {
      await controller.createRecipe(draft);
    } else {
      await controller.updateRecipe(existing.id, draft);
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = BrewLogScope.of(context);
    final prefs = controller.preferences;
    final recipes = controller.recipes;
    final favBrews = controller.brews.where((b) => b.isFavourite).toList();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Recipes'),
        actions: [
          IconButton(
            tooltip: 'Versions and experiments',
            onPressed: () => Navigator.of(context).push(
              BrewPageRoute<void>(builder: (_) => const RecipeVersionsScreen()),
            ),
            icon: const PhosphorIcon(PhosphorIconsRegular.flask),
          ),
          IconButton(
            tooltip: 'Add recipe',
            onPressed: () => _openRecipeSheet(context),
            icon: const PhosphorIcon(PhosphorIconsBold.plus),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: recipes.isEmpty && favBrews.isEmpty
          ? EmptyStateView(
              illustration: BrewIllustrationKind.tasting,
              title: 'No saved recipes yet',
              message: 'Save your favourite brews as reusable recipes, or create a recipe directly to prefill future sessions.',
              actionLabel: 'Create a recipe',
              onAction: () => _openRecipeSheet(context),
            )
          : ListView(
              padding: const EdgeInsets.fromLTRB(
                BrewTheme.screenPadding,
                8,
                BrewTheme.screenPadding,
                40,
              ),
              children: [
                if (recipes.isNotEmpty) ...[
                  SectionHeader(
                    title: 'Saved recipes (${recipes.length})',
                    actionLabel: 'New',
                    onAction: () => _openRecipeSheet(context),
                  ),
                  const SizedBox(height: 8),
                  ...List.generate(recipes.length, (index) {
                    final recipe = recipes[index];
                    final method = controller.methodById(recipe.methodId);
                    final doseStr = UnitConverter.formatWeight(
                      recipe.doseGrams,
                      prefs.weightUnit,
                    );
                    final yieldStr = UnitConverter.formatWeight(
                      recipe.yieldGrams,
                      prefs.weightUnit,
                    );
                    return FadeSlideEntrance(
                      delay: Duration(milliseconds: (index * 45).clamp(0, 270)),
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BrewTheme.cardDecoration(context),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      recipe.name,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium,
                                    ),
                                  ),
                                  RatioBadge(ratio: recipe.ratio),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Text(
                                [
                                  method?.name ?? 'Any method',
                                  '$doseStr → $yieldStr',
                                  if (recipe.waterTempC != null)
                                    UnitConverter.formatTemp(
                                      recipe.waterTempC!,
                                      prefs.tempUnit,
                                    ),
                                  if (recipe.brewTimeSeconds != null)
                                    BrewDateUtils.formatDurationSeconds(
                                      recipe.brewTimeSeconds!,
                                    ),
                                ].join(' · '),
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                              if (recipe.notes != null &&
                                  recipe.notes!.isNotEmpty) ...[
                                const SizedBox(height: 6),
                                Text(
                                  recipe.notes!,
                                  style: Theme.of(context).textTheme.bodySmall,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                              const SizedBox(height: 12),
                              Row(
                                children: [
                                  FilledButton.icon(
                                    onPressed: () => Navigator.of(context).push(
                                      BrewPageRoute<void>(
                                        builder: (_) => AddEditBrewScreen(
                                          fromRecipe: recipe,
                                        ),
                                        slideFromBottom: true,
                                      ),
                                    ),
                                    icon: PhosphorIcon(
                                      PhosphorIconsDuotone.coffee,
                                      size: 18,
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onPrimary,
                                    ),
                                    label: const Text('Brew this'),
                                  ),
                                  const Spacer(),
                                  IconButton(
                                    tooltip: 'Edit recipe',
                                    onPressed: () => _openRecipeSheet(
                                      context,
                                      existing: recipe,
                                    ),
                                    icon: const PhosphorIcon(
                                      PhosphorIconsRegular.pencilSimple,
                                      size: 19,
                                    ),
                                  ),
                                  IconButton(
                                    tooltip: 'Delete recipe',
                                    onPressed: () async {
                                      final ok = await showConfirmDialog(
                                        context,
                                        title: 'Delete ${recipe.name}?',
                                        message: 'This permanently removes this saved recipe.',
                                      );
                                      if (ok) {
                                        await controller.deleteRecipe(
                                          recipe.id,
                                        );
                                      }
                                    },
                                    icon: const PhosphorIcon(
                                      PhosphorIconsRegular.trash,
                                      size: 19,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
                ],
                if (favBrews.isNotEmpty) ...[
                  if (recipes.isNotEmpty) const SizedBox(height: 12),
                  SectionHeader(title: 'Favourite brews (${favBrews.length})'),
                  const SizedBox(height: 8),
                  ...favBrews.map((brew) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: BrewCard(
                        brew: brew,
                        beanName: controller.beanById(brew.beanId)?.name,
                        methodName: controller.methodById(brew.methodId)?.name,
                        weightUnit: prefs.weightUnit,
                        tempUnit: prefs.tempUnit,
                        onTap: () => Navigator.of(context).push(
                          BrewPageRoute<void>(
                            builder: (_) => BrewDetailScreen(brewId: brew.id),
                          ),
                        ),
                        onRepeat: () => Navigator.of(context).push(
                          BrewPageRoute<void>(
                            builder: (_) => AddEditBrewScreen(repeatFrom: brew),
                            slideFromBottom: true,
                          ),
                        ),
                        onToggleFavourite: () => controller.toggleBrewFavourite(
                          brew.id,
                          !brew.isFavourite,
                        ),
                      ),
                    );
                  }),
                ],
                if (recipes.isEmpty && favBrews.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: OutlinedButton.icon(
                      onPressed: () => _openRecipeSheet(context),
                      icon: PhosphorIcon(
                        PhosphorIconsBold.plus,
                        size: 18,
                        color: isDark
                            ? BrewColors.darkCaramel
                            : BrewColors.espresso,
                      ),
                      label: const Text('Create a reusable recipe'),
                    ),
                  ),
              ],
            ),
    );
  }
}
