import 'package:material_ui/material_ui.dart';

import '../../domain/logic/maintenance_scheduler.dart';
import '../../domain/models/lab_records.dart';
import '../../state/brewlog_controller.dart';
import '../../theme/brew_colors.dart';
import '../../widgets/lab/lab_components.dart';
import '../../widgets/phosphor_shim.dart';

/// Equipment maintenance & descale schedules: recurring care tasks per
/// machine/grinder with overdue/due-soon states, one-tap completion that
/// reschedules, and snoozing.
class MaintenanceScreen extends StatefulWidget {
  const MaintenanceScreen({super.key});

  @override
  State<MaintenanceScreen> createState() => _MaintenanceScreenState();
}

class _MaintenanceScreenState extends State<MaintenanceScreen> {
  final _title = TextEditingController();
  final _interval = TextEditingController(text: '90');
  final _notes = TextEditingController();
  String _taskType = 'descale';
  int? _equipmentId;
  String? _error;

  @override
  void dispose() {
    _title.dispose();
    _interval.dispose();
    _notes.dispose();
    super.dispose();
  }

  Future<void> _save(BrewLogController controller) async {
    final interval = int.tryParse(_interval.text.trim());
    final error = MaintenanceScheduler.validate(
      title: _title.text,
      intervalDays: interval,
    );
    if (error != null) {
      setState(() => _error = error);
      return;
    }
    final now = DateTime.now();
    await controller.addMaintenanceTask(
      MaintenanceTask(
        id: 0,
        equipmentId: _equipmentId,
        title: _title.text.trim(),
        taskType: _taskType,
        intervalDays: interval!,
        nextDueAt: now.add(Duration(days: interval)),
        notes: _notes.text.trim().isEmpty ? null : _notes.text.trim(),
        createdAt: now,
        updatedAt: now,
      ),
    );
    if (!mounted) return;
    setState(() {
      _error = null;
      _title.clear();
      _notes.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final controller = BrewLogScope.of(context);
    final tasks = MaintenanceScheduler.byUrgency(controller.maintenanceTasks);
    final paused = controller.maintenanceTasks
        .where((t) => !t.isActive)
        .toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Maintenance & descale')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
        children: [
          LabSectionCard(
            title: 'Care schedule',
            icon: PhosphorIconsRegular.wrench,
            child: controller.maintenanceTasks.isEmpty
                ? const LabEmptyState(
                    icon: PhosphorIconsRegular.wrench,
                    title: 'No care tasks yet',
                    message:
                        'Add descale, backflush, and burr-cleaning '
                        'schedules. BrewLog flags what is due and '
                        'reschedules on completion.',
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: LabMetric(
                              label: 'Overdue',
                              value: MaintenanceScheduler.overdueCount(
                                controller.maintenanceTasks,
                              ).toDouble(),
                              decimals: 0,
                            ),
                          ),
                          Expanded(
                            child: LabMetric(
                              label: 'Due in 7 days',
                              value: MaintenanceScheduler.dueWithinCount(
                                controller.maintenanceTasks,
                                7,
                              ).toDouble(),
                              decimals: 0,
                            ),
                          ),
                          Expanded(
                            child: LabMetric(
                              label: 'Active tasks',
                              value: tasks.length.toDouble(),
                              decimals: 0,
                            ),
                          ),
                        ],
                      ),
                      const Divider(height: 28),
                      for (var i = 0; i < tasks.length; i++)
                        _taskTile(context, controller, tasks[i], i),
                      for (var i = 0; i < paused.length; i++)
                        _taskTile(context, controller, paused[i], i),
                    ],
                  ),
          ),
          const SizedBox(height: 16),
          LabSectionCard(
            title: 'New care task',
            icon: PhosphorIconsRegular.plus,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final type in MaintenanceScheduler.taskTypes)
                      ChoiceChip(
                        label: Text(MaintenanceScheduler.typeLabel(type)),
                        selected: _taskType == type,
                        onSelected: (_) => setState(() {
                          _taskType = type;
                          _interval.text =
                              '${MaintenanceScheduler.suggestedIntervalDays(type)}';
                          if (_title.text.trim().isEmpty) {
                            _title.text = MaintenanceScheduler.typeLabel(type);
                          }
                        }),
                      ),
                  ],
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _title,
                  decoration: labInputDecoration(
                    'Task title',
                    hint: 'Descale espresso machine',
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _interval,
                        keyboardType: TextInputType.number,
                        decoration: labInputDecoration(
                          'Every',
                          suffix: 'days',
                          icon: PhosphorIconsRegular.calendarBlank,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: DropdownButtonFormField<int?>(
                        initialValue: _equipmentId,
                        decoration: labInputDecoration(
                          'Equipment (optional)',
                          icon: PhosphorIconsRegular.toolbox,
                        ),
                        items: [
                          const DropdownMenuItem<int?>(
                            value: null,
                            child: Text('Any equipment'),
                          ),
                          for (final item in controller.equipment)
                            DropdownMenuItem<int?>(
                              value: item.id,
                              child: Text(item.name),
                            ),
                        ],
                        onChanged: (value) =>
                            setState(() => _equipmentId = value),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _notes,
                  decoration: labInputDecoration(
                    'Notes (optional)',
                    hint: 'Citric acid 30g/L, flush twice',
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
                  label: 'Add care task',
                  onPressed: () => _save(controller),
                ),
                const SizedBox(height: 8),
                Text(
                  'Descale interval hint: soft water (≤50ppm GH) ~180d, '
                  'balanced (~100ppm) ~120d, hard (>250ppm) ~30d. '
                  'Check your water recipe in the Lab.',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _taskTile(
    BuildContext context,
    BrewLogController controller,
    MaintenanceTask task,
    int index,
  ) {
    final status = MaintenanceScheduler.status(task);
    final equipment = controller.equipment
        .where((e) => e.id == task.equipmentId)
        .firstOrNull;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return LabRecordTile(
      index: index,
      icon: status == MaintenanceStatus.overdue
          ? PhosphorIconsRegular.warning
          : PhosphorIconsRegular.wrench,
      title: task.title,
      subtitle: [
        MaintenanceScheduler.statusLabel(task),
        'every ${task.intervalDays}d',
        if (equipment != null) equipment.name,
        if (task.completionCount > 0) 'done ${task.completionCount}×',
        if (task.notes != null) task.notes!,
      ].join(' · '),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (task.isActive)
            IconButton(
              tooltip: 'Mark done',
              icon: PhosphorIcon(
                PhosphorIconsRegular.checkCircle,
                color: isDark ? BrewColors.darkSage : BrewColors.sageDeep,
              ),
              onPressed: () => controller.updateMaintenanceTask(
                MaintenanceScheduler.complete(task),
              ),
            ),
          if (task.isActive)
            IconButton(
              tooltip: 'Snooze 7 days',
              icon: const PhosphorIcon(PhosphorIconsRegular.bellSlash),
              onPressed: () => controller.updateMaintenanceTask(
                MaintenanceScheduler.snooze(task, 7),
              ),
            ),
          IconButton(
            tooltip: task.isActive ? 'Pause task' : 'Resume task',
            icon: PhosphorIcon(
              task.isActive
                  ? PhosphorIconsRegular.hourglass
                  : PhosphorIconsRegular.repeat,
            ),
            onPressed: () => controller.updateMaintenanceTask(
              task.copyWith(
                isActive: !task.isActive,
                updatedAt: DateTime.now(),
              ),
            ),
          ),
        ],
      ),
      onDelete: () => controller.deleteMaintenanceTask(task.id),
    );
  }
}
