import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../data/brewlog_repository.dart';
import '../domain/logic/date_utils.dart';
import '../domain/logic/unit_converter.dart';
import '../domain/logic/validators.dart';
import '../domain/models/brew_records.dart';
import '../domain/models/roast_level.dart';
import '../state/brewlog_controller.dart';
import '../theme/brew_theme.dart';
import '../widgets/animated_primitives.dart';
import '../widgets/brew_components.dart';
import '../widgets/phosphor_shim.dart';

/// Validated create/edit form for a coffee bean bag.
class AddEditBeanScreen extends StatefulWidget {
  const AddEditBeanScreen({super.key, this.existingBean});

  final CoffeeBean? existingBean;

  @override
  State<AddEditBeanScreen> createState() => _AddEditBeanScreenState();
}

class _AddEditBeanScreenState extends State<AddEditBeanScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _roasterCtrl = TextEditingController();
  final _originCtrl = TextEditingController();
  final _bagSizeCtrl = TextEditingController();
  final _remainingCtrl = TextEditingController();
  final _priceCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();

  DateTime? _roastDate;
  RoastLevel _roastLevel = RoastLevel.medium;
  String? _photoPath;
  bool _isFinished = false;
  bool _isArchived = false;
  bool _initializedUnits = false;
  bool _saving = false;
  int _shakeCount = 0;

  bool get _isEditing => widget.existingBean != null;

  @override
  void initState() {
    super.initState();
    final bean = widget.existingBean;
    if (bean != null) {
      _nameCtrl.text = bean.name;
      _roasterCtrl.text = bean.roaster ?? '';
      _originCtrl.text = bean.origin ?? '';
      _priceCtrl.text = bean.price == null ? '' : bean.price!.toStringAsFixed(2);
      _notesCtrl.text = bean.notes ?? '';
      _roastDate = bean.roastDate;
      _roastLevel = bean.roastLevel;
      _photoPath = bean.photoPath;
      _isFinished = bean.isFinished;
      _isArchived = bean.isArchived;
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initializedUnits) return;
    _initializedUnits = true;
    final unit = BrewLogScope.of(context).preferences.weightUnit;
    final bean = widget.existingBean;
    if (bean != null) {
      _bagSizeCtrl.text =
          UnitConverter.formatWeightValue(bean.bagSizeGrams, unit);
      _remainingCtrl.text =
          UnitConverter.formatWeightValue(bean.remainingGrams, unit);
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _roasterCtrl.dispose();
    _originCtrl.dispose();
    _bagSizeCtrl.dispose();
    _remainingCtrl.dispose();
    _priceCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _roastDate ?? now,
      firstDate: DateTime(now.year - 5),
      lastDate: now,
    );
    if (picked != null) {
      setState(() => _roastDate = picked);
    }
  }

  Future<void> _pickPhoto() async {
    try {
      final picker = ImagePicker();
      final image = await picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
        maxWidth: 1200,
      );
      if (image != null && mounted) {
        setState(() => _photoPath = image.path);
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not pick photo: $e')),
      );
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) {
      setState(() => _shakeCount++);
      return;
    }
    final controller = BrewLogScope.of(context);
    final unit = controller.preferences.weightUnit;
    final rawBag = double.parse(_bagSizeCtrl.text.trim());
    final bagGrams = UnitConverter.storageWeight(rawBag, unit);

    final rawRemText = _remainingCtrl.text.trim();
    final remGrams = rawRemText.isEmpty
        ? bagGrams
        : UnitConverter.storageWeight(double.parse(rawRemText), unit);

    final remError = BrewValidators.remainingWithinBag(remGrams, bagGrams);
    if (remError != null) {
      setState(() => _shakeCount++);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(remError)),
      );
      return;
    }

    final priceText = _priceCtrl.text.trim();
    final price = priceText.isEmpty ? null : double.tryParse(priceText);

    final draft = BeanDraft(
      name: _nameCtrl.text.trim(),
      roaster: _roasterCtrl.text.trim(),
      origin: _originCtrl.text.trim(),
      roastDate: _roastDate,
      roastLevel: _roastLevel,
      bagSizeGrams: bagGrams,
      remainingGrams: _isFinished ? 0 : remGrams,
      price: price,
      notes: _notesCtrl.text.trim(),
      photoPath: _photoPath,
      isFinished: _isFinished,
      isArchived: _isArchived,
    );

    setState(() => _saving = true);
    try {
      if (_isEditing) {
        await controller.updateBean(widget.existingBean!.id, draft);
      } else {
        await controller.createBean(draft);
      }
      if (mounted) Navigator.of(context).pop(true);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final unit = BrewLogScope.of(context).preferences.weightUnit;
    final unitSuffix = unit.label;

    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Edit beans' : 'Add beans'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            BrewTheme.screenPadding,
            8,
            BrewTheme.screenPadding,
            100,
          ),
          children: [
            Row(
              children: [
                BeanPhotoView(
                  photoPath: _photoPath,
                  size: 74,
                  borderRadius: 18,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      OutlinedButton.icon(
                        onPressed: _pickPhoto,
                        icon: const PhosphorIcon(
                          PhosphorIconsRegular.camera,
                          size: 18,
                        ),
                        label: Text(
                          _photoPath == null ? 'Add bag photo' : 'Change photo',
                        ),
                      ),
                      if (_photoPath != null)
                        TextButton(
                          onPressed: () => setState(() => _photoPath = null),
                          child: const Text('Remove photo'),
                        ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            ShakingField(
              triggerCount: _shakeCount,
              child: TextFormField(
                controller: _nameCtrl,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  labelText: 'Bean name *',
                  hintText: 'e.g. Ethiopia Guji Natural',
                ),
                validator: (v) =>
                    BrewValidators.requiredName(v, field: 'Bean name'),
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _roasterCtrl,
                    textCapitalization: TextCapitalization.words,
                    decoration: const InputDecoration(
                      labelText: 'Roaster',
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextFormField(
                    controller: _originCtrl,
                    textCapitalization: TextCapitalization.words,
                    decoration: const InputDecoration(
                      labelText: 'Origin',
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            const EyebrowLabel('Roast level'),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: RoastLevel.values.map((level) {
                return ChoiceChip(
                  label: Text(level.shortLabel),
                  selected: _roastLevel == level,
                  onSelected: (_) => setState(() => _roastLevel = level),
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
            InkWell(
              onTap: _pickDate,
              borderRadius: BorderRadius.circular(BrewTheme.radiusInput),
              child: InputDecorator(
                decoration: InputDecoration(
                  labelText: 'Roast date',
                  suffixIcon: _roastDate != null
                      ? IconButton(
                          onPressed: () => setState(() => _roastDate = null),
                          icon: const PhosphorIcon(
                            PhosphorIconsRegular.x,
                            size: 18,
                          ),
                        )
                      : const Padding(
                          padding: EdgeInsets.only(right: 12),
                          child: PhosphorIcon(
                            PhosphorIconsRegular.calendarBlank,
                            size: 20,
                          ),
                        ),
                  suffixIconConstraints:
                      const BoxConstraints(minWidth: 36, minHeight: 24),
                ),
                child: Text(
                  _roastDate == null
                      ? 'Tap to select roast date'
                      : BrewDateUtils.formatShortDate(_roastDate!),
                ),
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _bagSizeCtrl,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    decoration: InputDecoration(
                      labelText: 'Bag size ($unitSuffix) *',
                      hintText: unitSuffix == 'oz' ? '12' : '250',
                    ),
                    validator: (v) =>
                        BrewValidators.positiveDouble(v, field: 'Bag size'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextFormField(
                    controller: _remainingCtrl,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    decoration: InputDecoration(
                      labelText: 'Remaining ($unitSuffix)',
                      hintText: 'Defaults to full',
                    ),
                    validator: (v) => BrewValidators.nonNegativeDouble(
                      v,
                      field: 'Remaining',
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _priceCtrl,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Price (optional)',
                prefixText: '\$ ',
              ),
              validator: (v) => BrewValidators.nonNegativeDouble(
                v,
                field: 'Price',
              ),
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _notesCtrl,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Notes',
                hintText: 'Process, roast notes, resting advice…',
              ),
            ),
            if (_isEditing) ...[
              const SizedBox(height: 12),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Finished bag'),
                subtitle: const Text('Sets remaining weight to zero'),
                value: _isFinished,
                onChanged: (v) => setState(() => _isFinished = v),
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Archived'),
                subtitle: const Text('Hide from active inventory'),
                value: _isArchived,
                onChanged: (v) => setState(() => _isArchived = v),
              ),
            ],
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 14),
          child: FilledButton(
            onPressed: _saving ? null : _save,
            child: Text(_isEditing ? 'Save changes' : 'Add beans'),
          ),
        ),
      ),
    );
  }
}
