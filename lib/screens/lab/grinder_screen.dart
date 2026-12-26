import 'package:material_ui/material_ui.dart';

import '../../domain/logic/grinder_log_analyzer.dart';
import '../../domain/models/brew_records.dart';
import '../../domain/models/equipment_type.dart';
import '../../domain/models/lab_records.dart';
import '../../state/brewlog_controller.dart';
import '../../theme/brew_colors.dart';
import '../../widgets/animated_primitives.dart';
import '../../widgets/lab/lab_components.dart';
import '../../widgets/phosphor_shim.dart';

/// Grinder settings log: track grind dial-in adjustments per bean, method,
/// and grinder, spot trends, and keep best-known settings at hand.
class GrinderScreen extends StatefulWidget {
  const GrinderScreen({super.key});

  @override
  State<GrinderScreen> createState() => _GrinderScreenState();
}

class _GrinderScreenState extends State<GrinderScreen> {
  final _label = TextEditingController();
  final _numericValue = TextEditingController();
  final _notes = TextEditingController();
  int? _beanId;
  int? _methodId;
  int? _equipmentId;
  bool _dialedIn = false;
  double? _rating;
  String? _error;

  @override
  void dispose() {
    for (final c in [_label, _numericValue, _notes]) {
      c.dispose();
    }
    super.dispose();
  }

  double? get _resolvedValue {
    final explicit = parseDoubleOrNull(_numericValue.text);
    if (explicit != null && explicit >= 0) return explicit;
    return GrinderLogAnalyzer.parseSettingValue(_label.text);
  }

  void _stepRating(double delta) {
    setState(() {
      final current = _rating ?? 3.0;
      _rating = (current + delta).clamp(1.0, 5.0);
    });
  }

  EquipmentItem? _equipmentById(BrewLogController controller, int? id) {
    if (id == null) return null;
    for (final item in controller.equipment) {
      if (item.id == id) return item;
    }
    return null;
  }

  List<EquipmentItem> _orderedEquipment(BrewLogController controller) {
    final items = [...controller.equipment];
    items.sort((a, b) {
      final aGrinder = a.type == EquipmentType.grinder;
      final bGrinder = b.type == EquipmentType.grinder;
      if (aGrinder != bGrinder) return aGrinder ? -1 : 1;
      return a.name.toLowerCase().compareTo(b.name.toLowerCase());
    });
    return items;
  }

  Future<void> _save(BrewLogController controller) async {
    final error = GrinderLogAnalyzer.validate(
      settingLabel: _label.text,
      rawSettingValue: _numericValue.text,
      rating: _rating,
    );
    if (error != null) {
      setState(() => _error = error);
      return;
    }
    final explicit = _numericValue.text.trim().isEmpty
        ? null
        : parseDoubleOrNull(_numericValue.text);
    final resolved =
        explicit ?? GrinderLogAnalyzer.parseSettingValue(_label.text);
    final now = DateTime.now();
    await controller.addGrinderSettingLog(
      GrinderSettingLog(
        id: 0,
        beanId: _beanId,
        methodId: _methodId,
        equipmentId: _equipmentId,
        settingLabel: _label.text.trim(),
        settingValue: resolved,
        dialedIn: _dialedIn,
        rating: _rating,
        notes: _notes.text.trim().isEmpty ? null : _notes.text.trim(),
        loggedAt: now,
        createdAt: now,
        updatedAt: now,
      ),
    );
    if (!mounted) return;
    setState(() {
      _label.clear();
      _numericValue.clear();
      _notes.clear();
      _dialedIn = false;
      _rating = null;
      _error = null;
    });
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Grinder setting saved')));
  }

  PhosphorIconData _trendIcon(GrindTrendDirection direction) {
    return switch (direction) {
      GrindTrendDirection.finer => PhosphorIconsRegular.trendDown,
      GrindTrendDirection.coarser => PhosphorIconsRegular.trendUp,
      GrindTrendDirection.steady => PhosphorIconsRegular.minus,
      GrindTrendDirection.insufficient => PhosphorIconsRegular.info,
    };
  }

