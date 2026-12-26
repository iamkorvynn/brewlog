import 'package:material_ui/material_ui.dart';

import '../domain/logic/reminder_digest.dart';
import '../domain/logic/unit_converter.dart';
import '../state/brewlog_controller.dart';
import '../theme/brew_colors.dart';
import '../theme/brew_theme.dart';
import '../widgets/animated_primitives.dart';
import '../widgets/brew_badges.dart';
import '../widgets/brew_charts.dart';
import '../widgets/brew_components.dart';
import '../widgets/brew_illustrations.dart';
import '../widgets/phosphor_shim.dart';
import 'add_edit_bean_screen.dart';
import 'add_edit_brew_screen.dart';
import 'bean_detail_screen.dart';
import 'lab/digest_screen.dart';
import 'lab/timer_screen.dart';
import 'lab/forecast_screen.dart';
import 'lab/extraction_screen.dart';
import 'brew_detail_screen.dart';
import 'methods_equipment_screen.dart';
import 'settings_screen.dart';

/// Dashboard home screen with animated counters, freshness alerts,
/// brews-per-method chart, and recent brew history.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.onJumpToTab});

  final ValueChanged<int> onJumpToTab;

  String _greeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning';
    if (hour < 17) return 'Good afternoon';
    return 'Good evening';
  }

  @override
  Widget build(BuildContext context) {
    final controller = BrewLogScope.of(context);
    final prefs = controller.preferences;
    final stats = controller.stats();
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final hasAnyData =
        controller.beans.isNotEmpty || controller.brews.isNotEmpty;

    return Scaffold(
      appBar: AppBar(
        title: Text(_greeting()),
        actions: [
          IconButton(
            tooltip: 'Methods & equipment',
            onPressed: () => Navigator.of(context).push(
              BrewPageRoute<void>(
                builder: (_) => const MethodsEquipmentScreen(),
              ),
            ),
            icon: const PhosphorIcon(PhosphorIconsRegular.slidersHorizontal),
          ),
          IconButton(
            tooltip: 'Settings',
            onPressed: () => Navigator.of(
              context,
            ).push(BrewPageRoute<void>(builder: (_) => const SettingsScreen())),
            icon: const PhosphorIcon(PhosphorIconsRegular.gear),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: !hasAnyData
          ? EmptyStateView(
              illustration: BrewIllustrationKind.beans,
              title: 'Your coffee bar is empty',
              message: 'Add your first bag of beans to start tracking freshness windows, recipes, and daily brews.',
              actionLabel: 'Add your first beans',
              actionIcon: PhosphorIconsBold.plus,
              onAction: () => Navigator.of(context).push(
                BrewPageRoute<void>(
                  builder: (_) => const AddEditBeanScreen(),
                  slideFromBottom: true,
                ),
              ),
            )
          : ListView(
              padding: const EdgeInsets.fromLTRB(
                BrewTheme.screenPadding,
                8,
                BrewTheme.screenPadding,
                104,
              ),
              children: [
                _DigestHomeCard(controller: controller),
                const _LabQuickActions(),
                const SizedBox(height: 12),
                FadeSlideEntrance(
                  child: Row(
                    children: [
                      Expanded(
                        child: StatTile(
                          label: 'Beans in stock',
                          icon: PhosphorIconsDuotone.coffeeBean,
                          valueWidget: AnimatedCounter(
                            value: stats.activeBeansCount,
                            style: Theme.of(context).textTheme.displayMedium,
                          ),
                          subtitle: stats.activeBeansCount == 1
                              ? 'Active bag'
                              : 'Active bags',
                          onTap: () => onJumpToTab(1),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: StatTile(
                          label: 'Brews this week',
                          icon: PhosphorIconsDuotone.coffee,
                          valueWidget: AnimatedCounter(
                            value: stats.brewsThisWeek,
                            style: Theme.of(context).textTheme.displayMedium,
                          ),
                          subtitle: stats.currentStreakDays > 0
                              ? '${stats.currentStreakDays}d streak'
                              : 'Log today',
                          onTap: () => onJumpToTab(2),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                FadeSlideEntrance(
                  delay: const Duration(milliseconds: 60),
                  child: Row(
                    children: [
                      Expanded(
                        child: StatTile(
                          label: 'Avg rating',
                          icon: PhosphorIconsRegular.star,
                          accentColor: isDark
                              ? BrewColors.darkBerry
                              : BrewColors.berry,
                          valueWidget: stats.overallAvgRating == null
                              ? Text(
                                  '—',
                                  style: Theme.of(context)
                                      .textTheme
                                      .displayMedium,
                                )
                              : AnimatedDoubleCounter(
                                  value: stats.overallAvgRating!,
                                  formatter: (v) => v.toStringAsFixed(1),
                                  style: Theme.of(context)
                                      .textTheme
                                      .displayMedium,
                                ),
                          subtitle: 'Out of 5.0',
                          onTap: () => onJumpToTab(4),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: StatTile(
                          label: 'Remaining',
                          icon: PhosphorIconsDuotone.scales,
                          accentColor: isDark
                              ? BrewColors.darkSage
                              : BrewColors.sage,
                          valueWidget: AnimatedDoubleCounter(
                            value: stats.totalRemainingGrams,
                            formatter: (g) => UnitConverter.formatWeight(
                              g,
                              prefs.weightUnit,
                              compact: true,
                            ),
                            style: Theme.of(context).textTheme.headlineMedium,
                          ),
                          subtitle: 'In active bags',
                          onTap: () => onJumpToTab(1),
                        ),
                      ),
                    ],
                  ),
                ),
                if (stats.alerts.isNotEmpty) ...[
                  const SizedBox(height: 24),
                  FadeSlideEntrance(
                    delay: const Duration(milliseconds: 110),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SectionHeader(
                          title: 'Freshness & stock alerts',
                          actionLabel: 'Beans',
                          onAction: () => onJumpToTab(1),
                        ),
                        const SizedBox(height: 8),
                        ...stats.alerts.take(3).map((alert) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: BouncyPress(
                              onTap: () => Navigator.of(context).push(
                                BrewPageRoute<void>(
                                  builder: (_) =>
                                      BeanDetailScreen(beanId: alert.bean.id),
                                ),
                              ),
                              child: Container(
                                padding: const EdgeInsets.all(14),
                                decoration: BrewTheme.cardDecoration(
                                  context,
                                  borderColor:
                                      (isDark
                                              ? BrewColors.darkBerry
                                              : BrewColors.berry)
                                          .withValues(alpha: 0.35),
                                ),
                                child: Row(
                                  children: [
                                    PhosphorIcon(
                                      PhosphorIconsFill.warningCircle,
                                      size: 22,
                                      color: isDark
                                          ? BrewColors.darkBerry
                                          : BrewColors.berry,
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            alert.bean.name,
                                            style: Theme.of(context)
                                                .textTheme
                                                .titleSmall,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            [
                                              if (alert.report.needsAttention)
                                                alert.report.summary,
                                              if (alert.isRunningLow)
                                                '${UnitConverter.formatWeight(alert.bean.remainingGrams, prefs.weightUnit, compact: true)} left',
                                            ].join(' · '),
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodySmall,
                                          ),
                                        ],
                                      ),
                                    ),
                                    FreshnessBadge(
                                      status: alert.report.status,
                                      compact: true,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        }),
                      ],
                    ),
                  ),
                ],
                if (stats.methodStats.isNotEmpty) ...[
                  const SizedBox(height: 24),
                  FadeSlideEntrance(
                    delay: const Duration(milliseconds: 160),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SectionHeader(
                          title: 'Brews per method',
                          actionLabel: 'Stats',
                          onAction: () => onJumpToTab(4),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BrewTheme.cardDecoration(context),
                          child: MethodBarChart(
                            stats: stats.methodStats.take(5).toList(),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: 24),
                FadeSlideEntrance(
                  delay: const Duration(milliseconds: 210),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SectionHeader(
                        title: 'Recent brews',
                        actionLabel: controller.brews.isEmpty
                            ? null
                            : 'View all',
                        onAction: controller.brews.isEmpty
                            ? null
                            : () => onJumpToTab(2),
                      ),
                      const SizedBox(height: 8),
                      if (controller.brews.isEmpty)
                        Container(
                          padding: const EdgeInsets.all(18),
                          decoration: BrewTheme.cardDecoration(context),
                          child: Row(
                            children: [
                              const Expanded(
                                child: Text(
                                  'No brews logged yet. Tap below to record your first cup.',
                                ),
                              ),
                              const SizedBox(width: 12),
                              FilledButton(
                                onPressed: () => Navigator.of(context).push(
                                  BrewPageRoute<void>(
                                    builder: (_) => const AddEditBrewScreen(),
                                    slideFromBottom: true,
                                  ),
                                ),
                                child: const Text('Log brew'),
                              ),
                            ],
                          ),
                        )
                      else
                        ...controller.brews.take(3).map((brew) {
                          final bean = controller.beanById(brew.beanId);
                          final method = controller.methodById(brew.methodId);
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: BrewCard(
                              brew: brew,
                              beanName: bean?.name,
                              methodName: method?.name,
                              weightUnit: prefs.weightUnit,
                              tempUnit: prefs.tempUnit,
                              onTap: () => Navigator.of(context).push(
                                BrewPageRoute<void>(
                                  builder: (_) =>
                                      BrewDetailScreen(brewId: brew.id),
                                ),
                              ),
                              onToggleFavourite: () =>
                                  controller.toggleBrewFavourite(
                                    brew.id,
                                    !brew.isFavourite,
                                  ),
                            ),
                          );
                        }),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}

/// Home-screen digest summary: top reminder items, tap opens the Lab digest.
class _DigestHomeCard extends StatelessWidget {
  const _DigestHomeCard({required this.controller});

  final BrewLogController controller;

  @override
  Widget build(BuildContext context) {
    final items = ReminderDigest.compose(
      preferences: controller.preferences,
      beans: controller.beans,
      brews: controller.brews,
      maintenanceTasks: controller.maintenanceTasks,
      storageEvents: controller.storageEvents,
      wishlistItems: controller.wishlistItems,
    );
    if (items.isEmpty) return const SizedBox.shrink();
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: FadeSlideEntrance(
        child: BouncyPress(
          onTap: () => Navigator.of(context)
              .push(BrewPageRoute<void>(builder: (_) => const DigestScreen())),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BrewTheme.cardDecoration(context),
            child: Row(
              children: [
                PhosphorIcon(
                  PhosphorIconsRegular.bell,
                  size: 24,
                  color: isDark
                      ? BrewColors.darkCaramel
                      : BrewColors.caramelDeep,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Digest: ${items.length} '
                        '${items.length == 1 ? 'item' : 'items'} need attention',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        items.take(2).map((i) => i.title).join(' · '),
                        style: Theme.of(context).textTheme.bodySmall,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                const PhosphorIcon(PhosphorIconsRegular.caretRight, size: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Quick jumps into the most-used Lab modules from Home.
class _LabQuickActions extends StatelessWidget {
  const _LabQuickActions();

  @override
  Widget build(BuildContext context) {
    final actions = <(String, PhosphorIconData, WidgetBuilder)>[
      ('Timer', PhosphorIconsRegular.timer, (_) => const TimerScreen()),
      (
        'Extraction',
        PhosphorIconsRegular.gauge,
        (_) => const ExtractionScreen(),
      ),
      ('Forecast', PhosphorIconsRegular.trendUp, (_) => const ForecastScreen()),
    ];
    return FadeSlideEntrance(
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          for (final (label, icon, builder) in actions)
            ActionChip(
              avatar: PhosphorIcon(icon, size: 17),
              label: Text(label),
              onPressed: () =>
                  Navigator.of(context)
                      .push(BrewPageRoute<void>(builder: builder)),
            ),
        ],
      ),
    );
  }
}
