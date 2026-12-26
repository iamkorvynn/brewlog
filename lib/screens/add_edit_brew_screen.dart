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
import '../widgets/phosphor_shim.dart';
import 'add_edit_bean_screen.dart';
import 'methods_equipment_screen.dart';

/// Validated create/edit/repeat/recipe-prefill form for brew sessions with
/// live animated ratio readout and transactional bean inventory deduction.
class AddEditBrewScreen extends StatefulWidget {
  const AddEditBrewScreen({
    super.key,
    this.existingBrew,
    this.repeatFrom,
    this.fromRecipe,
    this.prefillBeanId,
  });

  final BrewSession? existingBrew;
  final BrewSession? repeatFrom;
  final BrewRecipe? fromRecipe;
  final int? prefillBeanId;

  @override
  State<AddEditBrewScreen> createState() => _AddEditBrewScreenState();
}

class _AddEditBrewScreenState extends State<AddEditBrewScreen> {
  final _formKey = GlobalKey<FormState>();
  final _doseCtrl = TextEditingController();
  final _yieldCtrl = TextEditingController();
  final _tempCtrl = TextEditingController();
  final _grindCtrl = TextEditingController();
  final _timeCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();
  final _tagsCtrl = TextEditingController();

  int? _beanId;
  int? _methodId;
  DateTime _brewedAt = DateTime.now();
  double? _rating;
  bool _isFavourite = false;
  bool _initialized = false;
  bool _saving = false;
  int _shakeCount = 0;

  bool get _isEditing => widget.existingBrew != null;

  @override
  void initState() {
    super.initState();
    _doseCtrl.addListener(_onParamsChanged);
    _yieldCtrl.addListener(_onParamsChanged);
    _tagsCtrl.addListener(_onParamsChanged);
  }

  void _onParamsChanged() {
    if (mounted) setState(() {});
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initialized) return;
    _initialized = true;
    final controller = BrewLogScope.of(context);
    final prefs = controller.preferences;

    final existing = widget.existingBrew;
    final repeat = widget.repeatFrom;
    final recipe = widget.fromRecipe;

