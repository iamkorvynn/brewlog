import 'package:material_ui/material_ui.dart';

import '../../domain/logic/water_chemistry.dart';
import '../../domain/models/lab_records.dart';
import '../../state/brewlog_controller.dart';
import '../../theme/brew_colors.dart';
import '../../widgets/animated_primitives.dart';
import '../../widgets/lab/lab_components.dart';
import '../../widgets/phosphor_shim.dart';

/// Water recipe & mineral calculator: compute GH, KH, estimated TDS, and
/// Ca:Mg ratio live from six brewing salts, apply SCA-inspired reference
/// presets, save custom recipes, scale batches, and blend two waters.
class WaterScreen extends StatefulWidget {
  const WaterScreen({super.key});

  @override
  State<WaterScreen> createState() => _WaterScreenState();
}

class _WaterScreenState extends State<WaterScreen> {
  final _name = TextEditingController();
  final _volume = TextEditingController(text: '1000');
  final _epsom = TextEditingController();
  final _gypsum = TextEditingController();
  final _bakingSoda = TextEditingController();
  final _calciumChloride = TextEditingController();
  final _magnesiumChloride = TextEditingController();
  final _potassiumBicarbonate = TextEditingController();
  final _notes = TextEditingController();
  final _scaleTarget = TextEditingController(text: '2000');

  int? _editingId;
  DateTime? _editingCreatedAt;
  String? _error;