  @override
  Widget build(BuildContext context) {
    final controller = BrewLogScope.of(context);
    final logs = controller.grinderSettingLogs;
    final avgRating = GrinderLogAnalyzer.averageRating(logs);
    final dialedShare = GrinderLogAnalyzer.dialedInShare(logs) * 100;
    final trendResult = GrinderLogAnalyzer.trend(
      logs,
      beanId: _beanId,
      methodId: _methodId,
      equipmentId: _equipmentId,
    );
    final selectedBean = controller.beanById(_beanId);
    final selectedMethod = controller.methodById(_methodId);
    final selectedEquipment = _equipmentById(controller, _equipmentId);
    final recommendation = GrinderLogAnalyzer.recommend(
      logs,
      beanId: _beanId,
      methodId: _methodId,
      equipmentId: _equipmentId,
      beanName: selectedBean?.name,
      methodName: selectedMethod?.name,
    );
    final equipmentItems = _orderedEquipment(controller);
    final ratingBuckets = GrinderLogAnalyzer.ratingByBucket(logs)
        .where((b) => b.averageRating != null)
        .toList(growable: false);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final parsed = _resolvedValue;

    return Scaffold(
      appBar: AppBar(title: const Text('Grinder settings')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
        children: [
          FadeSlideEntrance(
            child: LabSectionCard(
              title: 'Dial-in overview',
              icon: PhosphorIconsRegular.slidersHorizontal,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: LabMetric(
                          label: 'Logs',
                          value: logs.length.toDouble(),
                          decimals: 0,
                          icon: PhosphorIconsRegular.clockCounterClockwise,
                        ),
                      ),
                      Expanded(
                        child: LabMetric(
                          label: 'Dialed in',
                          value: dialedShare,
                          decimals: 0,
                          suffix: '%',
                          icon: PhosphorIconsRegular.checkCircle,
                        ),
                      ),
                      Expanded(
                        child: LabMetric(
                          label: 'Avg rating',
                          value: avgRating ?? 0,
                          decimals: 1,
                          suffix: '/5',
                          icon: PhosphorIconsRegular.star,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 260),
                    child: Container(
                      key: ValueKey(
                        '${trendResult.direction}-$_beanId-$_methodId-${logs.length}',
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
                            _trendIcon(trendResult.direction),
                            size: 18,
                            color: isDark
                                ? BrewColors.darkCaramel
                                : BrewColors.caramelDeep,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  trendResult.direction.label,
                                  style: Theme.of(context).textTheme.labelLarge,
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  recommendation,
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                              ],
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
            title: 'Log grinder setting',
            icon: PhosphorIconsRegular.notePencil,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextField(
                  controller: _label,
                  decoration: labInputDecoration(
                    'Setting label',
                    hint: '18.5 or 2+3 clicks',
                    icon: PhosphorIconsRegular.slidersHorizontal,
                  ),
                  onChanged: (_) => setState(() {}),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _numericValue,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: labInputDecoration(
                    'Numeric value (optional)',
                    hint: 'Auto-parsed from label',
                    icon: PhosphorIconsRegular.gauge,
                  ),
                  onChanged: (_) => setState(() {}),
                ),
                const SizedBox(height: 8),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 220),
                  child: parsed == null
                      ? Text(
                          'Tip: use a number (18.5) or rotations+clicks (2+3 clicks) to enable trends.',
                          key: const ValueKey('no-parsed'),
                          style: Theme.of(context).textTheme.bodySmall,
                        )
                      : Text(
                          'Numeric position: ${parsed == parsed.roundToDouble() ? parsed.toStringAsFixed(0) : parsed.toStringAsFixed(2)}',
                          key: ValueKey('parsed-$parsed'),
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(
                                color: isDark
                                    ? BrewColors.darkCaramel
                                    : BrewColors.caramelDeep,
                              ),
                        ),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<int?>(
                  initialValue: selectedBean == null ? null : _beanId,
                  decoration: labInputDecoration(
                    'Bean (optional)',
                    icon: PhosphorIconsRegular.coffeeBean,
                  ),
                  items: [
                    const DropdownMenuItem<int?>(
                      value: null,
                      child: Text('No bean linked'),
                    ),
                    for (final bean in controller.beans)
                      DropdownMenuItem<int?>(
                        value: bean.id,
                        child: Text(bean.name),
                      ),
                  ],
                  onChanged: (value) => setState(() => _beanId = value),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<int?>(
                  initialValue: selectedMethod == null ? null : _methodId,
                  decoration: labInputDecoration(
                    'Method (optional)',
                    icon: PhosphorIconsRegular.coffee,
                  ),
                  items: [
                    const DropdownMenuItem<int?>(
                      value: null,
                      child: Text('No method linked'),
                    ),
                    for (final method in controller.methods)
                      DropdownMenuItem<int?>(
                        value: method.id,
                        child: Text(method.name),
                      ),
                  ],
                  onChanged: (value) => setState(() => _methodId = value),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<int?>(
                  initialValue: selectedEquipment == null ? null : _equipmentId,
                  decoration: labInputDecoration(
                    'Grinder / equipment (optional)',
                    icon: PhosphorIconsRegular.wrench,
                  ),
                  items: [
                    const DropdownMenuItem<int?>(
                      value: null,
                      child: Text('No equipment linked'),
                    ),
                    for (final item in equipmentItems)
                      DropdownMenuItem<int?>(
                        value: item.id,
                        child: Text(
                          item.type == EquipmentType.grinder
                              ? item.name
                              : '${item.name} (${item.type.label})',
                        ),
                      ),
                  ],
                  onChanged: (value) => setState(() => _equipmentId = value),
                ),
                const SizedBox(height: 8),
                Material(
                  type: MaterialType.transparency,
                  child: SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    value: _dialedIn,
                    onChanged: (value) => setState(() => _dialedIn = value),
                    secondary: const PhosphorIcon(
                      PhosphorIconsRegular.checkCircle,
                      size: 20,
                    ),
                    title: const Text('Dialed in'),
                    subtitle: const Text(
                      'Prefer this setting in recommendations',
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const PhosphorIcon(PhosphorIconsRegular.star, size: 18),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        _rating == null
                            ? 'Rating (optional): unrated'
                            : 'Rating: ${_rating!.toStringAsFixed(1)} / 5',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                    if (_rating != null)
                      IconButton(
                        tooltip: 'Clear rating',
                        icon: const PhosphorIcon(
                          PhosphorIconsRegular.x,
                          size: 17,
                        ),
                        onPressed: () => setState(() => _rating = null),
                      ),
                  ],
                ),
                Row(
                  children: [
                    IconButton(
                      tooltip: 'Decrease rating',
                      icon: const PhosphorIcon(
                        PhosphorIconsRegular.minus,
                        size: 18,
                      ),
                      onPressed: () => _stepRating(-0.5),
                    ),
                    Expanded(
                      child: Slider(
                        value: _rating ?? 3.0,
                        min: 1.0,
                        max: 5.0,
                        divisions: 8,
                        label: (_rating ?? 3.0).toStringAsFixed(1),
                        onChanged: (value) => setState(() => _rating = value),
                      ),
                    ),
                    IconButton(
                      tooltip: 'Increase rating',
                      icon: const PhosphorIcon(
                        PhosphorIconsRegular.plus,
                        size: 18,
                      ),
                      onPressed: () => _stepRating(0.5),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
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
                  label: 'Save setting',
                  onPressed: () => _save(controller),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _bestSettingsCard(context, controller, logs),
          if (ratingBuckets.isNotEmpty) ...[
            const SizedBox(height: 16),
            _ratingBucketsCard(context, ratingBuckets),
          ],
          const SizedBox(height: 16),
          _historyCard(context, controller, logs),
        ],
      ),
    );
  }

  Widget _bestSettingsCard(
    BuildContext context,
    BrewLogController controller,
    List<GrinderSettingLog> logs,
  ) {
    final groups = GrinderLogAnalyzer.bestSettingsByBeanAndMethod(logs);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return LabSectionCard(
      title: 'Best settings by bean',
      icon: PhosphorIconsRegular.trophy,
      child: groups.isEmpty
          ? const LabEmptyState(
              icon: PhosphorIconsRegular.coffeeBean,
              title: 'No best settings yet',
              message:
                  'Link a log to a bean or method to track your highest-rated '
                  'and dialed-in grind settings here.',
            )
          : Column(
              children: [
                for (var i = 0; i < groups.length; i++)
                  _bestGroupTile(context, controller, groups[i], i, isDark),
              ],
            ),
    );
  }

  Widget _bestGroupTile(
    BuildContext context,
    BrewLogController controller,
    GrinderGroupBest group,
    int index,
    bool isDark,
  ) {
    final bean = controller.beanById(group.beanId);
    final method = controller.methodById(group.methodId);
    final best = group.best;
    final scopeParts = [
      if (bean != null) bean.name,
      if (method != null) method.name,
    ];
    final scopeText = scopeParts.isEmpty
        ? 'Deleted bean/method'
        : scopeParts.join(' · ');
    final details = [
      if (best.rating != null) '${best.rating!.toStringAsFixed(1)}/5',
      '${group.count} ${group.count == 1 ? 'log' : 'logs'}',
      labDateLabel(best.loggedAt),
    ];
    return LabRecordTile(
      index: index,
      icon: best.dialedIn
          ? PhosphorIconsRegular.checkCircle
          : PhosphorIconsRegular.trophy,
      title: '$scopeText — ${best.settingLabel}',
      subtitle: details.join(' · '),
      trailing: best.dialedIn
          ? Chip(
              label: const Text('Dialed in'),
              visualDensity: VisualDensity.compact,
              backgroundColor: isDark
                  ? BrewColors.darkSageSoft
                  : BrewColors.sageSoft,
              labelStyle: TextStyle(
                color: isDark ? BrewColors.darkSage : BrewColors.sageDeep,
                fontWeight: FontWeight.w600,
              ),
            )
          : null,
    );
  }

  Widget _ratingBucketsCard(BuildContext context, List<SettingBucket> buckets) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return LabSectionCard(
      title: 'Average rating by setting',
      icon: PhosphorIconsRegular.chartBar,
      child: Column(
        children: [
          for (final bucket in buckets)
            LabBar(
              label:
                  '${bucket.label} (${bucket.count} ${bucket.count == 1 ? 'log' : 'logs'})',
              fraction: (bucket.averageRating ?? 0) / 5.0,
              valueLabel: '${bucket.averageRating!.toStringAsFixed(1)}/5',
              color: bucket.dialedInCount > 0
                  ? (isDark ? BrewColors.darkSage : BrewColors.sage)
                  : (isDark ? BrewColors.darkCaramel : BrewColors.caramel),
            ),
        ],
      ),
    );
  }

  Widget _historyCard(
    BuildContext context,
    BrewLogController controller,
    List<GrinderSettingLog> logs,
  ) {
    return LabSectionCard(
      title: 'Setting history',
      icon: PhosphorIconsRegular.clockCounterClockwise,
      child: logs.isEmpty
          ? const LabEmptyState(
              icon: PhosphorIconsRegular.slidersHorizontal,
              title: 'No grinder logs yet',
              message:
                  'Log a grind setting above after a brew. Your best settings, '
                  'trends, and dial-in history will appear here.',
            )
          : Column(
              children: [
                for (var i = 0; i < logs.length; i++)
                  _historyTile(context, controller, logs[i], i),
              ],
            ),
    );
  }

  Widget _historyTile(
    BuildContext context,
    BrewLogController controller,
    GrinderSettingLog log,
    int index,
  ) {
    final bean = controller.beanById(log.beanId);
    final method = controller.methodById(log.methodId);
    final gear = _equipmentById(controller, log.equipmentId);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final subtitleParts = [
      if (log.rating != null) '${log.rating!.toStringAsFixed(1)}/5',
      if (log.dialedIn) 'Dialed in',
      if (bean != null) bean.name,
      if (method != null) method.name,
      if (gear != null) gear.name,
      labDateLabel(log.loggedAt),
      if (log.notes != null) log.notes!,
    ];
    return LabRecordTile(
      index: index,
      icon: log.dialedIn
          ? PhosphorIconsRegular.checkCircle
          : PhosphorIconsRegular.slidersHorizontal,
      title: log.settingLabel,
      subtitle: subtitleParts.join(' · '),
      trailing: IconButton(
        tooltip: log.dialedIn ? 'Unmark dialed in' : 'Mark dialed in',
        icon: PhosphorIcon(
          PhosphorIconsRegular.checkCircle,
          size: 19,
          color: log.dialedIn
              ? (isDark ? BrewColors.darkSage : BrewColors.sageDeep)
              : null,
        ),
        onPressed: () => controller.updateGrinderSettingLog(
          log.copyWith(dialedIn: !log.dialedIn, updatedAt: DateTime.now()),
        ),
      ),
      onDelete: () => controller.deleteGrinderSettingLog(log.id),
    );
  }
}
