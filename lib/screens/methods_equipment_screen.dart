import 'package:material_ui/material_ui.dart';

import '../data/brewlog_repository.dart';
import '../domain/logic/unit_converter.dart';
import '../domain/logic/validators.dart';
import '../domain/models/brew_records.dart';
import '../domain/models/equipment_type.dart';
import '../state/brewlog_controller.dart';
import '../theme/brew_colors.dart';
import '../theme/brew_theme.dart';
import '../widgets/animated_primitives.dart';
import '../widgets/brew_badges.dart';
import '../widgets/brew_components.dart';
import '../widgets/brew_illustrations.dart';
import '../widgets/phosphor_shim.dart';
import 'lab/maintenance_screen.dart';

/// User-created brew methods CRUD and standalone equipment list CRUD.
///
/// Suggested method names appear strictly as UI hint copy — zero database
/// rows are seeded by default.
class MethodsEquipmentScreen extends StatefulWidget {
  const MethodsEquipmentScreen({super.key, this.initialTab = 0});

  final int initialTab;

  @override
  State<MethodsEquipmentScreen> createState() => _MethodsEquipmentScreenState();
}

class _MethodsEquipmentScreenState extends State<MethodsEquipmentScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: 2,
      vsync: this,
      initialIndex: widget.initialTab,
    );
    _tabController.addListener(() {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _openMethodSheet({BrewMethod? existing}) async {
    final controller = BrewLogScope.of(context);
    final tempUnit = controller.preferences.tempUnit;
    final nameCtrl = TextEditingController(text: existing?.name ?? '');
    final ratioCtrl = TextEditingController(
      text: existing?.defaultRatio == null
          ? ''
          : UnitConverter.formatNumber(existing!.defaultRatio!, decimals: 1),
    );
    final tempCtrl = TextEditingController(
      text: existing?.defaultTempC == null
          ? ''
          : UnitConverter.formatTempValue(existing!.defaultTempC!, tempUnit),
    );
    final notesCtrl = TextEditingController(text: existing?.notes ?? '');
    final formKey = GlobalKey<FormState>();

    final saved = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => Padding(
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
                  existing == null ? 'New brew method' : 'Edit method',
                  style: Theme.of(ctx).textTheme.headlineSmall,
                ),
                const SizedBox(height: 4),
                Text(
                  'Ideas: espresso, pour over, French press, AeroPress, moka, cold brew.',
                  style: Theme.of(ctx).textTheme.bodySmall,
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: nameCtrl,
                  autofocus: true,
                  textCapitalization: TextCapitalization.words,
                  decoration: const InputDecoration(
                    labelText: 'Method name *',
                    hintText: 'e.g. Pour over',
                  ),
                  validator: (v) => BrewValidators.requiredName(
                    v,
                    field: 'Method name',
                    maxLength: 60,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: ratioCtrl,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: const InputDecoration(
                          labelText: 'Default ratio (1:X)',
                          hintText: '16',
                        ),
                        validator: (v) => BrewValidators.optionalPositiveDouble(
                          v,
                          field: 'Ratio',
                          max: 100,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextFormField(
                        controller: tempCtrl,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: InputDecoration(
                          labelText: 'Default temp (${tempUnit.label})',
                          hintText: tempUnit.code == 'F' ? '200' : '93',
                        ),
                        validator: (v) => BrewValidators.optionalPositiveDouble(
                          v,
                          field: 'Temp',
                          max: 250,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: notesCtrl,
                  maxLines: 2,
                  decoration: const InputDecoration(
                    labelText: 'Notes',
                    hintText: 'Filter type, pour schedule, target time…',
                  ),
                ),
                const SizedBox(height: 18),
                FilledButton(
                  onPressed: () {
                    if (formKey.currentState!.validate()) {
                      Navigator.of(ctx).pop(true);
                    }
                  },
                  child: Text(existing == null ? 'Create method' : 'Save'),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    if (saved != true || !mounted) return;
    final ratio = ratioCtrl.text.trim().isEmpty
        ? null
        : double.tryParse(ratioCtrl.text.trim());
    double? tempC;
    if (tempCtrl.text.trim().isNotEmpty) {
      final parsed = double.tryParse(tempCtrl.text.trim());
      if (parsed != null) {
        tempC = UnitConverter.storageTemp(parsed, tempUnit);
      }
    }
    final draft = MethodDraft(
      name: nameCtrl.text.trim(),
      notes: notesCtrl.text.trim(),
      defaultRatio: ratio,
      defaultTempC: tempC,
    );
    if (existing == null) {
      await controller.createMethod(draft);
    } else {
      await controller.updateMethod(existing.id, draft);
    }
  }

  Future<void> _openEquipmentSheet({EquipmentItem? existing}) async {
    final controller = BrewLogScope.of(context);
    final nameCtrl = TextEditingController(text: existing?.name ?? '');
    final brandCtrl = TextEditingController(text: existing?.brandModel ?? '');
    final notesCtrl = TextEditingController(text: existing?.notes ?? '');
    var selectedType = existing?.type ?? EquipmentType.grinder;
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
                    existing == null ? 'Add equipment' : 'Edit equipment',
                    style: Theme.of(ctx).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 14),
                  TextFormField(
                    controller: nameCtrl,
                    autofocus: true,
                    textCapitalization: TextCapitalization.words,
                    decoration: const InputDecoration(
                      labelText: 'Name *',
                      hintText: 'e.g. Gooseneck kettle',
                    ),
                    validator: (v) =>
                        BrewValidators.requiredName(v, field: 'Equipment name'),
                  ),
                  const SizedBox(height: 14),
                  const EyebrowLabel('Type'),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: EquipmentType.values.map((t) {
                      return ChoiceChip(
                        label: Text(t.label),
                        selected: selectedType == t,
                        onSelected: (_) =>
                            setSheetState(() => selectedType = t),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: brandCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Brand / model',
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
                    child: Text(existing == null ? 'Add gear' : 'Save'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );

    if (saved != true || !mounted) return;
    final draft = EquipmentDraft(
      name: nameCtrl.text.trim(),
      type: selectedType,
      brandModel: brandCtrl.text.trim(),
      notes: notesCtrl.text.trim(),
    );
    if (existing == null) {
      await controller.createEquipment(draft);
    } else {
      await controller.updateEquipment(existing.id, draft);
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = BrewLogScope.of(context);
    final prefs = controller.preferences;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isMethods = _tabController.index == 0;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Methods & gear'),
        actions: [
          IconButton(
            tooltip: 'Maintenance and descale',
            onPressed: () => Navigator.of(context).push(
              BrewPageRoute<void>(builder: (_) => const MaintenanceScreen()),
            ),
            icon: const PhosphorIcon(PhosphorIconsRegular.wrench),
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          tabs: [
            Tab(text: 'Methods (${controller.methods.length})'),
            Tab(text: 'Equipment (${controller.equipment.length})'),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: isMethods ? _openMethodSheet : _openEquipmentSheet,
        icon: PhosphorIcon(
          PhosphorIconsBold.plus,
          size: 18,
          color: Theme.of(context).colorScheme.onPrimary,
        ),
        label: Text(isMethods ? 'Add method' : 'Add gear'),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // Methods tab
          controller.methods.isEmpty
              ? EmptyStateView(
                  illustration: BrewIllustrationKind.methods,
                  title: 'No brew methods yet',
                  message: 'Create your own methods — such as espresso, pour over, French press, AeroPress, moka, or cold brew.',
                  actionLabel: 'Create first method',
                  onAction: _openMethodSheet,
                )
              : ListView.builder(
                  padding: const EdgeInsets.fromLTRB(
                    BrewTheme.screenPadding,
                    12,
                    BrewTheme.screenPadding,
                    104,
                  ),
                  itemCount: controller.methods.length,
                  itemBuilder: (context, index) {
                    final method = controller.methods[index];
                    final count = controller.brewCountForMethod(method.id);
                    final meta = <String>[
                      count == 1 ? '1 brew' : '$count brews',
                      if (method.defaultRatio != null)
                        UnitConverter.formatRatio(method.defaultRatio!),
                      if (method.defaultTempC != null)
                        UnitConverter.formatTemp(
                          method.defaultTempC!,
                          prefs.tempUnit,
                        ),
                    ].join(' · ');

                    return FadeSlideEntrance(
                      delay: Duration(milliseconds: (index * 45).clamp(0, 270)),
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BrewTheme.cardDecoration(context),
                          child: Row(
                            children: [
                              Container(
                                width: 44,
                                height: 44,
                                decoration: BoxDecoration(
                                  color: isDark
                                      ? BrewColors.darkCaramelSoft
                                      : BrewColors.caramelSoft,
                                  borderRadius: BorderRadius.circular(13),
                                ),
                                child: Center(
                                  child: PhosphorIcon(
                                    PhosphorIconsDuotone.coffee,
                                    size: 22,
                                    color: isDark
                                        ? BrewColors.darkCaramel
                                        : BrewColors.caramel,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      method.name,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium,
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      meta,
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodySmall,
                                    ),
                                    if (method.notes != null &&
                                        method.notes!.isNotEmpty)
                                      Padding(
                                        padding: const EdgeInsets.only(top: 4),
                                        child: Text(
                                          method.notes!,
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodySmall,
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                              IconButton(
                                tooltip: 'Edit method',
                                onPressed: () =>
                                    _openMethodSheet(existing: method),
                                icon: const PhosphorIcon(
                                  PhosphorIconsRegular.pencilSimple,
                                  size: 19,
                                ),
                              ),
                              IconButton(
                                tooltip: 'Delete method',
                                onPressed: () async {
                                  final ok = await showConfirmDialog(
                                    context,
                                    title: 'Delete ${method.name}?',
                                    message: count > 0
                                        ? '$count logged brew(s) use this method. Deleting it keeps those brews with no method linked.'
                                        : 'This permanently deletes this brew method.',
                                  );
                                  if (ok) {
                                    await controller.deleteMethod(method.id);
                                  }
                                },
                                icon: const PhosphorIcon(
                                  PhosphorIconsRegular.trash,
                                  size: 19,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),

          // Equipment tab (standalone CRUD)
          controller.equipment.isEmpty
              ? EmptyStateView(
                  illustration: BrewIllustrationKind.methods,
                  title: 'No equipment added',
                  message: 'Catalog your grinder, kettle, brewer, scale, and accessories in one standalone gear list.',
                  actionLabel: 'Add first equipment',
                  onAction: _openEquipmentSheet,
                )
              : ListView.builder(
                  padding: const EdgeInsets.fromLTRB(
                    BrewTheme.screenPadding,
                    12,
                    BrewTheme.screenPadding,
                    104,
                  ),
                  itemCount: controller.equipment.length,
                  itemBuilder: (context, index) {
                    final item = controller.equipment[index];
                    return FadeSlideEntrance(
                      delay: Duration(milliseconds: (index * 45).clamp(0, 270)),
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BrewTheme.cardDecoration(context),
                          child: Row(
                            children: [
                              Container(
                                width: 44,
                                height: 44,
                                decoration: BoxDecoration(
                                  color: isDark
                                      ? BrewColors.darkSageSoft
                                      : BrewColors.sageSoft,
                                  borderRadius: BorderRadius.circular(13),
                                ),
                                child: Center(
                                  child: PhosphorIcon(
                                    equipmentIconFor(item.type),
                                    size: 22,
                                    color: isDark
                                        ? BrewColors.darkSage
                                        : BrewColors.sageDeep,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item.name,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium,
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      [
                                        item.type.label,
                                        if (item.brandModel != null &&
                                            item.brandModel!.isNotEmpty)
                                          item.brandModel!,
                                      ].join(' · '),
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodySmall,
                                    ),
                                    if (item.notes != null &&
                                        item.notes!.isNotEmpty)
                                      Padding(
                                        padding: const EdgeInsets.only(top: 4),
                                        child: Text(
                                          item.notes!,
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodySmall,
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                              IconButton(
                                tooltip: 'Edit equipment',
                                onPressed: () =>
                                    _openEquipmentSheet(existing: item),
                                icon: const PhosphorIcon(
                                  PhosphorIconsRegular.pencilSimple,
                                  size: 19,
                                ),
                              ),
                              IconButton(
                                tooltip: 'Delete equipment',
                                onPressed: () async {
                                  final ok = await showConfirmDialog(
                                    context,
                                    title: 'Delete ${item.name}?',
                                    message: 'This removes this item from your equipment list.',
                                  );
                                  if (ok) {
                                    await controller.deleteEquipment(item.id);
                                  }
                                },
                                icon: const PhosphorIcon(
                                  PhosphorIconsRegular.trash,
                                  size: 19,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
        ],
      ),
    );
  }
}