  @override
  void dispose() {
    for (final c in [
      _name,
      _volume,
      _epsom,
      _gypsum,
      _bakingSoda,
      _calciumChloride,
      _magnesiumChloride,
      _potassiumBicarbonate,
      _notes,
      _scaleTarget,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  double get _volumeValue => parsePositiveDouble(_volume.text) ?? 1000;

  double _saltValue(TextEditingController controller) {
    final parsed = parseDoubleOrNull(controller.text);
    if (parsed == null || parsed < 0) return 0;
    return parsed;
  }

  double? _rawSaltValue(TextEditingController controller) {
    if (controller.text.trim().isEmpty) return 0;
    return parseDoubleOrNull(controller.text);
  }

  WaterChemistryProfile get _profile => WaterChemistry.analyze(
    volumeMl: parsePositiveDouble(_volume.text) ?? 0,
    epsomGrams: _saltValue(_epsom),
    gypsumGrams: _saltValue(_gypsum),
    bakingSodaGrams: _saltValue(_bakingSoda),
    calciumChlorideGrams: _saltValue(_calciumChloride),
    magnesiumChlorideGrams: _saltValue(_magnesiumChloride),
    potassiumBicarbonateGrams: _saltValue(_potassiumBicarbonate),
  );

  String _formatGrams(double grams) {
    if (grams <= 0) return '';
    if (grams < 0.01) return grams.toStringAsFixed(4);
    if (grams < 1) return grams.toStringAsFixed(3);
    return grams.toStringAsFixed(2);
  }

  void _applyPreset(WaterProfilePreset preset) {
    final targetVolume = _volumeValue;
    final salts = preset.saltsForVolume(targetVolume);
    setState(() {
      if (_name.text.trim().isEmpty) {
        _name.text = preset.label;
      }
      _volume.text = targetVolume == targetVolume.roundToDouble()
          ? targetVolume.toStringAsFixed(0)
          : targetVolume.toStringAsFixed(1);
      _epsom.text = _formatGrams(salts.epsomGrams);
      _gypsum.text = _formatGrams(salts.gypsumGrams);
      _bakingSoda.text = _formatGrams(salts.bakingSodaGrams);
      _calciumChloride.text = _formatGrams(salts.calciumChlorideGrams);
      _magnesiumChloride.text = _formatGrams(salts.magnesiumChlorideGrams);
      _potassiumBicarbonate.text = _formatGrams(salts.potassiumBicarbonateGrams);
      _error = null;
    });
  }

  void _clearForm() {
    setState(() {
      _editingId = null;
      _editingCreatedAt = null;
      _name.clear();
      _volume.text = '1000';
      _epsom.clear();
      _gypsum.clear();
      _bakingSoda.clear();
      _calciumChloride.clear();
      _magnesiumChloride.clear();
      _potassiumBicarbonate.clear();
      _notes.clear();
      _error = null;
    });
  }

  void _loadRecipe(WaterRecipe recipe) {
    setState(() {
      _editingId = recipe.id;
      _editingCreatedAt = recipe.createdAt;
      _name.text = recipe.name;
      _volume.text = recipe.volumeMl == recipe.volumeMl.roundToDouble()
          ? recipe.volumeMl.toStringAsFixed(0)
          : recipe.volumeMl.toStringAsFixed(1);
      _epsom.text = _formatGrams(recipe.epsomGrams);
      _gypsum.text = _formatGrams(recipe.gypsumGrams);
      _bakingSoda.text = _formatGrams(recipe.bakingSodaGrams);
      _calciumChloride.text = _formatGrams(recipe.calciumChlorideGrams);
      _magnesiumChloride.text = _formatGrams(recipe.magnesiumChlorideGrams);
      _potassiumBicarbonate.text = _formatGrams(
        recipe.potassiumBicarbonateGrams,
      );
      _notes.text = recipe.notes ?? '';
      _error = null;
    });
  }

  void _applyScale() {
    final target = parsePositiveDouble(_scaleTarget.text);
    final currentVol = parsePositiveDouble(_volume.text);
    if (target == null || currentVol == null) return;
    final now = DateTime.now();
    final current = WaterRecipe(
      id: 0,
      name: _name.text,
      volumeMl: currentVol,
      epsomGrams: _saltValue(_epsom),
      gypsumGrams: _saltValue(_gypsum),
      bakingSodaGrams: _saltValue(_bakingSoda),
      calciumChlorideGrams: _saltValue(_calciumChloride),
      magnesiumChlorideGrams: _saltValue(_magnesiumChloride),
      potassiumBicarbonateGrams: _saltValue(_potassiumBicarbonate),
      createdAt: now,
      updatedAt: now,
    );
    final scaled = WaterChemistry.scaleToVolume(current, target);
    setState(() {
      _volume.text = target == target.roundToDouble()
          ? target.toStringAsFixed(0)
          : target.toStringAsFixed(1);
      _epsom.text = _formatGrams(scaled.epsomGrams);
      _gypsum.text = _formatGrams(scaled.gypsumGrams);
      _bakingSoda.text = _formatGrams(scaled.bakingSodaGrams);
      _calciumChloride.text = _formatGrams(scaled.calciumChlorideGrams);
      _magnesiumChloride.text = _formatGrams(scaled.magnesiumChlorideGrams);
      _potassiumBicarbonate.text = _formatGrams(
        scaled.potassiumBicarbonateGrams,
      );
    });
  }

  Future<void> _save(BrewLogController controller) async {
    final volume = parsePositiveDouble(_volume.text);
    final epsom = _rawSaltValue(_epsom);
    final gypsum = _rawSaltValue(_gypsum);
    final soda = _rawSaltValue(_bakingSoda);
    final cacl2 = _rawSaltValue(_calciumChloride);
    final mgcl2 = _rawSaltValue(_magnesiumChloride);
    final khco3 = _rawSaltValue(_potassiumBicarbonate);

    final error = WaterChemistry.validate(
      name: _name.text,
      volumeMl: volume,
      epsomGrams: epsom,
      gypsumGrams: gypsum,
      bakingSodaGrams: soda,
      calciumChlorideGrams: cacl2,
      magnesiumChlorideGrams: mgcl2,
      potassiumBicarbonateGrams: khco3,
    );
    if (error != null) {
      setState(() => _error = error);
      return;
    }

    final now = DateTime.now();
    final record = WaterRecipe(
      id: _editingId ?? 0,
      name: _name.text.trim(),
      volumeMl: volume!,
      epsomGrams: epsom ?? 0,
      gypsumGrams: gypsum ?? 0,
      bakingSodaGrams: soda ?? 0,
      calciumChlorideGrams: cacl2 ?? 0,
      magnesiumChlorideGrams: mgcl2 ?? 0,
      potassiumBicarbonateGrams: khco3 ?? 0,
      notes: _notes.text.trim().isEmpty ? null : _notes.text.trim(),
      createdAt: _editingCreatedAt ?? now,
      updatedAt: now,
    );

    final wasEditing = _editingId != null;
    if (wasEditing) {
      await controller.updateWaterRecipe(record);
    } else {
      await controller.addWaterRecipe(record);
    }
    if (!mounted) return;
    setState(() {
      _editingId = null;
      _editingCreatedAt = null;
      _error = null;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          wasEditing ? 'Water recipe updated' : 'Water recipe saved',
        ),
      ),
    );
  }

  Widget _saltField(
    TextEditingController controller,
    String label,
    String hint,
  ) {
    return TextField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      decoration: labInputDecoration(label, hint: hint, suffix: 'g'),
      onChanged: (_) => setState(() {}),
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = BrewLogScope.of(context);
    final profile = _profile;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final caMgLabel = profile.caToMgRatio == null
        ? '—'
        : '${profile.caToMgRatio!.toStringAsFixed(2)} : 1';
    final maxBarPpm = [
      100.0,
      profile.totalHardnessGhPpm,
      profile.alkalinityKhPpm,
      profile.estimatedTdsPpm,
    ].reduce((a, b) => a > b ? a : b);

    return Scaffold(
      appBar: AppBar(title: const Text('Water recipes')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
        children: [
          FadeSlideEntrance(
            child: LabSectionCard(
              title: 'Live mineral profile',
              icon: PhosphorIconsRegular.drop,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: LabMetric(
                          label: 'Total GH',
                          value: profile.totalHardnessGhPpm,
                          decimals: 1,
                          suffix: ' ppm',
                          icon: PhosphorIconsRegular.drop,
                        ),
                      ),
                      Expanded(
                        child: LabMetric(
                          label: 'Buffer KH',
                          value: profile.alkalinityKhPpm,
                          decimals: 1,
                          suffix: ' ppm',
                          icon: PhosphorIconsRegular.flask,
                        ),
                      ),
                      Expanded(
                        child: LabMetric(
                          label: 'Est. TDS',
                          value: profile.estimatedTdsPpm,
                          decimals: 0,
                          suffix: ' ppm',
                          icon: PhosphorIconsRegular.scales,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  LabBar(
                    label: 'Calcium hardness (Ca as CaCO3)',
                    fraction: profile.calciumHardnessPpm / maxBarPpm,
                    valueLabel:
                        '${profile.calciumHardnessPpm.toStringAsFixed(1)} ppm',
                    color: isDark ? BrewColors.darkCaramel : BrewColors.caramel,
                  ),
                  LabBar(
                    label: 'Magnesium hardness (Mg as CaCO3)',
                    fraction: profile.magnesiumHardnessPpm / maxBarPpm,
                    valueLabel:
                        '${profile.magnesiumHardnessPpm.toStringAsFixed(1)} ppm',
                    color: isDark ? BrewColors.darkSage : BrewColors.sage,
                  ),
                  LabBar(
                    label: 'Alkalinity (KH as CaCO3)',
                    fraction: profile.alkalinityKhPpm / maxBarPpm,
                    valueLabel:
                        '${profile.alkalinityKhPpm.toStringAsFixed(1)} ppm',
                    color: isDark ? BrewColors.darkBerry : BrewColors.berry,
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: [
                      Chip(
                        label: Text(profile.hardnessBand.label),
                        visualDensity: VisualDensity.compact,
                        backgroundColor:
                            profile.hardnessBand == HardnessBand.balanced
                            ? (isDark
                                  ? BrewColors.darkSageSoft
                                  : BrewColors.sageSoft)
                            : (isDark
                                  ? BrewColors.darkCaramelSoft
                                  : BrewColors.caramelSoft),
                        labelStyle: TextStyle(
                          color: profile.hardnessBand == HardnessBand.balanced
                              ? (isDark
                                    ? BrewColors.darkSage
                                    : BrewColors.sageDeep)
                              : (isDark
                                    ? BrewColors.darkCaramel
                                    : BrewColors.caramelDeep),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Chip(
                        label: Text(profile.bufferBand.label),
                        visualDensity: VisualDensity.compact,
                        backgroundColor: profile.bufferBand == BufferBand.ideal
                            ? (isDark
                                  ? BrewColors.darkSageSoft
                                  : BrewColors.sageSoft)
                            : (isDark
                                  ? BrewColors.darkCaramelSoft
                                  : BrewColors.caramelSoft),
                        labelStyle: TextStyle(
                          color: profile.bufferBand == BufferBand.ideal
                              ? (isDark
                                    ? BrewColors.darkSage
                                    : BrewColors.sageDeep)
                              : (isDark
                                    ? BrewColors.darkCaramel
                                    : BrewColors.caramelDeep),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Chip(
                        label: Text('Ca:Mg $caMgLabel'),
                        visualDensity: VisualDensity.compact,
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 240),
                    child: Container(
                      key: ValueKey(
                        '${profile.hardnessBand}-${profile.bufferBand}-${profile.isTdsInScaRange}',
                      ),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: isDark
                            ? BrewColors.darkSurfaceHigh
                            : BrewColors.creamSubtle,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          PhosphorIcon(
                            PhosphorIconsRegular.info,
                            size: 18,
                            color: isDark
                                ? BrewColors.darkCaramel
                                : BrewColors.caramelDeep,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              WaterChemistry.advice(profile),
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          LabSectionCard(
            title: 'Reference target profiles',
            icon: PhosphorIconsRegular.sparkle,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Tap a reference profile to compute salt grams for your '
                  'current batch volume (${_volumeValue.toStringAsFixed(0)} mL). '
                  'Nothing is saved until you press Save.',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final preset in WaterChemistry.referenceProfiles)
                      ActionChip(
                        avatar: const PhosphorIcon(
                          PhosphorIconsRegular.drop,
                          size: 16,
                        ),
                        label: Text(preset.label),
                        tooltip: preset.description,
                        onPressed: () => _applyPreset(preset),
                      ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          LabSectionCard(
            title: _editingId == null ? 'Recipe calculator' : 'Edit recipe',
            icon: PhosphorIconsRegular.notePencil,
            trailing: _editingId != null
                ? TextButton(onPressed: _clearForm, child: const Text('Cancel'))
                : null,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: TextField(
                        controller: _name,
                        decoration: labInputDecoration(
                          'Recipe name',
                          hint: 'Morning V60 water',
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      flex: 2,
                      child: TextField(
                        controller: _volume,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: labInputDecoration(
                          'Volume',
                          hint: '1000',
                          suffix: 'mL',
                        ),
                        onChanged: (_) => setState(() {}),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: _saltField(
                        _epsom,
                        'Epsom (MgSO4·7H2O)',
                        '0.098',
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _saltField(
                        _gypsum,
                        'Gypsum (CaSO4·2H2O)',
                        '0.048',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: _saltField(
                        _bakingSoda,
                        'Baking soda (NaHCO3)',
                        '0.067',
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _saltField(
                        _potassiumBicarbonate,
                        'KHCO3',
                        '0.000',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: _saltField(
                        _calciumChloride,
                        'CaCl2·2H2O',
                        '0.000',
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _saltField(
                        _magnesiumChloride,
                        'MgCl2·6H2O',
                        '0.000',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _notes,
                  decoration: labInputDecoration('Notes (optional)'),
                  maxLines: 2,
                ),
                if (_error != null) ...[
                  const SizedBox(height: 12),
                  Text(
                    _error!,
                    style: TextStyle(
                      color: isDark ? BrewColors.darkBerry : BrewColors.berry,
                    ),
                  ),
                ],
                const SizedBox(height: 16),
                LabSaveButton(
                  label: _editingId == null ? 'Save recipe' : 'Update recipe',
                  onPressed: () => _save(controller),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _scaleHelperCard(context),
          const SizedBox(height: 16),
          _savedRecipesCard(context, controller),
        ],
      ),
    );
  }

  Widget _scaleHelperCard(BuildContext context) {
    final target = parsePositiveDouble(_scaleTarget.text);
    final currentVol = parsePositiveDouble(_volume.text);
    final canScale = target != null && currentVol != null && target != currentVol;
    final factor = (target != null && currentVol != null)
        ? target / currentVol
        : 1.0;

    return LabSectionCard(
      title: 'Scale to volume',
      icon: PhosphorIconsRegular.repeat,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _scaleTarget,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: labInputDecoration(
                    'Target volume',
                    hint: '2000',
                    suffix: 'mL',
                  ),
                  onChanged: (_) => setState(() {}),
                ),
              ),
              const SizedBox(width: 12),
              FilledButton.tonalIcon(
                onPressed: canScale ? _applyScale : null,
                icon: const PhosphorIcon(
                  PhosphorIconsRegular.repeat,
                  size: 18,
                ),
                label: Text('Scale ×${factor.toStringAsFixed(2)}'),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Rescales every salt weight in the form proportionally while '
            'keeping GH, KH, and TDS constant.',
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }

  Widget _savedRecipesCard(BuildContext context, BrewLogController controller) {
    final recipes = controller.waterRecipes;
    return LabSectionCard(
      title: 'Saved recipes',
      icon: PhosphorIconsRegular.clockCounterClockwise,
      child: recipes.isEmpty
          ? const LabEmptyState(
              icon: PhosphorIconsRegular.drop,
              title: 'No water recipes yet',
              message:
                  'Dial in a mineral profile above or tap a reference target, '
                  'then save it here for quick reuse.',
            )
          : Column(
              children: [
                for (var i = 0; i < recipes.length; i++)
                  _recipeTile(context, controller, recipes[i], i),
              ],
            ),
    );
  }

  Widget _recipeTile(
    BuildContext context,
    BrewLogController controller,
    WaterRecipe recipe,
    int index,
  ) {
    final p = WaterChemistry.analyzeRecipe(recipe);
    final subtitleParts = [
      '${recipe.volumeMl.toStringAsFixed(0)} mL',
      'GH ${p.totalHardnessGhPpm.toStringAsFixed(0)}',
      'KH ${p.alkalinityKhPpm.toStringAsFixed(0)}',
      'TDS ${p.estimatedTdsPpm.toStringAsFixed(0)} ppm',
      if (recipe.notes != null) recipe.notes!,
    ];
    return LabRecordTile(
      index: index,
      icon: PhosphorIconsRegular.drop,
      title: recipe.name,
      subtitle: subtitleParts.join(' · '),
      onTap: () => _loadRecipe(recipe),
      trailing: IconButton(
        tooltip: 'Load ${recipe.name}',
        icon: const PhosphorIcon(
          PhosphorIconsRegular.downloadSimple,
          size: 19,
        ),
        onPressed: () => _loadRecipe(recipe),
      ),
      onDelete: () {
        if (_editingId == recipe.id) {
          _clearForm();
        }
        controller.deleteWaterRecipe(recipe.id);
      },
    );
  }
}
