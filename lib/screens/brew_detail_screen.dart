import 'package:material_ui/material_ui.dart';

import '../data/brewlog_repository.dart';
import '../domain/logic/cost_analytics.dart';
import '../domain/logic/date_utils.dart';
import '../domain/logic/extraction_calculator.dart';
import '../domain/logic/unit_converter.dart';
import '../domain/logic/validators.dart';
import '../state/brewlog_controller.dart';
import '../theme/brew_colors.dart';
import '../theme/brew_theme.dart';
import '../widgets/animated_primitives.dart';
import '../widgets/brew_badges.dart';
import '../widgets/brew_components.dart';
import '../widgets/phosphor_shim.dart';
import 'add_edit_brew_screen.dart';
import 'bean_detail_screen.dart';

/// Full brew session detail with repeat, save-as-recipe, favourite, edit, and
/// delete (transactionally restoring dose grams to the linked bean).
class BrewDetailScreen extends StatelessWidget {
  const BrewDetailScreen({super.key, required this.brewId});

  final int brewId;

  Future<void> _saveAsRecipe(BuildContext context) async {
    final controller = BrewLogScope.of(context);
    final brew = controller.brews.where((b) => b.id == brewId).firstOrNull;
    if (brew == null) return;

    final beanName = controller.beanById(brew.beanId)?.name;
    final methodName = controller.methodById(brew.methodId)?.name;
    final suggestedName = [?methodName, ?beanName].join(' — ');

    final nameCtrl = TextEditingController(
      text: suggestedName.isEmpty ? 'Saved recipe' : suggestedName,
    );
    final formKey = GlobalKey<FormState>();

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Save as recipe'),
        content: Form(
          key: formKey,
          child: TextFormField(
            controller: nameCtrl,
            autofocus: true,
            decoration: const InputDecoration(labelText: 'Recipe name *'),
            validator: (v) =>
                BrewValidators.requiredName(v, field: 'Recipe name'),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              if (formKey.currentState!.validate()) {
                Navigator.of(ctx).pop(true);
              }
            },
            child: const Text('Save recipe'),
          ),
        ],
      ),
    );

    if (confirmed != true || !context.mounted) return;
    await controller.createRecipe(
      RecipeDraft(
        name: nameCtrl.text.trim(),
        methodId: brew.methodId,
        doseGrams: brew.doseGrams,
        yieldGrams: brew.yieldGrams,
        waterTempC: brew.waterTempC,
        grindSetting: brew.grindSetting,
        brewTimeSeconds: brew.brewTimeSeconds,
        notes: brew.tastingNotes,
        sourceBrewId: brew.id,
      ),
    );
    await controller.toggleBrewFavourite(brew.id, true);
    if (!context.mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Saved to Recipes.')));
  }

  @override
  Widget build(BuildContext context) {
    final controller = BrewLogScope.of(context);
    final brew = controller.brews.where((b) => b.id == brewId).firstOrNull;
    if (brew == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Brew')),
        body: const Center(child: Text('This brew session was deleted.')),
      );
    }

    final prefs = controller.preferences;
    final bean = controller.beanById(brew.beanId);
    final method = controller.methodById(brew.methodId);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    Future<void> confirmDelete() async {
      final doseLabel = UnitConverter.formatWeight(
        brew.doseGrams,
        prefs.weightUnit,
      );
      final ok = await showConfirmDialog(
        context,
        title: 'Delete this brew?',
        message: bean != null
            ? 'This removes the brew log and restores $doseLabel back to ${bean.name}.'
            : 'This permanently removes this brew session.',
      );
      if (!ok || !context.mounted) return;
      await controller.deleteBrew(brew.id);
      if (context.mounted) Navigator.of(context).pop();
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Brew detail'),
        actions: [
          IconButton(
            tooltip: brew.isFavourite ? 'Remove favourite' : 'Mark favourite',
            onPressed: () =>
                controller.toggleBrewFavourite(brew.id, !brew.isFavourite),
            icon: PhosphorIcon(
              brew.isFavourite
                  ? PhosphorIconsFill.heart
                  : PhosphorIconsRegular.heart,
              color: brew.isFavourite
                  ? (isDark ? BrewColors.darkBerry : BrewColors.berry)
                  : null,
            ),
          ),
          IconButton(
            tooltip: 'Edit brew',
            onPressed: () => Navigator.of(context).push(
              BrewPageRoute<void>(
                builder: (_) => AddEditBrewScreen(existingBrew: brew),
                slideFromBottom: true,
              ),
            ),
            icon: const PhosphorIcon(PhosphorIconsRegular.pencilSimple),
          ),
          IconButton(
            tooltip: 'Delete brew',
            onPressed: confirmDelete,
            icon: const PhosphorIcon(PhosphorIconsRegular.trash),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          BrewTheme.screenPadding,
          8,
          BrewTheme.screenPadding,
          40,
        ),
        children: [
          FadeSlideEntrance(
            child: Container(
              padding: const EdgeInsets.all(18),
              decoration: BrewTheme.cardDecoration(context),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      RatioBadge(ratio: brew.ratio),
                      const Spacer(),
                      Text(
                        BrewDateUtils.formatDateTime(brew.brewedAt),
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  InkWell(
                    onTap: bean == null
                        ? null
                        : () => Navigator.of(context).push(
                            BrewPageRoute<void>(
                              builder: (_) => BeanDetailScreen(beanId: bean.id),
                            ),
                          ),
                    child: Text(
                      bean?.name ?? 'Unlinked bean',
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    method?.name ?? 'No method',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: isDark
                          ? BrewColors.darkCaramel
                          : BrewColors.caramelDeep,
                    ),
                  ),
                  if (brew.rating != null) ...[
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        StarRatingDisplay(rating: brew.rating!, size: 22),
                        const SizedBox(width: 8),
                        Text(
                          '${UnitConverter.formatRating(brew.rating!)} / 5.0',
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          FadeSlideEntrance(
            delay: const Duration(milliseconds: 60),
            child: Row(
              children: [
                Expanded(
                  child: StatTile(
                    label: 'Dose',
                    valueWidget: Text(
                      UnitConverter.formatWeight(
                        brew.doseGrams,
                        prefs.weightUnit,
                      ),
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: StatTile(
                    label: 'Yield',
                    valueWidget: Text(
                      UnitConverter.formatWeight(
                        brew.yieldGrams,
                        prefs.weightUnit,
                      ),
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          FadeSlideEntrance(
            delay: const Duration(milliseconds: 100),
            child: Row(
              children: [
                Expanded(
                  child: StatTile(
                    label: 'Water temp',
                    valueWidget: Text(
                      brew.waterTempC == null
                          ? '—'
                          : UnitConverter.formatTemp(
                              brew.waterTempC!,
                              prefs.tempUnit,
                            ),
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: StatTile(
                    label: 'Brew time',
                    valueWidget: Text(
                      brew.brewTimeSeconds == null
                          ? '—'
                          : BrewDateUtils.formatDurationSeconds(
                              brew.brewTimeSeconds!,
                            ),
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (brew.grindSetting != null && brew.grindSetting!.isNotEmpty) ...[
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BrewTheme.cardDecoration(context),
              child: Row(
                children: [
                  const EyebrowLabel('Grind setting'),
                  const Spacer(),
                  Text(
                    brew.grindSetting!,
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                ],
              ),
            ),
          ],
          if (brew.flavourTags.isNotEmpty) ...[
            const SizedBox(height: 16),
            const EyebrowLabel('Flavour notes'),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: brew.flavourTags.map((tag) {
                return Chip(label: Text(tag));
              }).toList(),
            ),
          ],
          if (brew.tastingNotes != null && brew.tastingNotes!.isNotEmpty) ...[
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BrewTheme.cardDecoration(context),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const EyebrowLabel('Tasting notes'),
                  const SizedBox(height: 6),
                  Text(
                    brew.tastingNotes!,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 20),
          _BrewLabSection(controller: controller, brewId: brew.id),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  onPressed: () => Navigator.of(context).push(
                    BrewPageRoute<void>(
                      builder: (_) => AddEditBrewScreen(repeatFrom: brew),
                      slideFromBottom: true,
                    ),
                  ),
                  icon: PhosphorIcon(
                    PhosphorIconsRegular.repeat,
                    size: 18,
                    color: Theme.of(context).colorScheme.onPrimary,
                  ),
                  label: const Text('Repeat brew'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _saveAsRecipe(context),
                  icon: const PhosphorIcon(
                    PhosphorIconsRegular.bookmarkSimple,
                    size: 18,
                  ),
                  label: const Text('Save recipe'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Lab data linked to this brew: extraction readings, flavour entries,
/// cup cost, and timer laps.
class _BrewLabSection extends StatelessWidget {
  const _BrewLabSection({required this.controller, required this.brewId});

  final BrewLogController controller;
  final int brewId;

  @override
  Widget build(BuildContext context) {
    final brew = controller.brews.where((b) => b.id == brewId).firstOrNull;
    if (brew == null) return const SizedBox.shrink();
    final readings = controller.extractionReadings.where(
      (r) => r.brewId == brewId,
    );
    final flavours = controller.flavourEntries.where((e) => e.brewId == brewId);
    final laps = controller.timerLaps.where((l) => l.brewId == brewId);
    final cost = CostAnalytics.brewCost(brew, controller.beansById);
    if (readings.isEmpty && flavours.isEmpty && laps.isEmpty && cost == null) {
      return const SizedBox.shrink();
    }
    final rows = <(String, String)>[
      if (cost != null) ('Cup cost', CostAnalytics.formatMoney(cost)),
      for (final reading in readings)
        (
          'Extraction',
          '${ExtractionCalculator.eyForReading(reading)?.toStringAsFixed(1) ?? '—'}% EY '
              'at ${reading.tdsPercent.toStringAsFixed(2)}% TDS',
        ),
      for (final entry in flavours)
        (
          'Flavour',
          '${entry.descriptor} (${entry.category}, '
              'intensity ${entry.intensity.toStringAsFixed(1)}/5)',
        ),
      if (laps.isNotEmpty)
        ('Timer laps', '${laps.length} splits saved for this brew'),
    ];
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BrewTheme.cardDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const EyebrowLabel('Lab data'),
          const SizedBox(height: 10),
          for (final (label, value) in rows)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(width: 110, child: EyebrowLabel(label)),
                  Expanded(child: Text(value)),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
