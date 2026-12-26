import 'package:material_ui/material_ui.dart';

import '../domain/logic/date_utils.dart';
import '../domain/logic/cost_analytics.dart';
import '../domain/logic/extraction_calculator.dart';
import '../domain/logic/freshness_calculator.dart';
import '../domain/logic/grinder_log_analyzer.dart';
import '../domain/logic/inventory_forecast.dart';
import '../domain/logic/storage_tracker.dart';
import '../domain/models/lab_records.dart';
import '../domain/logic/unit_converter.dart';
import '../state/brewlog_controller.dart';
import '../theme/brew_colors.dart';
import '../theme/brew_theme.dart';
import '../widgets/animated_primitives.dart';
import '../widgets/brew_badges.dart';
import '../widgets/brew_components.dart';
import '../widgets/lab/lab_components.dart';
import '../widgets/phosphor_shim.dart';
import 'add_edit_bean_screen.dart';
import 'add_edit_brew_screen.dart';
import 'brew_detail_screen.dart';

/// Detailed bean view with animated freshness ring, stat tiles, brew history,
/// and edit / finish / archive / delete actions.
class BeanDetailScreen extends StatelessWidget {
  const BeanDetailScreen({super.key, required this.beanId});

  final int beanId;

  @override
  Widget build(BuildContext context) {
    final controller = BrewLogScope.of(context);
    final bean = controller.beanById(beanId);
    if (bean == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Bean')),
        body: const Center(child: Text('This bean bag was deleted.')),
      );
    }

    final prefs = controller.preferences;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final report = FreshnessCalculator.evaluate(bean.roastDate);
    final brews = controller.brewsForBean(bean.id);
    final rated = brews.where((b) => b.rating != null).toList();
    final avgRating = rated.isEmpty
        ? null
        : rated.fold<double>(0, (s, b) => s + b.rating!) / rated.length;

