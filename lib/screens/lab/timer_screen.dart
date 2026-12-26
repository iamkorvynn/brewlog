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

  void _toggleRun(List<TimerStep> steps) {
    if (_running) {
      _ticker?.cancel();
      setState(() => _running = false);
      return;
    }
    if (steps.isEmpty) return;
    if (BrewTimerEngine.isFinished(steps, _elapsed)) {
      setState(() {
        _elapsed = 0;
        _pendingLaps.clear();
      });
    }
    setState(() => _running = true);
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      setState(() => _elapsed++);
      if (BrewTimerEngine.isFinished(steps, _elapsed)) {
        _ticker?.cancel();
        setState(() => _running = false);
      }
    });
  }

  void _reset() {
    _ticker?.cancel();
    setState(() {
      _running = false;
      _elapsed = 0;
      _pendingLaps.clear();
    });
  }

  void _lap(List<TimerStep> steps) {
    if (_elapsed <= 0) return;
    final index = BrewTimerEngine.activeStepIndex(steps, _elapsed);
    final title = (index >= 0 && index < steps.length)
        ? steps[index].title
        : 'Finish';
    final split = BrewTimerEngine.lapSplit(_elapsed, [
      for (final lap in _pendingLaps) lap.total,
    ]);
    setState(
      () => _pendingLaps.add((stepTitle: title, split: split, total: _elapsed)),
    );
  }

  Future<void> _saveLaps(BrewLogController controller) async {
    if (_pendingLaps.isEmpty) return;
    final now = DateTime.now();
    final label =
        'Brew ${labDateLabel(now)} ${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}';
    for (final lap in _pendingLaps) {
      await controller.addTimerLap(
        TimerLap(
          id: 0,
          sessionLabel: label,
          stepTitle: lap.stepTitle,
          splitSeconds: lap.split,
          totalSeconds: lap.total,
          recordedAt: now,
          createdAt: now,
        ),
      );
    }
    if (!mounted) return;
    setState(() => _pendingLaps.clear());
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Lap splits saved')));
  }

  Widget _guidedMode(
    BuildContext context,
    BrewLogController controller,
    List<TimerStep> steps,
  ) {
    final index = BrewTimerEngine.activeStepIndex(steps, _elapsed);
    final finished = BrewTimerEngine.isFinished(steps, _elapsed);
    final active = (index >= 0 && index < steps.length) ? steps[index] : null;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return LabSectionCard(
      title: 'Guided mode',
      icon: PhosphorIconsRegular.skipForward,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: SizedBox(
              width: 168,
              height: 168,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  CircularProgressIndicator(
                    value: BrewTimerEngine.progress(steps, _elapsed),
                    strokeWidth: 10,
                    backgroundColor: Theme.of(context)
                        .colorScheme
                        .surfaceContainerHighest,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      finished ? BrewColors.sage : BrewColors.caramel,
                    ),
                  ),
                  Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          BrewTimerEngine.formatClock(_elapsed),
                          style: Theme.of(context).textTheme.displaySmall,
                        ),
                        Text(
                          finished
                              ? 'Done'
                              : active == null
                              ? 'Ready'
                              : '${BrewTimerEngine.formatClock(BrewTimerEngine.secondsLeftInStep(steps, _elapsed))} left',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: Text(
              finished
                  ? 'Brew complete — enjoy.'
                  : active == null
                  ? 'Press start when the kettle is ready.'
                  : 'Step ${index + 1}/${steps.length}: ${active.title}'
                        '${active.instruction != null ? ' — ${active.instruction}' : ''}'
                        '${active.targetWaterGrams != null ? ' · to ${active.targetWaterGrams!.toStringAsFixed(0)}g' : ''}',
              key: ValueKey(active?.id ?? (finished ? -2 : -1)),
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: BouncyPress(
                  onTap: steps.isEmpty ? null : () => _toggleRun(steps),
                  child: FilledButton.icon(
                    onPressed: steps.isEmpty ? null : () => _toggleRun(steps),
                    icon: PhosphorIcon(
                      _running
                          ? PhosphorIconsRegular.hourglassMedium
                          : PhosphorIconsRegular.skipForward,
                      size: 18,
                    ),
                    label: Text(
                      _running ? 'Pause' : (finished ? 'Restart' : 'Start'),
                    ),
                    style: FilledButton.styleFrom(
                      minimumSize: const Size.fromHeight(50),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _elapsed > 0 ? () => _lap(steps) : null,
                  icon: const PhosphorIcon(
                    PhosphorIconsRegular.clock,
                    size: 18,
                  ),
                  label: const Text('Lap'),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(50),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              IconButton(
                tooltip: 'Reset timer',
                onPressed: _reset,
                icon: const PhosphorIcon(
                  PhosphorIconsRegular.arrowCounterClockwise,
                ),
              ),
            ],
          ),
          if (_pendingLaps.isNotEmpty) ...[
            const Divider(height: 28),
            for (var i = 0; i < _pendingLaps.length; i++)
              LabRecordTile(
                index: i,
                icon: PhosphorIconsRegular.clock,
                title:
                    '${_pendingLaps[i].stepTitle} · split ${BrewTimerEngine.formatClock(_pendingLaps[i].split)}',
                subtitle:
                    'total ${BrewTimerEngine.formatClock(_pendingLaps[i].total)}',
              ),
            const SizedBox(height: 10),
            LabSaveButton(
              label: 'Save lap splits',
              icon: PhosphorIconsBold.check,
              onPressed: () => _saveLaps(controller),
            ),
          ],
          if (isDark) const SizedBox.shrink(),
        ],
      ),
    );
  }

  Widget _lapHistory(BuildContext context, BrewLogController controller) {
    final sessions = BrewTimerEngine.lapsBySession(controller.timerLaps);
    final stats = BrewTimerEngine.splitStats(controller.timerLaps);
    return LabSectionCard(
      title: 'Lap history',
      icon: PhosphorIconsRegular.clockCounterClockwise,
      child: controller.timerLaps.isEmpty
          ? const LabEmptyState(
              icon: PhosphorIconsRegular.clock,
              title: 'No laps saved',
              message:
                  'Run the guided timer and press Lap at each pour. '
                  'Saved splits show how repeatable your pours are.',
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (stats != null)
                  Row(
                    children: [
                      Expanded(
                        child: LabMetric(
                          label: 'Fastest split',
                          value: stats.fastest.toDouble(),
                          decimals: 0,
                          suffix: 's',
                        ),
                      ),
                      Expanded(
                        child: LabMetric(
                          label: 'Average split',
                          value: stats.average,
                          decimals: 0,
                          suffix: 's',
                        ),
                      ),
                      Expanded(
                        child: LabMetric(
                          label: 'Slowest split',
                          value: stats.slowest.toDouble(),
                          decimals: 0,
                          suffix: 's',
                        ),
                      ),
                    ],
                  ),
                const Divider(height: 28),
                for (final session in sessions.entries) ...[
                  EyebrowLabel(session.key),
                  for (var i = 0; i < session.value.length; i++)
                    LabRecordTile(
                      index: i,
                      icon: PhosphorIconsRegular.clock,
                      title:
                          '${session.value[i].stepTitle} · split ${BrewTimerEngine.formatClock(session.value[i].splitSeconds)}',
                      subtitle:
                          'total ${BrewTimerEngine.formatClock(session.value[i].totalSeconds)}',
                      onDelete: () =>
                          controller.deleteTimerLap(session.value[i].id),
                    ),
                  const SizedBox(height: 8),
                ],
              ],
            ),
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
          const SizedBox(height: 16),
          _guidedMode(context, controller, steps),
          const SizedBox(height: 16),
          _lapHistory(context, controller),
        ],
      ),
    );
  }
}
