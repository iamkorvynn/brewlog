import 'package:material_ui/material_ui.dart';

import '../../domain/logic/extraction_calculator.dart';
import '../../domain/models/lab_records.dart';
import '../../state/brewlog_controller.dart';
import '../../theme/brew_colors.dart';
import '../../widgets/lab/brew_control_chart.dart';
import '../../widgets/lab/lab_components.dart';
import '../../widgets/phosphor_shim.dart';

/// Extraction & yield calculator: enter dose, beverage yield and a
/// refractometer TDS reading to see extraction yield on the brew-control
/// chart, then save the reading against a bean.
class ExtractionScreen extends StatefulWidget {
  const ExtractionScreen({super.key});

  @override
  State<ExtractionScreen> createState() => _ExtractionScreenState();
}

class _ExtractionScreenState extends State<ExtractionScreen> {
  final _dose = TextEditingController();
  final _yield = TextEditingController();
  final _tds = TextEditingController();
  final _temp = TextEditingController();
  final _grind = TextEditingController();
  final _notes = TextEditingController();
  int? _beanId;
  String? _error;

  @override
  void dispose() {
    for (final c in [_dose, _yield, _tds, _temp, _grind, _notes]) {
      c.dispose();
    }
    super.dispose();
  }

  double? get _doseValue => parsePositiveDouble(_dose.text);
  double? get _yieldValue => parsePositiveDouble(_yield.text);
  double? get _tdsValue => parsePositiveDouble(_tds.text);

  double? get _ey {
    final d = _doseValue, y = _yieldValue, t = _tdsValue;
    if (d == null || y == null || t == null) return null;
    return ExtractionCalculator.extractionYieldPercent(
      doseGrams: d,
      yieldGrams: y,
      tdsPercent: t,
    );
  }

  Future<void> _save(BrewLogController controller) async {
    final error = ExtractionCalculator.validate(
      doseGrams: _doseValue,
      yieldGrams: _yieldValue,
      tdsPercent: _tdsValue,
    );
    if (error != null) {
      setState(() => _error = error);
      return;
    }
    final now = DateTime.now();
    await controller.addExtractionReading(
      ExtractionReading(
        id: 0,
        beanId: _beanId,
        measuredAt: now,
        doseGrams: _doseValue!,
        yieldGrams: _yieldValue!,
        tdsPercent: _tdsValue!,
        waterTempC: parseDoubleOrNull(_temp.text),
        grindSetting: _grind.text.trim().isEmpty ? null : _grind.text.trim(),
        notes: _notes.text.trim().isEmpty ? null : _notes.text.trim(),
        createdAt: now,
        updatedAt: now,
      ),
    );
    if (!mounted) return;
    setState(() => _error = null);
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Extraction reading saved')));
  }

