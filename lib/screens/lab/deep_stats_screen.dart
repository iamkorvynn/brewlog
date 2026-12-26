import 'package:material_ui/material_ui.dart';

import '../../domain/logic/brew_correlations.dart';
import '../../state/brewlog_controller.dart';
import '../../theme/brew_colors.dart';
import '../../widgets/lab/lab_components.dart';
import '../../widgets/lab/scatter_chart.dart';
import '../../widgets/phosphor_shim.dart';

/// Deep stats: how rating moves with ratio, temperature, grind, time,
/// and dose — Pearson/Spearman correlations, scatter plots, terciles.
/// Correlation is not causation; small samples are flagged honestly.
class DeepStatsScreen extends StatefulWidget {
  const DeepStatsScreen({super.key});

  @override
  State<DeepStatsScreen> createState() => _DeepStatsScreenState();
}

class _DeepStatsScreenState extends State<DeepStatsScreen> {
  String? _selectedVariable;

  @override
  Widget build(BuildContext context) {
    final controller = BrewLogScope.of(context);
    final results = BrewCorrelations.analyze(controller.brews);
    final ratedCount = controller.brews.where((b) => b.rating != null).length;
    final selected =
        results.where((r) => r.variable == _selectedVariable).firstOrNull ??
        (results.isEmpty ? null : results.first);
    final terciles = selected == null
        ? (low: null, mid: null, high: null)
        : BrewCorrelations.tercileMeans(selected.points);

    return Scaffold(
      appBar: AppBar(title: const Text('Deep stats')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
        children: [
          LabSectionCard(
            title: 'Rating correlations',
            icon: PhosphorIconsRegular.chartLineUp,
            child: ratedCount < 3
                ? const LabEmptyState(
                    icon: PhosphorIconsRegular.chartLineUp,
                    title: 'Rate a few brews first',
                    message:
                        'Correlations need at least 3 rated brews — '
                        '10+ before they mean much. Rate cups as you log '
                        'them and patterns will appear here.',
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: LabMetric(
                              label: 'Rated brews',
                              value: ratedCount.toDouble(),
                              decimals: 0,
                            ),
                          ),
                          Expanded(
                            child: LabMetric(
                              label: 'Strongest |r|',
                              value: results.first.pearson?.abs() ?? 0,
                              decimals: 2,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Correlation is not causation — beans, freshness, '
                        'and mood all confound. Use this to pick the next '
                        'experiment, not as proof.',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      const Divider(height: 28),
                      for (final result in results)
                        _correlationRow(context, result, selected),
                    ],
                  ),
          ),
          if (selected != null && ratedCount >= 3) ...[
            const SizedBox(height: 16),
            LabSectionCard(
              title: 'Rating vs ${selected.variable}',
              icon: PhosphorIconsRegular.chartBar,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ScatterChart(
                    points: selected.points,
                    xLabel: selected.variable,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Pearson r ${selected.pearson?.toStringAsFixed(2) ?? '—'} '
                    '(${selected.strengthLabel}, ${selected.directionLabel}) · '
                    'Spearman ${selected.spearman?.toStringAsFixed(2) ?? '—'} · '
                    'n=${selected.sampleSize}'
                    '${selected.sampleSize < 10 ? ' — small sample, treat gently' : ''}',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  if (terciles.low != null) ...[
                    const SizedBox(height: 12),
                    LabBar(
                      label: 'Lowest third avg rating',
                      fraction: terciles.low! / 5,
                      valueLabel: terciles.low!.toStringAsFixed(1),
                      color: BrewColors.berry,
                    ),
                    LabBar(
                      label: 'Middle third avg rating',
                      fraction: terciles.mid! / 5,
                      valueLabel: terciles.mid!.toStringAsFixed(1),
                    ),
                    LabBar(
                      label: 'Highest third avg rating',
                      fraction: terciles.high! / 5,
                      valueLabel: terciles.high!.toStringAsFixed(1),
                      color: BrewColors.sage,
                    ),
                  ],
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _correlationRow(
    BuildContext context,
    CorrelationResult result,
    CorrelationResult? selected,
  ) {
    final isSelected = selected?.variable == result.variable;
    return LabRecordTile(
      icon: PhosphorIconsRegular.chartLineUp,
      title: result.variable,
      subtitle:
          'r ${result.pearson?.toStringAsFixed(2) ?? '—'} · ${result.strengthLabel} · '
          '${result.directionLabel} · n=${result.sampleSize}',
      trailing: isSelected
          ? const PhosphorIcon(PhosphorIconsRegular.checkCircle)
          : const PhosphorIcon(PhosphorIconsRegular.caretRight),
      onTap: () => setState(() => _selectedVariable = result.variable),
    );
  }
}
