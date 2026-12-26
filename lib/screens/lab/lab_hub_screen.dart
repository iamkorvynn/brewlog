import 'package:material_ui/material_ui.dart';

import '../../state/brewlog_controller.dart';
import '../../theme/brew_colors.dart';
import '../../theme/brew_theme.dart';
import '../../widgets/animated_primitives.dart';
import '../../widgets/lab/lab_components.dart';
import '../../widgets/phosphor_shim.dart';
import 'extraction_screen.dart';
import 'grinder_screen.dart';
import 'tasting_screen.dart';
import 'water_screen.dart';
import 'timer_screen.dart';
import 'storage_screen.dart';
import 'forecast_screen.dart';
import 'cost_screen.dart';
import 'recipe_versions_screen.dart';
import 'maintenance_screen.dart';
import 'wishlist_screen.dart';
import 'digest_screen.dart';
import 'export_screen.dart';
import 'deep_stats_screen.dart';
import 'library_screen.dart';
import 'accessibility_screen.dart';

/// One Brew Lab module entry on the hub.
class LabModuleEntry {
  const LabModuleEntry({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.builder,
    this.badge,
  });

  final String title;
  final String subtitle;
  final PhosphorIconData icon;
  final WidgetBuilder builder;

  /// Optional live count/status shown as a chip (e.g. saved readings).
  final String? badge;
}

/// Brew Lab hub: dialling-in, tasting, planning, and insight modules,
/// grouped so the workbench stays scannable as it grows.
class LabHubScreen extends StatefulWidget {
  const LabHubScreen({super.key});

  @override
  State<LabHubScreen> createState() => _LabHubScreenState();
}

class _LabHubScreenState extends State<LabHubScreen> {
  final _search = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  bool _matches(LabModuleEntry entry) {
    final q = _query.trim().toLowerCase();
    if (q.isEmpty) return true;
    return entry.title.toLowerCase().contains(q) ||
        entry.subtitle.toLowerCase().contains(q);
  }

