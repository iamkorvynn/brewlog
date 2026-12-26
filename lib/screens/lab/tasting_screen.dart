import 'package:material_ui/material_ui.dart';

import '../../domain/logic/flavour_lexicon.dart';
import '../../domain/models/lab_records.dart';
import '../../state/brewlog_controller.dart';
import '../../theme/brew_colors.dart';
import '../../widgets/lab/lab_components.dart';
import '../../widgets/lab/tasting_wheel.dart';
import '../../widgets/phosphor_shim.dart';

/// Tasting wheel & flavour lexicon screen: explore category shares, log
/// tasted descriptors with intensity against a bean, review palate trends,
/// and manage entry history.
class TastingScreen extends StatefulWidget {
  const TastingScreen({super.key});

  @override
  State<TastingScreen> createState() => _TastingScreenState();
}

class _TastingScreenState extends State<TastingScreen> {
  String _category = FlavourLexicon.categories.first.name;
  String? _descriptor;
  double _intensity = 3.0;
  int? _beanId;
  final _notes = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _notes.dispose();
    super.dispose();
  }

  Future<void> _save(BrewLogController controller) async {
    final descriptor = _descriptor ?? '';
    final error = FlavourLexicon.validate(
      category: _category,
      descriptor: descriptor,
      intensity: _intensity,
    );
    if (error != null) {
      setState(() => _error = error);
      return;
    }
    final now = DateTime.now();
    await controller.addFlavourEntry(
      FlavourEntry(
        id: 0,
        beanId: _beanId,
        category: _category,
        descriptor: descriptor,
        intensity: _intensity,
        notes: _notes.text.trim().isEmpty ? null : _notes.text.trim(),
        tastedAt: now,
        createdAt: now,
        updatedAt: now,
      ),
    );
    if (!mounted) return;
    setState(() {
      _descriptor = null;
      _intensity = 3.0;
      _notes.clear();
      _error = null;
    });
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Flavour entry saved')));
  }

  @override
  Widget build(BuildContext context) {
    final controller = BrewLogScope.of(context);
    final summary = FlavourLexicon.analyzePalate(
      entries: controller.flavourEntries,
      brews: controller.brews,
    );
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final palette = isDark
        ? BrewColors.darkChartSeries
        : BrewColors.chartSeries;
    final descriptors = FlavourLexicon.descriptorsFor(_category);

    return Scaffold(
      appBar: AppBar(title: const Text('Tasting wheel')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
        children: [
          LabSectionCard(
            title: 'Your tasting wheel',
            icon: PhosphorIconsRegular.sparkle,
            child: summary.isEmpty
                ? const LabEmptyState(
                    icon: PhosphorIconsRegular.sparkle,
                    title: 'No flavour notes yet',
                    message:
                        'Log a descriptor below or add flavour tags to a brew '
                        'to build your personal tasting wheel.',
                  )
                : _wheelOverview(context, summary, palette),
          ),
          const SizedBox(height: 16),
          LabSectionCard(
            title: 'Log a flavour note',
            icon: PhosphorIconsRegular.tag,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Category',
                  style: Theme.of(context).textTheme.labelMedium,
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final cat in FlavourLexicon.categories)
                      ChoiceChip(
                        label: Text(cat.name),
                        selected: _category == cat.name,
                        onSelected: (_) {
                          setState(() {
                            _category = cat.name;
                            _descriptor = null;
                            _error = null;
                          });
                        },
                      ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  'Descriptor',
                  style: Theme.of(context).textTheme.labelMedium,
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final desc in descriptors)
                      ChoiceChip(
                        label: Text(desc),
                        selected: _descriptor == desc,
                        onSelected: (selected) {
                          setState(() {
                            _descriptor = selected ? desc : null;
                            _error = null;
                          });
                        },
                      ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Text(
                      'Intensity',
                      style: Theme.of(context).textTheme.labelMedium,
                    ),
                    const Spacer(),
                    Text(
                      '${_intensity.toStringAsFixed(1)} / 5',
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                  ],
                ),
                Slider(
                  value: _intensity,
                  min: 0,
                  max: 5,
                  divisions: 10,
                  label: _intensity.toStringAsFixed(1),
                  onChanged: (v) => setState(() => _intensity = v),
                ),
                const SizedBox(height: 8),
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
                      color: isDark ? BrewColors.darkBerry : BrewColors.berry,
                    ),
                  ),
                ],
                const SizedBox(height: 16),
                LabSaveButton(
                  label: 'Save entry',
                  onPressed: () => _save(controller),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          LabSectionCard(
            title: 'Palate trends',
            icon: PhosphorIconsRegular.trendUp,
            child: summary.isEmpty
                ? const LabEmptyState(
                    icon: PhosphorIconsRegular.trendUp,
                    title: 'No palate trends yet',
                    message:
                        'Top descriptors, recent shifts, and notes linked to '
                        'high-rated brews will appear here as you log.',
                  )
                : _trendsSection(context, summary),
          ),
          const SizedBox(height: 16),
          LabSectionCard(
            title: 'Entry history',
            icon: PhosphorIconsRegular.clockCounterClockwise,
            child: controller.flavourEntries.isEmpty
                ? const LabEmptyState(
                    icon: PhosphorIconsRegular.tag,
                    title: 'No entries saved',
                    message:
                        'Pick a category and descriptor above to save your '
                        'first tasting entry.',
                  )
                : Column(
                    children: [
                      for (
                        var i = 0;
                        i < controller.flavourEntries.length;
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

  Widget _trendsSection(BuildContext context, PalateSummary summary) {
    final trend = summary.recentTrend;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (trend != null) ...[
          Row(
            children: [
              Expanded(
                child: LabMetric(
                  label: 'Recent intensity',
                  value: trend.recentAverageIntensity,
                  decimals: 1,
                  suffix: ' / 5',
                  icon: PhosphorIconsRegular.trendUp,
                ),
              ),
              Expanded(
                child: LabMetric(
                  label: 'Observations',
                  value: summary.totalObservations.toDouble(),
                  decimals: 0,
                  icon: PhosphorIconsRegular.sparkle,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            '${trend.directionLabel} · Recent top: '
            '${trend.recentTopCategory ?? '—'}'
            '${trend.earlierTopCategory != null ? ' (was ${trend.earlierTopCategory})' : ''}',
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const Divider(height: 24),
        ],
        if (summary.topDescriptors.isNotEmpty) ...[
          Text(
            'Top descriptors',
            style: Theme.of(context).textTheme.labelMedium,
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final d in summary.topDescriptors)
                Chip(
                  label: Text('${d.descriptor} (${d.count})'),
                  visualDensity: VisualDensity.compact,
                ),
            ],
          ),
        ],
        if (summary.highRatingAssociations.isNotEmpty) ...[
          const SizedBox(height: 16),
          Text(
            'High-rating associations (4.0+ stars)',
            style: Theme.of(context).textTheme.labelMedium,
          ),
          const SizedBox(height: 8),
          for (final a in summary.highRatingAssociations)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      '${a.descriptor} · ${a.category}',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
                  Text(
                    '${a.averageRating.toStringAsFixed(1)}★ (${a.count})',
                    style: Theme.of(context).textTheme.labelMedium,
                  ),
                ],
              ),
            ),
        ],
      ],
    );
  }

  Widget _historyTile(
    BuildContext context,
    BrewLogController controller,
    int index,
  ) {
    final entry = controller.flavourEntries[index];
    final bean = controller.beanById(entry.beanId);
    return LabRecordTile(
      index: index,
      icon: PhosphorIconsRegular.sparkle,
      title: '${entry.descriptor} · ${entry.category}',
      subtitle: [
        'Intensity ${entry.intensity.toStringAsFixed(1)}/5',
        if (bean != null) bean.name,
        labDateLabel(entry.tastedAt),
        if (entry.notes != null) entry.notes!,
      ].join(' · '),
      onDelete: () => controller.deleteFlavourEntry(entry.id),
    );
  }

  Widget _wheelOverview(
    BuildContext context,
    PalateSummary summary,
    List<Color> palette,
  ) {
    final sorted = summary.categoryShares.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    return Column(
      children: [
        Center(
          child: TastingWheel(
            categoryShares: summary.categoryShares,
            size: 200,
          ),
        ),
        const SizedBox(height: 16),
        for (var i = 0; i < sorted.length; i++) ...[
          LabBar(
            label: sorted[i].key,
            value: sorted[i].value,
            valueLabel: '${(sorted[i].value * 100).round()}%',
            color: palette[i % palette.length],
          ),
          if (i < sorted.length - 1) const SizedBox(height: 10),
        ],
      ],
    );
  }
}