  @override
  Widget build(BuildContext context) {
    final controller = BrewLogScope.of(context);
    final ey = _ey;
    final zone = (ey != null && _tdsValue != null)
        ? ExtractionCalculator.classify(eyPercent: ey, tdsPercent: _tdsValue!)
        : null;
    final points = <BrewControlPoint>[
      if (ey != null && _tdsValue != null)
        BrewControlPoint(eyPercent: ey, tdsPercent: _tdsValue!),
      for (final r in controller.extractionReadings)
        if (ExtractionCalculator.eyForReading(r) != null)
          BrewControlPoint(
            eyPercent: ExtractionCalculator.eyForReading(r)!,
            tdsPercent: r.tdsPercent,
          ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Extraction & yield')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
        children: [
          LabSectionCard(
            title: 'Brew control chart',
            icon: PhosphorIconsRegular.gauge,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                BrewControlChart(
                  points: points,
                  highlightIndex: ey != null ? 0 : null,
                ),
                const SizedBox(height: 8),
                Text(
                  'Extraction yield (x) vs strength TDS (y). Filter ideal: '
                  '18–22% EY at 1.15–1.45% TDS. Espresso readings ring at '
                  'the top edge.',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          LabSectionCard(
            title: 'New TDS reading',
            icon: PhosphorIconsRegular.flask,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _dose,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: labInputDecoration('Dose', suffix: 'g'),
                        onChanged: (_) => setState(() {}),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextField(
                        controller: _yield,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: labInputDecoration(
                          'Beverage yield',
                          suffix: 'g',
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
                      child: TextField(
                        controller: _tds,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: labInputDecoration(
                          'TDS',
                          suffix: '%',
                          hint: '1.35',
                        ),
                        onChanged: (_) => setState(() {}),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextField(
                        controller: _temp,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: labInputDecoration(
                          'Water temp (optional)',
                          suffix: '°C',
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _grind,
                  decoration: labInputDecoration(
                    'Grind setting (optional)',
                    icon: PhosphorIconsRegular.slidersHorizontal,
                  ),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<int?>(
                  initialValue: _beanId,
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
                      color: Theme.of(context).brightness == Brightness.dark
                          ? BrewColors.darkBerry
                          : BrewColors.berry,
                    ),
                  ),
                ],
                const SizedBox(height: 16),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 280),
                  child: ey == null
                      ? Text(
                          'Enter dose, yield and TDS to see extraction yield.',
                          key: const ValueKey('empty-ey'),
                          style: Theme.of(context).textTheme.bodyMedium,
                        )
                      : Column(
                          key: ValueKey(zone),
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: LabMetric(
                                    label: 'Extraction yield',
                                    value: ey,
                                    suffix: '%',
                                    icon: PhosphorIconsRegular.gauge,
                                  ),
                                ),
                                Expanded(
                                  child: LabMetric(
                                    label: 'Ratio',
                                    value: _yieldValue! / _doseValue!,
                                    decimals: 1,
                                    suffix: '',
                                    icon: PhosphorIconsRegular.scales,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              '${zone!.label} — '
                              '${ExtractionCalculator.advice(zone)}',
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ],
                        ),
                ),
                const SizedBox(height: 16),
                LabSaveButton(
                  label: 'Save reading',
                  onPressed: () => _save(controller),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          LabSectionCard(
            title: 'Reading history',
            icon: PhosphorIconsRegular.clockCounterClockwise,
            child: controller.extractionReadings.isEmpty
                ? const LabEmptyState(
                    icon: PhosphorIconsRegular.flask,
                    title: 'No readings yet',
                    message:
                        'Measure a brew with a refractometer and save the '
                        'TDS above. Your extraction trend will build here.',
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: LabMetric(
                              label: 'Average EY',
                              value:
                                  ExtractionCalculator.averageEy(
                                    controller.extractionReadings,
                                  ) ??
                                  0,
                              suffix: '%',
                            ),
                          ),
                          Expanded(
                            child: LabMetric(
                              label: 'In ideal box',
                              value:
                                  ExtractionCalculator.idealShare(
                                    controller.extractionReadings,
                                  ) *
                                  100,
                              decimals: 0,
                              suffix: '%',
                            ),
                          ),
                          Expanded(
                            child: LabMetric(
                              label: 'Readings',
                              value: controller.extractionReadings.length
                                  .toDouble(),
                              decimals: 0,
                            ),
                          ),
                        ],
                      ),
                      const Divider(height: 28),
                      for (
                        var i = 0;
                        i < controller.extractionReadings.length;
                        i++
                      )
                        _historyTile(context, controller, i),
                    ],
                  ),
          ),
        ],
      ),
    );
  }

  Widget _historyTile(
    BuildContext context,
    BrewLogController controller,
    int index,
  ) {
    final reading = controller.extractionReadings[index];
    final ey = ExtractionCalculator.eyForReading(reading);
    final bean = controller.beanById(reading.beanId);
    final zone = ey == null
        ? null
        : ExtractionCalculator.classify(
            eyPercent: ey,
            tdsPercent: reading.tdsPercent,
          );
    return LabRecordTile(
      index: index,
      icon: PhosphorIconsRegular.flask,
      title:
          '${ey?.toStringAsFixed(1) ?? '—'}% EY · ${reading.tdsPercent.toStringAsFixed(2)}% TDS',
      subtitle: [
        if (zone != null) zone.label,
        '${reading.doseGrams.toStringAsFixed(1)}g → ${reading.yieldGrams.toStringAsFixed(0)}g',
        if (bean != null) bean.name,
        labDateLabel(reading.measuredAt),
        if (reading.notes != null) reading.notes!,
      ].join(' · '),
      onDelete: () => controller.deleteExtractionReading(reading.id),
    );
  }
}