  @override
  Widget build(BuildContext context) {
    final controller = BrewLogScope.of(context);
    final sections = <String, List<LabModuleEntry>>{
      'Dial in': [
        LabModuleEntry(
          title: 'Extraction & yield',
          subtitle: 'TDS entry, extraction yield, brew-control chart',
          icon: PhosphorIconsRegular.gauge,
          builder: (_) => const ExtractionScreen(),
          badge: controller.extractionReadings.isEmpty
              ? null
              : '${controller.extractionReadings.length} readings',
        ),
        LabModuleEntry(
          title: 'Grinder settings',
          subtitle: 'Dial-in log, trends, best setting per bean',
          icon: PhosphorIconsRegular.slidersHorizontal,
          builder: (_) => const GrinderScreen(),
          badge: controller.grinderSettingLogs.isEmpty
              ? null
              : '${controller.grinderSettingLogs.length} '
                    '${controller.grinderSettingLogs.length == 1 ? 'log' : 'logs'}',
        ),
        LabModuleEntry(
          title: 'Water recipes',
          subtitle: 'Mineral calculator, GH/KH/TDS, scaling & presets',
          icon: PhosphorIconsRegular.drop,
          builder: (_) => const WaterScreen(),
          badge: controller.waterRecipes.isEmpty
              ? null
              : '${controller.waterRecipes.length} '
                    '${controller.waterRecipes.length == 1 ? 'recipe' : 'recipes'}',
        ),
        LabModuleEntry(
          title: 'Guided brew timer',
          subtitle: 'Step-by-step pours with lap splits',
          icon: PhosphorIconsRegular.timer,
          builder: (_) => const TimerScreen(),
          badge: controller.timerSteps.isEmpty
              ? null
              : '${controller.timerSteps.length} steps',
        ),
        LabModuleEntry(
          title: 'Versions & experiments',
          subtitle: 'Recipe snapshots, diffs, A/B notes',
          icon: PhosphorIconsRegular.flask,
          builder: (_) => const RecipeVersionsScreen(),
          badge: controller.experimentNotes.isEmpty
              ? null
              : '${controller.experimentNotes.length} experiments',
        ),
      ],
      'Taste & beans': [
        LabModuleEntry(
          title: 'Tasting wheel',
          subtitle: 'Flavour lexicon, category wheel & palate trends',
          icon: PhosphorIconsRegular.sparkle,
          builder: (_) => const TastingScreen(),
          badge: controller.flavourEntries.isEmpty
              ? null
              : '${controller.flavourEntries.length} '
                    '${controller.flavourEntries.length == 1 ? 'note' : 'notes'}',
        ),
        LabModuleEntry(
          title: 'Freshness & storage',
          subtitle: 'Degassing, peak window, freeze/thaw log',
          icon: PhosphorIconsRegular.snowflake,
          builder: (_) => const StorageScreen(),
          badge: controller.storageEvents.isEmpty
              ? null
              : '${controller.storageEvents.length} events',
        ),
        LabModuleEntry(
          title: 'Wishlist & roasters',
          subtitle: 'Cafés, beans, gear, roaster directory',
          icon: PhosphorIconsRegular.heart,
          builder: (_) => const WishlistScreen(),
          badge: controller.wishlistItems.isEmpty
              ? null
              : '${controller.wishlistItems.length} wishes',
        ),
      ],
      'Plan & care': [
        LabModuleEntry(
          title: 'Reorder forecast',
          subtitle: 'Consumption pace, days left, reorder dates',
          icon: PhosphorIconsRegular.trendUp,
          builder: (_) => const ForecastScreen(),
          badge: controller.activeBeans.isEmpty
              ? null
              : '${controller.activeBeans.length} active bags',
        ),
        LabModuleEntry(
          title: 'Maintenance & descale',
          subtitle: 'Care schedules, due states, completion',
          icon: PhosphorIconsRegular.wrench,
          builder: (_) => const MaintenanceScreen(),
          badge: controller.maintenanceTasks.isEmpty
              ? null
              : '${controller.maintenanceTasks.length} tasks',
        ),
        LabModuleEntry(
          title: 'Reminder digest',
          subtitle: 'Freshness, stock, and care nudges',
          icon: PhosphorIconsRegular.bell,
          builder: (_) => const DigestScreen(),
          badge: controller.preferences.digestEnabled ? 'on' : null,
        ),
      ],
      'Insights & data': [
        LabModuleEntry(
          title: 'Cost per cup',
          subtitle: 'Bean/method/month cost analytics',
          icon: PhosphorIconsRegular.currencyDollar,
          builder: (_) => const CostScreen(),
          badge: null,
        ),
        LabModuleEntry(
          title: 'Export & backups',
          subtitle: 'CSV export, full backup, snapshots',
          icon: PhosphorIconsRegular.archive,
          builder: (_) => const ExportScreen(),
          badge: controller.backupSnapshots.isEmpty
              ? null
              : '${controller.backupSnapshots.length} snapshots',
        ),
        LabModuleEntry(
          title: 'Deep stats',
          subtitle: 'Rating correlations and scatter plots',
          icon: PhosphorIconsRegular.chartLineUp,
          builder: (_) => const DeepStatsScreen(),
          badge: null,
        ),
        LabModuleEntry(
          title: 'Filters & photos',
          subtitle: 'Saved filter presets, photo timeline',
          icon: PhosphorIconsRegular.image,
          builder: (_) => const LibraryScreen(),
          badge: controller.savedFilters.isEmpty
              ? null
              : '${controller.savedFilters.length} filters',
        ),
        LabModuleEntry(
          title: 'Accessibility',
          subtitle: 'Contrast, text scale, semantics',
          icon: PhosphorIconsRegular.shieldCheck,
          builder: (_) => const AccessibilityScreen(),
          badge: null,
        ),
      ],
    };

    final visibleSections = <String, List<LabModuleEntry>>{
      for (final section in sections.entries)
        if (section.value.where(_matches).isNotEmpty)
          section.key: section.value.where(_matches).toList(),
    };

    return Scaffold(
      appBar: AppBar(title: const Text('Brew Lab')),
      body: !controller.isLoaded
          ? const Center(child: LabLoadingState())
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
              children: [
                FadeSlideEntrance(
                  child: Text(
                    'Your dialling-in workbench. Every module works on your own '
                    'beans, brews, and equipment — nothing is pre-filled.',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _search,
                  decoration: labInputDecoration(
                    'Search lab modules',
                    hint: 'timer, water, cost…',
                    icon: PhosphorIconsRegular.magnifyingGlass,
                  ),
                  onChanged: (value) => setState(() => _query = value),
                ),
                if (visibleSections.isEmpty)
                  const LabEmptyState(
                    icon: PhosphorIconsRegular.magnifyingGlass,
                    title: 'No modules match',
                    message:
                        'Try “timer”, “water”, “cost”, or clear the search.',
                  ),
                for (final section in visibleSections.entries) ...[
                  const SizedBox(height: 22),
                  EyebrowLabel(section.key),
                  const SizedBox(height: 10),
                  for (var i = 0; i < section.value.length; i++)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: _ModuleCard(entry: section.value[i], index: i),
                    ),
                ],
              ],
            ),
    );
  }
}

class _ModuleCard extends StatelessWidget {
  const _ModuleCard({required this.entry, required this.index});

  final LabModuleEntry entry;
  final int index;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return FadeSlideEntrance(
      delay: Duration(milliseconds: 50 * index.clamp(0, 8)),
      child: Semantics(
        button: true,
        label:
            '${entry.title}. ${entry.subtitle}'
            '${entry.badge != null ? '. ${entry.badge}' : ''}',
        child: BouncyPress(
          onTap: () =>
              Navigator.of(context)
                  .push(BrewPageRoute<void>(builder: entry.builder)),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BrewTheme.cardDecoration(context),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isDark
                        ? BrewColors.darkCaramelSoft
                        : BrewColors.caramelSoft,
                  ),
                  child: PhosphorIcon(
                    entry.icon,
                    size: 24,
                    color: isDark
                        ? BrewColors.darkCaramel
                        : BrewColors.caramelDeep,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        entry.title,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        entry.subtitle,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      if (entry.badge != null) ...[
                        const SizedBox(height: 6),
                        Chip(
                          label: Text(entry.badge!),
                          visualDensity: VisualDensity.compact,
                        ),
                      ],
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
