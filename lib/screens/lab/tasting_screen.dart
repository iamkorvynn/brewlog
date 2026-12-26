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
        ],
      ),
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
