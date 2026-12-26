import 'package:material_ui/material_ui.dart';

import '../../domain/logic/storage_tracker.dart';
import '../../domain/models/lab_records.dart';
import '../../state/brewlog_controller.dart';
import '../../theme/brew_colors.dart';
import '../../widgets/lab/lab_components.dart';
import '../../widgets/phosphor_shim.dart';

/// Bean freshness & degassing tracker with a freeze/thaw storage log.
/// Frozen time barely ages the beans, so effective age drives the status.
class StorageScreen extends StatefulWidget {
  const StorageScreen({super.key});

  @override
  State<StorageScreen> createState() => _StorageScreenState();
}

class _StorageScreenState extends State<StorageScreen> {
  final _grams = TextEditingController();
  final _notes = TextEditingController();
  int? _beanId;
  String _eventType = 'frozen';
  String? _error;

  @override
  void dispose() {
    _grams.dispose();
    _notes.dispose();
    super.dispose();
  }

  Future<void> _save(BrewLogController controller) async {
    final grams = parseDoubleOrNull(_grams.text);
    final error = StorageTracker.validate(
      beanId: _beanId,
      eventType: _eventType,
      grams: grams,
    );
    if (error != null) {
      setState(() => _error = error);
      return;
    }
    final now = DateTime.now();
    await controller.addStorageEvent(
      StorageEvent(
        id: 0,
        beanId: _beanId!,
        eventType: _eventType,
        occurredAt: now,
        grams: grams,
        notes: _notes.text.trim().isEmpty ? null : _notes.text.trim(),
        createdAt: now,
      ),
    );
    if (!mounted) return;
    setState(() {
      _error = null;
      _grams.clear();
      _notes.clear();
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${StorageTracker.eventLabel(_eventType)} event logged'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = BrewLogScope.of(context);
    final activeBeans = controller.activeBeans;
    _beanId ??= activeBeans.isEmpty ? null : activeBeans.first.id;
    return Scaffold(
      appBar: AppBar(title: const Text('Freshness & storage')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
        children: [
          LabSectionCard(
            title: 'Bean freshness',
            icon: PhosphorIconsRegular.leaf,
            child: activeBeans.isEmpty
                ? const LabEmptyState(
                    icon: PhosphorIconsRegular.coffeeBean,
                    title: 'No active beans',
                    message:
                        'Add a bag of beans with a roast date and its '
                        'degassing and peak window will be tracked here.',
                  )
                : Column(
                    children: [
                      for (var i = 0; i < activeBeans.length; i++)
                        _beanStatus(context, controller, i),
                    ],
                  ),
          ),
          const SizedBox(height: 16),
          LabSectionCard(
            title: 'Log storage event',
            icon: PhosphorIconsRegular.snowflake,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                DropdownButtonFormField<int?>(
                  initialValue: _beanId,
                  decoration: labInputDecoration(
                    'Bean',
                    icon: PhosphorIconsRegular.coffeeBean,
                  ),
                  items: [
                    for (final bean in controller.beans)
                      DropdownMenuItem<int?>(
                        value: bean.id,
                        child: Text(bean.name),
                      ),
                  ],
                  onChanged: (value) => setState(() => _beanId = value),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final type in StorageTracker.eventTypes)
                      ChoiceChip(
                        label: Text(StorageTracker.eventLabel(type)),
                        selected: _eventType == type,
                        onSelected: (_) => setState(() => _eventType = type),
                      ),
                  ],
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _grams,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: labInputDecoration(
                    'Grams (optional, for freeze/thaw portions)',
                    suffix: 'g',
                    icon: PhosphorIconsRegular.scales,
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _notes,
                  decoration: labInputDecoration(
                    'Notes (optional)',
                    hint: 'Single-dose tubes, chest freezer',
                  ),
                ),
                if (_error != null) ...[
                  const SizedBox(height: 12),
                  Text(
                    _error!,
                    style: TextStyle(
                      color: Theme.of(context).brightness == Brightness.dark
                          ? BrewColors.darkBerry
                          : BrewColors.berry,
                    ),
                  ),
                ],
                const SizedBox(height: 16),
                LabSaveButton(
                  label: 'Log event',
                  onPressed: () => _save(controller),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          LabSectionCard(
            title: 'Storage history',
            icon: PhosphorIconsRegular.clockCounterClockwise,
            child: controller.storageEvents.isEmpty
                ? const LabEmptyState(
                    icon: PhosphorIconsRegular.snowflake,
                    title: 'No storage events yet',
                    message:
                        'Freeze a portion at peak, thaw it later, and '
                        'BrewLog discounts the frozen days from its age.',
                  )
                : Column(
                    children: [
                      for (var i = 0; i < controller.storageEvents.length; i++)
                        _eventTile(context, controller, i),
                    ],
                  ),
          ),
        ],
      ),
    );
  }

  Widget _beanStatus(
    BuildContext context,
    BrewLogController controller,
    int index,
  ) {
    final bean = controller.activeBeans[index];
    final events = StorageTracker.forBean(controller.storageEvents, bean.id);
    final age = StorageTracker.effectiveAgeDays(bean, events);
    final frozen = StorageTracker.isFrozen(events);
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  bean.name,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              if (frozen)
                const Chip(
                  avatar: PhosphorIcon(
                    PhosphorIconsRegular.snowflake,
                    size: 16,
                  ),
                  label: Text('Frozen'),
                  visualDensity: VisualDensity.compact,
                ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            StorageTracker.statusSummary(bean, events),
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          if (age != null) ...[
            const SizedBox(height: 8),
            LabBar(
              label: 'Degassing remaining',
              fraction: StorageTracker.degassingRemaining(age),
              valueLabel:
                  '${(StorageTracker.degassingRemaining(age) * 100).round()}%',
              color: BrewColors.sage,
            ),
            LabBar(
              label: 'Effective age vs 35d prime window',
              fraction: age / 35,
              valueLabel: '${age.toStringAsFixed(1)}d',
            ),
            if (StorageTracker.frozenDays(events) > 0)
              Text(
                'Frozen ${StorageTracker.frozenDays(events).toStringAsFixed(1)}d total'
                '${StorageTracker.frozenGrams(events) > 0 ? ' · ${StorageTracker.frozenGrams(events).toStringAsFixed(0)}g still frozen' : ''}',
                style: Theme.of(context).textTheme.bodySmall,
              ),
          ],
        ],
      ),
    );
  }

  Widget _eventTile(
    BuildContext context,
    BrewLogController controller,
    int index,
  ) {
    final event = controller.storageEvents[index];
    final bean = controller.beanById(event.beanId);
    return LabRecordTile(
      index: index,
      icon: event.eventType == 'frozen'
          ? PhosphorIconsRegular.snowflake
          : event.eventType == 'thawed'
          ? PhosphorIconsRegular.sun
          : PhosphorIconsRegular.package,
      title:
          '${StorageTracker.eventLabel(event.eventType)}${bean != null ? ' · ${bean.name}' : ''}',
      subtitle: [
        labDateLabel(event.occurredAt),
        if (event.grams != null) '${event.grams!.toStringAsFixed(0)}g',
        if (event.notes != null) event.notes!,
      ].join(' · '),
      onDelete: () => controller.deleteStorageEvent(event.id),
    );
  }
}
