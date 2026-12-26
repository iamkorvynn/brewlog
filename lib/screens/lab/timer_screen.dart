import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../domain/logic/brew_timer_engine.dart';
import '../../domain/models/lab_records.dart';
import '../../state/brewlog_controller.dart';
import '../../theme/brew_colors.dart';
import '../../widgets/animated_primitives.dart';
import '../../widgets/lab/lab_components.dart';
import '../../widgets/phosphor_shim.dart';

/// Guided brew timer: build a step sequence (bloom, pours, drawdown...),
/// run it step-by-step with lap splits, and keep the split history.
class TimerScreen extends StatefulWidget {
  const TimerScreen({super.key});

  @override
  State<TimerScreen> createState() => _TimerScreenState();
}

class _TimerScreenState extends State<TimerScreen> {
  final _title = TextEditingController();
  final _duration = TextEditingController();
  final _water = TextEditingController();
  final _instruction = TextEditingController();
  int? _methodId;
  String? _error;

  Timer? _ticker;
  bool _running = false;
  int _elapsed = 0;
  final List<({String stepTitle, int split, int total})> _pendingLaps = [];

  @override
  void dispose() {
    _ticker?.cancel();
    for (final c in [_title, _duration, _water, _instruction]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _addStep(BrewLogController controller) async {
    final duration = BrewTimerEngine.parseDuration(_duration.text);
    final error = BrewTimerEngine.validateStep(
      title: _title.text,
      durationSeconds: duration,
    );
    if (error != null) {
      setState(() => _error = error);
      return;
    }
    final now = DateTime.now();
    final steps = BrewTimerEngine.ordered(controller.timerSteps);
    await controller.addTimerStep(
      TimerStep(
        id: 0,
        methodId: _methodId,
        title: _title.text.trim(),
        instruction: _instruction.text.trim().isEmpty
            ? null
            : _instruction.text.trim(),
        durationSeconds: duration!,
        targetWaterGrams: parsePositiveDouble(_water.text),
        sortOrder: steps.isEmpty ? 0 : steps.last.sortOrder + 1,
        createdAt: now,
        updatedAt: now,
      ),
    );
    if (!mounted) return;
    setState(() {
      _error = null;
      _title.clear();
      _duration.clear();
      _water.clear();
      _instruction.clear();
    });
  }

  Future<void> _move(
    BrewLogController controller,
    TimerStep step,
    int delta,
  ) async {
    final steps = BrewTimerEngine.ordered(controller.timerSteps);
    final index = steps.indexWhere((s) => s.id == step.id);
    final swapIndex = index + delta;
    if (index < 0 || swapIndex < 0 || swapIndex >= steps.length) return;
    final other = steps[swapIndex];
    await controller.updateTimerStep(
      step.copyWith(sortOrder: other.sortOrder, updatedAt: DateTime.now()),
    );
    await controller.updateTimerStep(
      other.copyWith(sortOrder: step.sortOrder, updatedAt: DateTime.now()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = BrewLogScope.of(context);
    final steps = BrewTimerEngine.ordered(controller.timerSteps);
    return Scaffold(
      appBar: AppBar(title: const Text('Guided brew timer')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
        children: [
          LabSectionCard(
            title: 'Timer steps',
            icon: PhosphorIconsRegular.timer,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (steps.isEmpty)
                  const LabEmptyState(
                    icon: PhosphorIconsRegular.hourglassMedium,
                    title: 'No steps yet',
                    message:
                        'Add your bloom, pours, and drawdown as steps. '
                        'The guided mode then walks you through each one.',
                  )
                else ...[
                  Row(
                    children: [
                      Expanded(
                        child: LabMetric(
                          label: 'Steps',
                          value: steps.length.toDouble(),
                          decimals: 0,
                        ),
                      ),
                      Expanded(
                        child: LabMetric(
                          label: 'Total time',
                          value: BrewTimerEngine.totalSeconds(steps) / 60,
                          decimals: 1,
                          suffix: ' min',
                        ),
                      ),
                    ],
                  ),
                  const Divider(height: 28),
                  for (var i = 0; i < steps.length; i++)
                    LabRecordTile(
                      index: i,
                      icon: PhosphorIconsRegular.timer,
                      title:
                          '${i + 1}. ${steps[i].title} · ${BrewTimerEngine.formatClock(steps[i].durationSeconds)}',
                      subtitle: [
                        if (steps[i].targetWaterGrams != null)
                          'to ${steps[i].targetWaterGrams!.toStringAsFixed(0)}g water',
                        if (steps[i].instruction != null) steps[i].instruction!,
                        if (controller.methodById(steps[i].methodId) != null)
                          controller.methodById(steps[i].methodId)!.name,
                      ].join(' · '),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            tooltip: 'Move up',
                            icon: const PhosphorIcon(
                              PhosphorIconsRegular.caretUp,
                              size: 18,
                            ),
                            onPressed: () => _move(controller, steps[i], -1),
                          ),
                          IconButton(
                            tooltip: 'Move down',
                            icon: const PhosphorIcon(
                              PhosphorIconsRegular.caretDown,
                              size: 18,
                            ),
                            onPressed: () => _move(controller, steps[i], 1),
                          ),
                        ],
                      ),
                      onDelete: () => controller.deleteTimerStep(steps[i].id),
                    ),
                ],
                const SizedBox(height: 12),
                TextField(
                  controller: _title,
                  decoration: labInputDecoration(
                    'Step title',
                    hint: 'Bloom',
                    icon: PhosphorIconsRegular.notePencil,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _duration,
                        decoration: labInputDecoration(
                          'Duration',
                          hint: '0:45',
                          icon: PhosphorIconsRegular.clock,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextField(
                        controller: _water,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: labInputDecoration(
                          'Water target (optional)',
                          suffix: 'g',
                          icon: PhosphorIconsRegular.drop,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _instruction,
                  decoration: labInputDecoration(
                    'Instruction (optional)',
                    hint: 'Pour in slow spirals',
                  ),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<int?>(
                  initialValue: _methodId,
                  decoration: labInputDecoration(
                    'Method (optional)',
                    icon: PhosphorIconsRegular.coffee,
                  ),
                  items: [
                    const DropdownMenuItem<int?>(
                      value: null,
                      child: Text('Any method'),
                    ),
                    for (final method in controller.methods)
                      DropdownMenuItem<int?>(
                        value: method.id,
                        child: Text(method.name),
                      ),
                  ],
                  onChanged: (value) => setState(() => _methodId = value),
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
                  label: 'Add step',
                  onPressed: () => _addStep(controller),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