    Future<void> confirmDelete() async {
      final count = brews.length;
      final ok = await showConfirmDialog(
        context,
        title: 'Delete ${bean.name}?',
        message: count > 0
            ? 'This removes the bag from inventory. Your $count logged brew(s) will remain in history.'
            : 'This permanently deletes this bag from inventory.',
      );
      if (!ok || !context.mounted) return;
      await controller.deleteBean(bean.id);
      if (context.mounted) Navigator.of(context).pop();
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(bean.name),
        actions: [
          IconButton(
            tooltip: 'Edit bean',
            onPressed: () => Navigator.of(context).push(
              BrewPageRoute<void>(
                builder: (_) => AddEditBeanScreen(existingBean: bean),
                slideFromBottom: true,
              ),
            ),
            icon: const PhosphorIcon(PhosphorIconsRegular.pencilSimple),
          ),
          PopupMenuButton<String>(
            icon: const PhosphorIcon(PhosphorIconsRegular.dotsThreeVertical),
            onSelected: (value) async {
              if (value == 'finish') {
                await controller.setBeanFinished(bean.id, !bean.isFinished);
              } else if (value == 'archive') {
                await controller.setBeanArchived(bean.id, !bean.isArchived);
              } else if (value == 'delete') {
                await confirmDelete();
              }
            },
            itemBuilder: (ctx) => [
              PopupMenuItem(
                value: 'finish',
                child: Text(bean.isFinished ? 'Reopen bag' : 'Mark finished'),
              ),
              PopupMenuItem(
                value: 'archive',
                child: Text(bean.isArchived ? 'Unarchive bag' : 'Archive bag'),
              ),
              const PopupMenuItem(value: 'delete', child: Text('Delete bag')),
            ],
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          BrewTheme.screenPadding,
          8,
          BrewTheme.screenPadding,
          40,
        ),
        children: [
          FadeSlideEntrance(
            child: Container(
              padding: const EdgeInsets.all(18),
              decoration: BrewTheme.cardDecoration(context),
              child: Row(
                children: [
                  Hero(
                    tag: 'bean-icon-${bean.id}',
                    child: BeanPhotoView(
                      photoPath: bean.photoPath,
                      size: 78,
                      borderRadius: 20,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          bean.name,
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        if (bean.roaster != null && bean.roaster!.isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.only(top: 2),
                            child: Text(
                              bean.roaster!,
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ),
                        if (bean.origin != null && bean.origin!.isNotEmpty)
                          Text(
                            bean.origin!,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 6,
                          runSpacing: 4,
                          children: [
                            FreshnessBadge(
                              status: report.status,
                              compact: true,
                            ),
                            RoastBadge(level: bean.roastLevel),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          FadeSlideEntrance(
            delay: const Duration(milliseconds: 60),
            child: Container(
              padding: const EdgeInsets.all(18),
              decoration: BrewTheme.cardDecoration(context),
              child: Row(
                children: [
                  AnimatedFreshnessRing(
                    progress: report.ringProgress,
                    size: 98,
                    strokeWidth: 10,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          report.daysSinceRoast == null
                              ? '—'
                              : '${report.daysSinceRoast}d',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        Text(
                          report.daysSinceRoast == null ? 'n/a' : 'age',
                          style: Theme.of(context).textTheme.labelSmall,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 18),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const EyebrowLabel('Freshness window'),
                        const SizedBox(height: 4),
                        Text(
                          report.summary,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          bean.roastDate == null
                              ? 'Add a roast date to track peak window (days 4–21).'
                              : 'Roasted ${BrewDateUtils.formatShortDate(bean.roastDate!)}',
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
          FadeSlideEntrance(
            delay: const Duration(milliseconds: 110),
            child: Row(
              children: [
                Expanded(
                  child: StatTile(
                    label: 'Remaining',
                    valueWidget: Text(
                      UnitConverter.formatWeight(
                        bean.remainingGrams,
                        prefs.weightUnit,
                        compact: true,
                      ),
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    subtitle:
                        'of ${UnitConverter.formatWeight(bean.bagSizeGrams, prefs.weightUnit, compact: true)}',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: StatTile(
                    label: 'Brews',
                    valueWidget: AnimatedCounter(
                      value: brews.length,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    subtitle: avgRating == null
                        ? 'No ratings yet'
                        : 'Avg ${avgRating.toStringAsFixed(1)} / 5',
                  ),
                ),
              ],
            ),
          ),
          if (bean.price != null ||
              (bean.notes != null && bean.notes!.isNotEmpty)) ...[
            const SizedBox(height: 14),
            FadeSlideEntrance(
              delay: const Duration(milliseconds: 150),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BrewTheme.cardDecoration(context),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (bean.price != null) ...[
                      Row(
                        children: [
                          const EyebrowLabel('Price'),
                          const Spacer(),
                          Text(
                            '\$${bean.price!.toStringAsFixed(2)}',
                            style: Theme.of(context).textTheme.titleSmall,
                          ),
                        ],
                      ),
                      if (bean.notes != null && bean.notes!.isNotEmpty)
                        const Divider(height: 20),
                    ],
                    if (bean.notes != null && bean.notes!.isNotEmpty) ...[
                      const EyebrowLabel('Notes'),
                      const SizedBox(height: 6),
                      Text(
                        bean.notes!,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  onPressed: () => Navigator.of(context).push(
                    BrewPageRoute<void>(
                      builder: (_) => AddEditBrewScreen(prefillBeanId: bean.id),
                      slideFromBottom: true,
                    ),
                  ),
                  icon: PhosphorIcon(
                    PhosphorIconsBold.plus,
                    size: 18,
                    color: Theme.of(context).colorScheme.onPrimary,
                  ),
                  label: const Text('Log brew'),
                ),
              ),
              const SizedBox(width: 10),
              OutlinedButton.icon(
                onPressed: () =>
                    controller.setBeanFinished(bean.id, !bean.isFinished),
                icon: PhosphorIcon(
                  bean.isFinished
                      ? PhosphorIconsRegular.arrowCounterClockwise
                      : PhosphorIconsRegular.checkCircle,
                  size: 18,
                ),
                label: Text(bean.isFinished ? 'Reopen' : 'Finish'),
              ),
            ],
          ),
          const SizedBox(height: 24),
          const SectionHeader(title: 'Lab insights'),
          const SizedBox(height: 8),
          _BeanLabInsights(controller: controller, beanId: bean.id),
          const SizedBox(height: 24),
          SectionHeader(title: 'Brew history (${brews.length})'),
          const SizedBox(height: 8),
          if (brews.isEmpty)
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BrewTheme.cardDecoration(context),
              child: Text(
                'No brews logged with this bag yet.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: isDark
                      ? BrewColors.darkOnSurfaceMuted
                      : BrewColors.inkMuted,
                ),
              ),
            )
          else
            ...brews.map((brew) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: BrewCard(
                  brew: brew,
                  beanName: bean.name,
                  methodName: controller.methodById(brew.methodId)?.name,
                  weightUnit: prefs.weightUnit,
                  tempUnit: prefs.tempUnit,
                  onTap: () => Navigator.of(context).push(
                    BrewPageRoute<void>(
                      builder: (_) => BrewDetailScreen(brewId: brew.id),
                    ),
                  ),
                ),
              );
            }),
        ],
      ),
    );
  }
}

/// Lab-module summary for one bean: storage status, reorder forecast,
/// cost per cup, extraction average, and best grinder setting.
class _BeanLabInsights extends StatelessWidget {
  const _BeanLabInsights({required this.controller, required this.beanId});

  final BrewLogController controller;
  final int beanId;

  @override
  Widget build(BuildContext context) {
    final bean = controller.beanById(beanId);
    if (bean == null) return const SizedBox.shrink();
    final events = StorageTracker.forBean(controller.storageEvents, beanId);
    final forecast = InventoryForecast.forecastFor(bean, controller.brews);
    final beanBrews = controller.brewsForBean(beanId);
    final cost = CostAnalytics.summary(beanBrews, controller.beansById);
    final readings = controller.extractionReadings
        .where((r) => r.beanId == beanId)
        .toList();
    final avgEy = ExtractionCalculator.averageEy(readings);
    final bestGrind = GrinderLogAnalyzer.bestSetting(
      controller.grinderSettingLogs,
      beanId: beanId,
    );
    final rows = <(String, String)>[
      ('Storage', StorageTracker.statusSummary(bean, events)),
      (
        'Forecast',
        forecast.isUnknown
            ? 'Log brews to forecast reorder date'
            : '~${forecast.daysLeft!.toStringAsFixed(0)} days left · '
                  'reorder by ${labDateLabel(forecast.reorderBy!)}',
      ),
      if (cost.priced > 0)
        (
          'Cost per cup',
          '${CostAnalytics.formatMoney(cost.costPerCup)} '
              'over ${cost.priced} priced cups',
        ),
      if (avgEy != null)
        (
          'Extraction',
          'avg ${avgEy.toStringAsFixed(1)}% EY over ${readings.length} readings',
        ),
      if (bestGrind != null)
        (
          'Best grind',
          '${bestGrind.settingLabel}'
              '${bestGrind.rating != null ? ' · rated ${bestGrind.rating!.toStringAsFixed(1)}' : ''}',
        ),
    ];
    final frozen = StorageTracker.isFrozen(events);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BrewTheme.cardDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final (label, value) in rows)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(width: 110, child: EyebrowLabel(label)),
                  Expanded(child: Text(value)),
                ],
              ),
            ),
          const SizedBox(height: 4),
          Wrap(
            spacing: 8,
            children: [
              ActionChip(
                avatar: PhosphorIcon(
                  frozen
                      ? PhosphorIconsRegular.sun
                      : PhosphorIconsRegular.snowflake,
                  size: 17,
                ),
                label: Text(frozen ? 'Log thaw' : 'Log freeze'),
                onPressed: () {
                  final now = DateTime.now();
                  controller.addStorageEvent(
                    StorageEvent(
                      id: 0,
                      beanId: beanId,
                      eventType: frozen ? 'thawed' : 'frozen',
                      occurredAt: now,
                      createdAt: now,
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