    if (existing != null) {
      _beanId = existing.beanId;
      _methodId = existing.methodId;
      _brewedAt = existing.brewedAt;
      _doseCtrl.text =
          UnitConverter.formatWeightValue(existing.doseGrams, prefs.weightUnit);
      _yieldCtrl.text = UnitConverter.formatWeightValue(
        existing.yieldGrams,
        prefs.weightUnit,
      );
      if (existing.waterTempC != null) {
        _tempCtrl.text = UnitConverter.formatTempValue(
          existing.waterTempC!,
          prefs.tempUnit,
        );
      }
      _grindCtrl.text = existing.grindSetting ?? '';
      if (existing.brewTimeSeconds != null) {
        _timeCtrl.text =
            BrewDateUtils.formatDurationSeconds(existing.brewTimeSeconds!);
      }
      _rating = existing.rating;
      _notesCtrl.text = existing.tastingNotes ?? '';
      _tagsCtrl.text = existing.flavourTags.join(', ');
      _isFavourite = existing.isFavourite;
    } else if (repeat != null) {
      _beanId = repeat.beanId;
      _methodId = repeat.methodId;
      _doseCtrl.text =
          UnitConverter.formatWeightValue(repeat.doseGrams, prefs.weightUnit);
      _yieldCtrl.text =
          UnitConverter.formatWeightValue(repeat.yieldGrams, prefs.weightUnit);
      if (repeat.waterTempC != null) {
        _tempCtrl.text =
            UnitConverter.formatTempValue(repeat.waterTempC!, prefs.tempUnit);
      }
      _grindCtrl.text = repeat.grindSetting ?? '';
      if (repeat.brewTimeSeconds != null) {
        _timeCtrl.text =
            BrewDateUtils.formatDurationSeconds(repeat.brewTimeSeconds!);
      }
      _tagsCtrl.text = repeat.flavourTags.join(', ');
    } else if (recipe != null) {
      _beanId = widget.prefillBeanId;
      _methodId = recipe.methodId;
      _doseCtrl.text =
          UnitConverter.formatWeightValue(recipe.doseGrams, prefs.weightUnit);
      _yieldCtrl.text =
          UnitConverter.formatWeightValue(recipe.yieldGrams, prefs.weightUnit);
      if (recipe.waterTempC != null) {
        _tempCtrl.text =
            UnitConverter.formatTempValue(recipe.waterTempC!, prefs.tempUnit);
      }
      _grindCtrl.text = recipe.grindSetting ?? '';
      if (recipe.brewTimeSeconds != null) {
        _timeCtrl.text =
            BrewDateUtils.formatDurationSeconds(recipe.brewTimeSeconds!);
      }
      _notesCtrl.text = recipe.notes ?? '';
    } else {
      _beanId = widget.prefillBeanId;
      if (_beanId == null && controller.activeBeans.length == 1) {
        _beanId = controller.activeBeans.first.id;
      }
      if (controller.methods.length == 1) {
        _methodId = controller.methods.first.id;
      }
    }
  }

  @override
  void dispose() {
    _doseCtrl.dispose();
    _yieldCtrl.dispose();
    _tempCtrl.dispose();
    _grindCtrl.dispose();
    _timeCtrl.dispose();
    _notesCtrl.dispose();
    _tagsCtrl.dispose();
    super.dispose();
  }

  double? _computeLiveRatio() {
    final dose = double.tryParse(_doseCtrl.text.trim());
    final yieldVal = double.tryParse(_yieldCtrl.text.trim());
    return UnitConverter.calculateRatio(dose, yieldVal);
  }

  Future<void> _pickDateTime() async {
    final now = DateTime.now();
    final date = await showDatePicker(
      context: context,
      initialDate: _brewedAt.isAfter(now) ? now : _brewedAt,
      firstDate: DateTime(now.year - 5),
      lastDate: now,
    );
    if (date == null || !mounted) return;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_brewedAt),
    );
    if (!mounted) return;
    setState(() {
      _brewedAt = DateTime(
        date.year,
        date.month,
        date.day,
        time?.hour ?? _brewedAt.hour,
        time?.minute ?? _brewedAt.minute,
      );
    });
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) {
      setState(() => _shakeCount++);
      return;
    }

    final controller = BrewLogScope.of(context);
    final prefs = controller.preferences;

    final doseG = UnitConverter.storageWeight(
      double.parse(_doseCtrl.text.trim()),
      prefs.weightUnit,
    );
    final yieldG = UnitConverter.storageWeight(
      double.parse(_yieldCtrl.text.trim()),
      prefs.weightUnit,
    );

    double? tempC;
    final tempText = _tempCtrl.text.trim();
    if (tempText.isNotEmpty) {
      final parsed = double.tryParse(tempText);
      if (parsed == null || !parsed.isFinite) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Enter a valid water temperature.')),
        );
        setState(() => _shakeCount++);
        return;
      }
      tempC = UnitConverter.storageTemp(parsed, prefs.tempUnit);
      final err = BrewValidators.waterTempCelsius(tempC);
      if (err != null) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(err)));
        setState(() => _shakeCount++);
        return;
      }
    }

    final timeSec = _timeCtrl.text.trim().isEmpty
        ? null
        : BrewDateUtils.parseDurationSeconds(_timeCtrl.text.trim());

    final tags = BrewValidators.parseFlavourTags(_tagsCtrl.text);

    final draft = BrewDraft(
      beanId: _beanId,
      methodId: _methodId,
      brewedAt: _brewedAt,
      doseGrams: doseG,
      yieldGrams: yieldG,
      waterTempC: tempC,
      grindSetting: _grindCtrl.text.trim(),
      brewTimeSeconds: timeSec,
      rating: _rating,
      tastingNotes: _notesCtrl.text.trim(),
      flavourTags: tags,
      isFavourite: _isFavourite,
    );

    setState(() => _saving = true);
    try {
      if (_isEditing) {
        await controller.updateBrew(widget.existingBrew!.id, draft);
      } else {
        await controller.logBrew(draft);
      }
      if (mounted) Navigator.of(context).pop(true);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = BrewLogScope.of(context);
    final prefs = controller.preferences;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final ratio = _computeLiveRatio();
    final previewTags = BrewValidators.parseFlavourTags(_tagsCtrl.text);
    final availableBeans = controller.beans;
    final availableMethods = controller.methods;

    // Ensure currently selected IDs still exist in case a row was deleted.
    final validBeanId =
        availableBeans.any((b) => b.id == _beanId) ? _beanId : null;
    final validMethodId =
        availableMethods.any((m) => m.id == _methodId) ? _methodId : null;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          _isEditing
              ? 'Edit brew'
              : widget.repeatFrom != null
                  ? 'Repeat brew'
                  : widget.fromRecipe != null
                      ? 'Brew recipe'
                      : 'Log brew',
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            BrewTheme.screenPadding,
            8,
            BrewTheme.screenPadding,
            104,
          ),
          children: [
            // Live animated ratio banner
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
              decoration: BrewTheme.cardDecoration(
                context,
                color: isDark
                    ? BrewColors.darkCaramelSoft
                    : BrewColors.caramelSoft,
              ),
              child: Row(
                children: [
                  PhosphorIcon(
                    PhosphorIconsDuotone.scales,
                    size: 26,
                    color: isDark
                        ? BrewColors.darkCaramel
                        : BrewColors.caramelDeep,
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      EyebrowLabel(
                        'Live brew ratio',
                        color: isDark
                            ? BrewColors.darkCaramel
                            : BrewColors.caramelDeep,
                      ),
                      const SizedBox(height: 2),
                      ratio == null
                          ? Text(
                              '1:—',
                              style: Theme.of(context).textTheme.headlineMedium,
                            )
                          : AnimatedDoubleCounter(
                              value: ratio,
                              formatter: UnitConverter.formatRatio,
                              style: Theme.of(context).textTheme.headlineMedium,
                              duration: const Duration(milliseconds: 220),
                            ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Bean picker
            Row(
              children: [
                const Expanded(child: EyebrowLabel('Coffee bean')),
                if (availableBeans.isEmpty)
                  TextButton(
                    onPressed: () => Navigator.of(context).push(
                      BrewPageRoute<void>(
                        builder: (_) => const AddEditBeanScreen(),
                        slideFromBottom: true,
                      ),
                    ),
                    child: const Text('+ Add beans'),
                  ),
              ],
            ),
            const SizedBox(height: 6),
            DropdownButtonFormField<int?>(
              initialValue: validBeanId,
              decoration: const InputDecoration(
                hintText: 'Select beans (optional)',
              ),
              items: [
                const DropdownMenuItem<int?>(
                  value: null,
                  child: Text('No bean linked'),
                ),
                ...availableBeans.map(
                  (bean) => DropdownMenuItem<int?>(
                    value: bean.id,
                    child: Text(
                      '${bean.name} (${UnitConverter.formatWeight(bean.remainingGrams, prefs.weightUnit, compact: true)})',
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
              ],
              onChanged: (v) => setState(() => _beanId = v),
            ),
            const SizedBox(height: 14),

            // Method picker (user-created only)
            Row(
              children: [
                const Expanded(child: EyebrowLabel('Brew method')),
                TextButton(
                  onPressed: () => Navigator.of(context).push(
                    BrewPageRoute<void>(
                      builder: (_) => const MethodsEquipmentScreen(),
                    ),
                  ),
                  child: Text(
                    availableMethods.isEmpty ? '+ Create method' : 'Manage',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            DropdownButtonFormField<int?>(
              initialValue: validMethodId,
              decoration: InputDecoration(
                hintText: availableMethods.isEmpty
                    ? 'No methods yet (e.g. espresso, pour over)'
                    : 'Select method',
              ),
              items: [
                const DropdownMenuItem<int?>(
                  value: null,
                  child: Text('No method'),
                ),
                ...availableMethods.map(
                  (m) => DropdownMenuItem<int?>(
                    value: m.id,
                    child: Text(m.name),
                  ),
                ),
              ],
              onChanged: (v) {
                setState(() {
                  _methodId = v;
                  if (v != null && _tempCtrl.text.trim().isEmpty) {
                    final method = controller.methodById(v);
                    if (method?.defaultTempC != null) {
                      _tempCtrl.text = UnitConverter.formatTempValue(
                        method!.defaultTempC!,
                        prefs.tempUnit,
                      );
                    }
                  }
                });
              },
            ),
            const SizedBox(height: 14),

            // Dose & Yield
            ShakingField(
              triggerCount: _shakeCount,
              child: Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _doseCtrl,
                      keyboardType:
                          const TextInputType.numberWithOptions(decimal: true),
                      decoration: InputDecoration(
                        labelText: 'Dose (${prefs.weightUnit.label}) *',
                        hintText: prefs.weightUnit.code == 'oz' ? '0.63' : '18',
                      ),
                      validator: (v) =>
                          BrewValidators.positiveDouble(v, field: 'Dose'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextFormField(
                      controller: _yieldCtrl,
                      keyboardType:
                          const TextInputType.numberWithOptions(decimal: true),
                      decoration: InputDecoration(
                        labelText: 'Yield (${prefs.weightUnit.label}) *',
                        hintText:
                            prefs.weightUnit.code == 'oz' ? '10.6' : '300',
                      ),
                      validator: (v) =>
                          BrewValidators.positiveDouble(v, field: 'Yield'),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            // Temp & Brew time
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _tempCtrl,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    decoration: InputDecoration(
                      labelText: 'Water temp (${prefs.tempUnit.label})',
                      hintText: prefs.tempUnit.code == 'F' ? '200' : '93',
                    ),
                    validator: (v) => BrewValidators.nonNegativeDouble(
                      v,
                      field: 'Temperature',
                      max: 250,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextFormField(
                    controller: _timeCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Brew time',
                      hintText: '2:45 or 165',
                    ),
                    validator: BrewValidators.optionalDuration,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),

            // Grind setting & date/time
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _grindCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Grind setting',
                      hintText: 'e.g. 24 clicks',
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: InkWell(
                    onTap: _pickDateTime,
                    borderRadius: BorderRadius.circular(BrewTheme.radiusInput),
                    child: InputDecorator(
                      decoration: const InputDecoration(
                        labelText: 'Date & time',
                      ),
                      child: Text(
                        BrewDateUtils.formatDateTime(_brewedAt),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),

            // Rating picker
            const EyebrowLabel('Rating'),
            const SizedBox(height: 4),
            StarRatingPicker(
              value: _rating,
              onChanged: (v) => setState(() => _rating = v),
            ),
            const SizedBox(height: 14),

            // Flavour tags
            TextFormField(
              controller: _tagsCtrl,
              decoration: const InputDecoration(
                labelText: 'Flavour tags',
                hintText: 'Comma-separated (e.g. citrus, chocolate, floral)',
              ),
            ),
            if (previewTags.isNotEmpty) ...[
              const SizedBox(height: 8),
              Wrap(
                spacing: 6,
                runSpacing: 4,
                children: previewTags.map((t) => Chip(label: Text(t))).toList(),
              ),
            ],
            const SizedBox(height: 14),

            // Tasting notes
            TextFormField(
              controller: _notesCtrl,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Tasting notes',
                hintText: 'Aroma, acidity, body, finish, tweaks for next cup…',
              ),
            ),
            const SizedBox(height: 8),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Mark as favourite'),
              value: _isFavourite,
              onChanged: (v) => setState(() => _isFavourite = v),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 14),
          child: FilledButton(
            onPressed: _saving ? null : _save,
            child: Text(_isEditing ? 'Save changes' : 'Save brew'),
          ),
        ),
      ),
    );
  }
}
