import 'package:material_ui/material_ui.dart';

import '../../domain/logic/reminder_digest.dart';
import '../../state/brewlog_controller.dart';
import '../../theme/brew_colors.dart';
import '../../widgets/lab/lab_components.dart';
import '../../widgets/phosphor_shim.dart';

/// Reminder digest: freshness, stock, forecast, maintenance, and wishlist
/// nudges composed into one daily preview, with persisted preferences.
class DigestScreen extends StatelessWidget {
  const DigestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = BrewLogScope.of(context);
    final prefs = controller.preferences;
    final items = ReminderDigest.compose(
      preferences: prefs,
      beans: controller.beans,
      brews: controller.brews,
      maintenanceTasks: controller.maintenanceTasks,
      storageEvents: controller.storageEvents,
      wishlistItems: controller.wishlistItems,
    );
    return Scaffold(
      appBar: AppBar(title: const Text('Reminder digest')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
        children: [
          LabSectionCard(
            title: 'Digest preferences',
            icon: PhosphorIconsRegular.bell,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Material(
                  type: MaterialType.transparency,
                  child: SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Daily digest'),
                    subtitle: Text(
                      prefs.digestEnabled
                          ? 'On — preview below at ${prefs.digestHour}:00'
                          : 'Off — turn on for a daily freshness & stock summary',
                    ),
                    value: prefs.digestEnabled,
                    onChanged: controller.setDigestEnabled,
                  ),
                ),
                const SizedBox(height: 8),
                Text('Digest hour: ${prefs.digestHour}:00'),
                Slider(
                  value: prefs.digestHour.toDouble(),
                  min: 0,
                  max: 23,
                  divisions: 23,
                  label: '${prefs.digestHour}:00',
                  onChanged: (value) => controller.setDigestHour(value.round()),
                ),
                Text(
                  'Freshness alert: peak ending within '
                  '${prefs.freshnessAlertDays} days',
                ),
                Slider(
                  value: prefs.freshnessAlertDays.toDouble(),
                  min: 0,
                  max: 21,
                  divisions: 21,
                  label: '${prefs.freshnessAlertDays}d',
                  onChanged: (value) =>
                      controller.setFreshnessAlertDays(value.round()),
                ),
                Text(
                  'The digest is computed on-device from your data. '
                  'No notification plugin is bundled, so this is a '
                  'preference plus live preview.',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          LabSectionCard(
            title: 'Today\'s digest',
            icon: PhosphorIconsRegular.clipboardText,
            child: items.isEmpty
                ? const LabEmptyState(
                    icon: PhosphorIconsRegular.checkCircle,
                    title: 'All quiet',
                    message:
                        'Beans fresh, stock healthy, no care tasks due. '
                        'Items appear here as things need attention.',
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: LabMetric(
                              label: 'Items',
                              value: items.length.toDouble(),
                              decimals: 0,
                            ),
                          ),
                          Expanded(
                            child: LabMetric(
                              label: 'Urgent',
                              value: ReminderDigest.urgentCount(items)
                                  .toDouble(),
                              decimals: 0,
                            ),
                          ),
                        ],
                      ),
                      const Divider(height: 28),
                      for (var i = 0; i < items.length; i++)
                        LabRecordTile(
                          index: i,
                          icon: _categoryIcon(items[i].category),
                          title: items[i].title,
                          subtitle: items[i].detail,
                          trailing: Chip(
                            label: Text(items[i].severity.name),
                            visualDensity: VisualDensity.compact,
                            backgroundColor: _severityColor(
                              context,
                              items[i].severity,
                            ),
                          ),
                        ),
                    ],
                  ),
          ),
          const SizedBox(height: 16),
          LabSectionCard(
            title: 'Notification preview',
            icon: PhosphorIconsRegular.bell,
            child: SelectableText(
              ReminderDigest.previewText(items, digestHour: prefs.digestHour),
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }

  PhosphorIconData _categoryIcon(String category) => switch (category) {
    'maintenance' => PhosphorIconsRegular.wrench,
    'stock' => PhosphorIconsRegular.package,
    'freshness' => PhosphorIconsRegular.leaf,
    'wishlist' => PhosphorIconsRegular.heart,
    _ => PhosphorIconsRegular.bell,
  };

  Color _severityColor(BuildContext context, DigestSeverity severity) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return switch (severity) {
      DigestSeverity.urgent =>
        isDark ? BrewColors.darkBerrySoft : BrewColors.berrySoft,
      DigestSeverity.soon =>
        isDark ? BrewColors.darkCaramelSoft : BrewColors.caramelSoft,
      DigestSeverity.info =>
        isDark ? BrewColors.darkSageSoft : BrewColors.sageSoft,
    };
  }
}
