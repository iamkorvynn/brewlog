import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../domain/logic/backup_serializer.dart';
import '../domain/models/app_preferences.dart';
import '../state/brewlog_controller.dart';
import '../theme/brew_colors.dart';
import '../theme/brew_theme.dart';
import '../widgets/animated_primitives.dart';
import '../widgets/brew_components.dart';
import '../widgets/phosphor_shim.dart';
import 'lab/accessibility_screen.dart';
import 'lab/digest_screen.dart';
import 'lab/export_screen.dart';
import 'licences_screen.dart';
import 'methods_equipment_screen.dart';

/// Settings screen: theme, g/oz and °C/°F units, notifications preference,
/// strict JSON export/import, clear-all confirmation, methods/gear link,
/// licences, and about/version.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  Future<void> _exportJson(BuildContext context) async {
    final controller = BrewLogScope.of(context);
    final jsonText = await controller.exportJson();
    if (!context.mounted) return;
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
        child: SizedBox(
          height: MediaQuery.of(ctx).size.height * 0.62,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Export backup (JSON)',
                style: Theme.of(ctx).textTheme.headlineSmall,
              ),
              const SizedBox(height: 4),
              Text(
                'Schema v${BackupSerializer.currentSchemaVersion} — copy and store safely.',
                style: Theme.of(ctx).textTheme.bodySmall,
              ),
              const SizedBox(height: 12),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Theme.of(ctx).colorScheme.surfaceContainerLow,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: Theme.of(ctx).colorScheme.outlineVariant,
                    ),
                  ),
                  child: SingleChildScrollView(
                    child: SelectableText(
                      jsonText,
                      style: const TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              FilledButton.icon(
                onPressed: () async {
                  await Clipboard.setData(ClipboardData(text: jsonText));
                  if (ctx.mounted) {
                    Navigator.of(ctx).pop();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Backup JSON copied.')),
                    );
                  }
                },
                icon: PhosphorIcon(
                  PhosphorIconsRegular.copy,
                  size: 18,
                  color: Theme.of(ctx).colorScheme.onPrimary,
                ),
                label: const Text('Copy JSON'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _importJson(BuildContext context) async {
    final controller = BrewLogScope.of(context);
    final textCtrl = TextEditingController();
    String? errorMsg;

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheetState) => Padding(
          padding: EdgeInsets.fromLTRB(
            20,
            4,
            20,
            MediaQuery.of(ctx).viewInsets.bottom + 20,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Import backup (JSON)',
                  style: Theme.of(ctx).textTheme.headlineSmall,
                ),
                const SizedBox(height: 4),
                Text(
                  'Paste a BrewLog v1 JSON backup. Importing replaces all current records atomically.',
                  style: Theme.of(ctx).textTheme.bodySmall,
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: textCtrl,
                  maxLines: 8,
                  decoration: const InputDecoration(
                    hintText: '{"app": "BrewLog", "schemaVersion": 1, ...}',
                    alignLabelWithHint: true,
                  ),
                ),
                if (errorMsg != null) ...[
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Theme.of(ctx).colorScheme.errorContainer,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      errorMsg!,
                      style: Theme.of(ctx).textTheme.bodySmall?.copyWith(
                        color: Theme.of(ctx).colorScheme.onErrorContainer,
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: 14),
                FilledButton.icon(
                  onPressed: () async {
                    try {
                      final payload = await controller.importJson(
                        textCtrl.text,
                      );
                      if (ctx.mounted) Navigator.of(ctx).pop();
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Imported ${payload.beans.length} beans, ${payload.brews.length} brews, ${payload.methods.length} methods.',
                            ),
                          ),
                        );
                      }
                    } on BackupValidationException catch (e) {
                      setSheetState(() => errorMsg = e.toString());
                    } catch (e) {
                      setSheetState(() => errorMsg = 'Import failed: $e');
                    }
                  },
                  icon: PhosphorIcon(
                    PhosphorIconsRegular.uploadSimple,
                    size: 18,
                    color: Theme.of(ctx).colorScheme.onPrimary,
                  ),
                  label: const Text('Validate & import'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _clearAll(BuildContext context) async {
    final controller = BrewLogScope.of(context);
    final ok = await showConfirmDialog(
      context,
      title: 'Clear all data?',
      message: 'This permanently deletes all beans, brews, methods, recipes, and equipment. Your theme and unit preferences remain.',
      confirmLabel: 'Clear all',
    );
    if (!ok || !context.mounted) return;
    await controller.clearAllData();
    if (!context.mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('All brewing data cleared.')));
  }

  @override
  Widget build(BuildContext context) {
    final controller = BrewLogScope.of(context);
    final prefs = controller.preferences;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          BrewTheme.screenPadding,
          8,
          BrewTheme.screenPadding,
          40,
        ),
        children: [
          const EyebrowLabel('Appearance'),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BrewTheme.cardDecoration(context),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text('Theme', style: Theme.of(context).textTheme.titleSmall),
                const SizedBox(height: 10),
                SegmentedButton<AppThemePref>(
                  showSelectedIcon: false,
                  segments: AppThemePref.values
                      .map((p) => ButtonSegment(value: p, label: Text(p.label)))
                      .toList(),
                  selected: {prefs.themePref},
                  onSelectionChanged: (sel) =>
                      controller.setThemePref(sel.first),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          const EyebrowLabel('Units'),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BrewTheme.cardDecoration(context),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Weight',
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                    ),
                    SegmentedButton<WeightUnit>(
                      showSelectedIcon: false,
                      segments: WeightUnit.values
                          .map(
                            (u) =>
                                ButtonSegment(value: u, label: Text(u.label)),
                          )
                          .toList(),
                      selected: {prefs.weightUnit},
                      onSelectionChanged: (sel) =>
                          controller.setWeightUnit(sel.first),
                    ),
                  ],
                ),
                const Divider(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Water temperature',
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                    ),
                    SegmentedButton<TempUnit>(
                      showSelectedIcon: false,
                      segments: TempUnit.values
                          .map(
                            (u) =>
                                ButtonSegment(value: u, label: Text(u.label)),
                          )
                          .toList(),
                      selected: {prefs.tempUnit},
                      onSelectionChanged: (sel) =>
                          controller.setTempUnit(sel.first),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          const EyebrowLabel('Preferences'),
          const SizedBox(height: 8),
          Container(
            decoration: BrewTheme.cardDecoration(context),
            child: Material(
              type: MaterialType.transparency,
              borderRadius: BorderRadius.circular(BrewTheme.radiusCard),
              clipBehavior: Clip.antiAlias,
              child: Column(
                children: [
                  SwitchListTile(
                    secondary: PhosphorIcon(
                      prefs.notificationsEnabled
                          ? PhosphorIconsRegular.bell
                          : PhosphorIconsRegular.bellSlash,
                    ),
                    title: const Text('Reminder preference'),
                    subtitle: const Text(
                      'Saved locally only (no background notifications scheduled)',
                    ),
                    value: prefs.notificationsEnabled,
                    onChanged: controller.setNotificationsEnabled,
                  ),
                  const Divider(),
                  ListTile(
                    leading: const PhosphorIcon(
                      PhosphorIconsRegular.slidersHorizontal,
                    ),
                    title: const Text('Methods & equipment'),
                    subtitle: Text(
                      '${controller.methods.length} methods · ${controller.equipment.length} items',
                    ),
                    trailing: const PhosphorIcon(
                      PhosphorIconsRegular.caretRight,
                      size: 18,
                    ),
                    onTap: () => Navigator.of(context).push(
                      BrewPageRoute<void>(
                        builder: (_) => const MethodsEquipmentScreen(),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          const EyebrowLabel('Backup & data'),
          const SizedBox(height: 8),
          Container(
            decoration: BrewTheme.cardDecoration(context),
            child: Material(
              type: MaterialType.transparency,
              borderRadius: BorderRadius.circular(BrewTheme.radiusCard),
              clipBehavior: Clip.antiAlias,
              child: Column(
                children: [
                  ListTile(
                    leading: const PhosphorIcon(PhosphorIconsRegular.export),
                    title: const Text('Export data as JSON'),
                    subtitle: const Text('View or copy full v1 backup'),
                    onTap: () => _exportJson(context),
                  ),
                  const Divider(),
                  ListTile(
                    leading: const PhosphorIcon(
                      PhosphorIconsRegular.uploadSimple,
                    ),
                    title: const Text('Import data from JSON'),
                    subtitle: const Text(
                      'Strict schema & reference validation',
                    ),
                    onTap: () => _importJson(context),
                  ),
                  const Divider(),
                  ListTile(
                    leading: PhosphorIcon(
                      PhosphorIconsRegular.trash,
                      color: isDark ? BrewColors.darkBerry : BrewColors.berry,
                    ),
                    title: Text(
                      'Clear all data',
                      style: TextStyle(
                        color: isDark ? BrewColors.darkBerry : BrewColors.berry,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    subtitle: const Text(
                      'Delete beans, brews, gear, and Lab data (snapshots kept)',
                    ),
                    onTap: () => _clearAll(context),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          const EyebrowLabel('Brew Lab'),
          const SizedBox(height: 8),
          Container(
            decoration: BrewTheme.cardDecoration(context),
            child: Material(
              type: MaterialType.transparency,
              borderRadius: BorderRadius.circular(BrewTheme.radiusCard),
              clipBehavior: Clip.antiAlias,
              child: Column(
                children: [
                  ListTile(
                    leading: const PhosphorIcon(PhosphorIconsRegular.bell),
                    title: const Text('Reminder digest'),
                    subtitle: const Text('Freshness, stock, and care nudges'),
                    trailing: const PhosphorIcon(
                      PhosphorIconsRegular.caretRight,
                      size: 18,
                    ),
                    onTap: () => Navigator.of(context).push(
                      BrewPageRoute<void>(builder: (_) => const DigestScreen()),
                    ),
                  ),
                  const Divider(),
                  ListTile(
                    leading: const PhosphorIcon(PhosphorIconsRegular.archive),
                    title: const Text('Export & backups'),
                    subtitle: const Text('CSV, full JSON backup, snapshots'),
                    trailing: const PhosphorIcon(
                      PhosphorIconsRegular.caretRight,
                      size: 18,
                    ),
                    onTap: () => Navigator.of(context).push(
                      BrewPageRoute<void>(builder: (_) => const ExportScreen()),
                    ),
                  ),
                  const Divider(),
                  ListTile(
                    leading: const PhosphorIcon(
                      PhosphorIconsRegular.shieldCheck,
                    ),
                    title: const Text('Accessibility'),
                    subtitle: const Text('Contrast, text scale, semantics'),
                    trailing: const PhosphorIcon(
                      PhosphorIconsRegular.caretRight,
                      size: 18,
                    ),
                    onTap: () => Navigator.of(context).push(
                      BrewPageRoute<void>(
                        builder: (_) => const AccessibilityScreen(),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          const EyebrowLabel('About'),
          const SizedBox(height: 8),
          Container(
            decoration: BrewTheme.cardDecoration(context),
            child: Material(
              type: MaterialType.transparency,
              borderRadius: BorderRadius.circular(BrewTheme.radiusCard),
              clipBehavior: Clip.antiAlias,
              child: Column(
                children: [
                  ListTile(
                    leading: const PhosphorIcon(PhosphorIconsRegular.fileText),
                    title: const Text('Open-source licences'),
                    subtitle: const Text('Lora, Work Sans, Phosphor Icons'),
                    trailing: const PhosphorIcon(
                      PhosphorIconsRegular.caretRight,
                      size: 18,
                    ),
                    onTap: () => Navigator.of(context).push(
                      BrewPageRoute<void>(
                        builder: (_) => const LicencesScreen(),
                      ),
                    ),
                  ),
                  const Divider(),
                  const ListTile(
                    leading: PhosphorIcon(PhosphorIconsRegular.info),
                    title: Text('BrewLog'),
                    subtitle: Text('Version 1.0.0+1 · Offline-first SQLite'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
