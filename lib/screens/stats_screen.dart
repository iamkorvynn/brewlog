import 'package:material_ui/material_ui.dart';

import '../domain/logic/unit_converter.dart';
import '../state/brewlog_controller.dart';
import '../theme/brew_colors.dart';
import '../theme/brew_theme.dart';
import '../widgets/animated_primitives.dart';
import '../widgets/brew_charts.dart';
import '../widgets/brew_components.dart';
import '../widgets/brew_illustrations.dart';
import '../widgets/phosphor_shim.dart';
import 'add_edit_brew_screen.dart';
import 'lab/cost_screen.dart';
import 'lab/deep_stats_screen.dart';

/// Analytics screen featuring animated brews-per-method bars, rating
/// comparisons by method and bean, weekly/monthly consumption chart, streaks,
/// and top flavour tags.
class StatsScreen extends StatefulWidget {
  const StatsScreen({super.key});

  @override
  State<StatsScreen> createState() => _StatsScreenState();
}

class _StatsScreenState extends State<StatsScreen> {
  bool _showMonthly = false;

  @override
  Widget build(BuildContext context) {
    final controller = BrewLogScope.of(context);
    final prefs = controller.preferences;
    final stats = controller.stats();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    if (stats.totalBrews == 0) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Stats'),
          actions: [
            IconButton(
              tooltip: 'Deep stats correlations',
              icon: const PhosphorIcon(PhosphorIconsRegular.chartLineUp),
              onPressed: () => Navigator.of(context).push(
                BrewPageRoute<void>(builder: (_) => const DeepStatsScreen()),
              ),
            ),
          ],
        ),
        body: EmptyStateView(
          illustration: BrewIllustrationKind.stats,
          title: 'No stats yet',
          message: 'Log a few brews to unlock consumption trends, brew streaks, and method rating comparisons.',
          actionLabel: 'Log your first brew',
          onAction: () => Navigator.of(context).push(
            BrewPageRoute<void>(
              builder: (_) => const AddEditBrewScreen(),
              slideFromBottom: true,
            ),
          ),
        ),
      );
    }

    final methodRatingEntries = stats.methodStats
        .where((m) => m.avgRating != null)
        .map(
          (m) => (
            label: m.methodName,
            avgRating: m.avgRating!,
            count: m.brewCount,
          ),
        )
        .toList();

    final beanRatingEntries = stats.beanStats
        .where((b) => b.avgRating != null)
        .map(
          (b) =>
              (label: b.beanName, avgRating: b.avgRating!, count: b.brewCount),
        )
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Stats'),
        actions: [
          IconButton(
            tooltip: 'Cost per cup',
            onPressed: () => Navigator.of(context)
                .push(BrewPageRoute<void>(builder: (_) => const CostScreen())),
            icon: const PhosphorIcon(PhosphorIconsRegular.currencyDollar),
          ),
          IconButton(
            tooltip: 'Deep stats correlations',
            icon: const PhosphorIcon(PhosphorIconsRegular.chartLineUp),
            onPressed: () => Navigator.of(context).push(
              BrewPageRoute<void>(builder: (_) => const DeepStatsScreen()),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          BrewTheme.screenPadding,
          8,
          BrewTheme.screenPadding,
          48,
        ),
        children: [
          FadeSlideEntrance(
            child: Row(
              children: [
                Expanded(
                  child: StatTile(
                    label: 'Current streak',
                    icon: PhosphorIconsFill.fire,
                    valueWidget: AnimatedCounter(
                      value: stats.currentStreakDays,
                      suffix: 'd',
                      style: Theme.of(context).textTheme.displayMedium,
                    ),
                    subtitle: 'Best ${stats.longestStreakDays}d',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: StatTile(
                    label: 'Total brews',
                    icon: PhosphorIconsDuotone.trophy,
                    accentColor: isDark ? BrewColors.darkSage : BrewColors.sage,
                    valueWidget: AnimatedCounter(
                      value: stats.totalBrews,
                      style: Theme.of(context).textTheme.displayMedium,
                    ),
                    subtitle: stats.overallAvgRating == null
                        ? 'Unrated'
                        : 'Avg ${stats.overallAvgRating!.toStringAsFixed(1)} / 5',
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          FadeSlideEntrance(
            delay: const Duration(milliseconds: 50),
            child: Row(
              children: [
                Expanded(
                  child: StatTile(
                    label: 'This week',
                    valueWidget: Text(
                      UnitConverter.formatWeight(
                        stats.gramsThisWeek,
                        prefs.weightUnit,
                        compact: true,
                      ),
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    subtitle: '${stats.brewsThisWeek} brews',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: StatTile(
                    label: 'This month',
                    valueWidget: Text(
                      UnitConverter.formatWeight(
                        stats.gramsThisMonth,
                        prefs.weightUnit,
                        compact: true,
                      ),
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    subtitle:
                        'All-time ${UnitConverter.formatWeight(stats.totalDoseGrams, prefs.weightUnit, compact: true)}',
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          FadeSlideEntrance(
            delay: const Duration(milliseconds: 100),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Expanded(child: SectionHeader(title: 'Consumption')),
                    SegmentedButton<bool>(
                      showSelectedIcon: false,
                      segments: const [
                        ButtonSegment(value: false, label: Text('Weekly')),
                        ButtonSegment(value: true, label: Text('Monthly')),
                      ],
                      selected: {_showMonthly},
                      onSelectionChanged: (sel) =>
                          setState(() => _showMonthly = sel.first),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BrewTheme.cardDecoration(context),
                  child: ConsumptionBarChart(
                    key: ValueKey(_showMonthly),
                    buckets: _showMonthly
                        ? stats.monthlyConsumption
                        : stats.weeklyConsumption,
                    weightUnit: prefs.weightUnit,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          FadeSlideEntrance(
            delay: const Duration(milliseconds: 140),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SectionHeader(title: 'Brews per method'),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BrewTheme.cardDecoration(context),
                  child: MethodBarChart(stats: stats.methodStats),
                ),
              ],
            ),
          ),
          if (methodRatingEntries.isNotEmpty) ...[
            const SizedBox(height: 24),
            FadeSlideEntrance(
              delay: const Duration(milliseconds: 180),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SectionHeader(title: 'Avg rating by method'),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BrewTheme.cardDecoration(context),
                    child: RatingComparisonBars(entries: methodRatingEntries),
                  ),
                ],
              ),
            ),
          ],
          if (beanRatingEntries.isNotEmpty) ...[
            const SizedBox(height: 24),
            FadeSlideEntrance(
              delay: const Duration(milliseconds: 220),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SectionHeader(title: 'Avg rating by bean'),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BrewTheme.cardDecoration(context),
                    child: RatingComparisonBars(
                      entries: beanRatingEntries.take(8).toList(),
                    ),
                  ),
                ],
              ),
            ),
          ],
          if (stats.topTags.isNotEmpty) ...[
            const SizedBox(height: 24),
            FadeSlideEntrance(
              delay: const Duration(milliseconds: 260),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SectionHeader(title: 'Top flavour tags'),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: stats.topTags.map((t) {
                      return Chip(label: Text('${t.tag} · ${t.count}'));
                    }).toList(),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
