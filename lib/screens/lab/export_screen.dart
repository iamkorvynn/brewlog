import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart' show Clipboard, ClipboardData;

import '../../domain/logic/csv_exporter.dart';
import '../../domain/logic/full_backup.dart';
import '../../state/brewlog_controller.dart';
import '../../theme/brew_colors.dart';
import '../../widgets/lab/lab_components.dart';
import '../../widgets/phosphor_shim.dart';

/// CSV export and backup versioning: copyable CSV for beans/brews/lab
/// records, full JSON export/import (core + lab), and checksummed
/// in-app snapshots you can roll back to.
class ExportScreen extends StatefulWidget {
  const ExportScreen({super.key});

  @override
  State<ExportScreen> createState() => _ExportScreenState();
}

class _ExportScreenState extends State<ExportScreen> {
  final _snapshotLabel = TextEditingController();
  final _importText = TextEditingController();
  String? _message;
  bool _messageIsError = false;

  @override
  void dispose() {
    _snapshotLabel.dispose();
    _importText.dispose();
    super.dispose();
  }

  Future<void> _copy(String label, String text) async {
    await Clipboard.setData(ClipboardData(text: text));
    if (!mounted) return;
    setState(() {
      _message = '$label copied (${CsvExporter.byteSize(text)} bytes).';
      _messageIsError = false;
    });
  }

  Future<void> _run(Future<void> Function() action, String success) async {
    try {
      await action();
      if (!mounted) return;
      setState(() {
        _message = success;
        _messageIsError = false;
      });
    } on FormatException catch (e) {
      if (!mounted) return;
      setState(() {
        _message = e.message;
        _messageIsError = true;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _message = 'Failed: $e';
        _messageIsError = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = BrewLogScope.of(context);
    final beansCsv = CsvExporter.beansCsv(controller.beans);
    final brewsCsv = CsvExporter.brewsCsv(
      controller.brews,
      beansById: controller.beansById,
      methodsById: controller.methodsById,
    );
    return Scaffold(
      appBar: AppBar(title: const Text('Export & backups')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
        children: [
          if (_message != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Text(
                _message!,
                style: TextStyle(
                  color: _messageIsError
                      ? (Theme.of(context).brightness == Brightness.dark
                            ? BrewColors.darkBerry
                            : BrewColors.berry)
                      : (Theme.of(context).brightness == Brightness.dark
                            ? BrewColors.darkSage
                            : BrewColors.sageDeep),
                ),
              ),
            ),
          LabSectionCard(
            title: 'CSV export',
            icon: PhosphorIconsRegular.fileText,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _exportRow(
                  context,
                  'Beans CSV',
                  '${controller.beans.length} rows · ${CsvExporter.byteSize(beansCsv)} bytes',
                  () => _copy('Beans CSV', beansCsv),
                ),
                _exportRow(
                  context,
                  'Brews CSV',
                  '${controller.brews.length} rows · ${CsvExporter.byteSize(brewsCsv)} bytes',
                  () => _copy('Brews CSV', brewsCsv),
                ),
                _exportRow(
                  context,
                  'Extraction readings CSV',
                  '${controller.extractionReadings.length} rows',
                  () => _copy(
                    'Extraction CSV',
                    CsvExporter.recordsCsv([
                      for (final r in controller.extractionReadings) r.toJson(),
                    ]),
                  ),
                ),
                _exportRow(
                  context,
                  'Flavour entries CSV',
                  '${controller.flavourEntries.length} rows',
                  () => _copy(
                    'Flavour CSV',
                    CsvExporter.recordsCsv([
                      for (final r in controller.flavourEntries) r.toJson(),
                    ]),
                  ),
                ),
                const SizedBox(height: 8),
                Material(
                  type: MaterialType.transparency,
                  child: ExpansionTile(
                    title: const Text('Preview brews CSV'),
                    children: [
                      SelectableText(
                        brewsCsv.isEmpty ? '(no brews yet)' : brewsCsv,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          LabSectionCard(
            title: 'Full backup (JSON v${FullBackup.exportVersion})',
            icon: PhosphorIconsRegular.archive,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Core data plus every Lab table, checksummed. '
                  'Paste a full backup below to restore it (replaces '
                  'current data; snapshots are kept).',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 12),
                LabSaveButton(
                  label: 'Copy full backup JSON',
                  icon: PhosphorIconsRegular.copy,
                  onPressed: () async {
                    final json = await controller.exportFullJson();
                    await _copy('Full backup', json);
                  },
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _importText,
                  decoration: labInputDecoration(
                    'Paste full backup JSON to restore',
                  ),
                  maxLines: 4,
                ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: () => _run(
                    () => controller.importFullJson(_importText.text.trim()),
                    'Full backup restored.',
                  ),
                  icon: const PhosphorIcon(
                    PhosphorIconsRegular.uploadSimple,
                    size: 18,
                  ),
                  label: const Text('Restore pasted backup'),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(50),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          LabSectionCard(
            title: 'Backup snapshots',
            icon: PhosphorIconsRegular.clockCounterClockwise,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _snapshotLabel,
                        decoration: labInputDecoration(
                          'Snapshot label',
                          hint: 'Before new beans',
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    FilledButton(
                      onPressed: () => _run(() async {
                        await controller.createBackupSnapshot(
                          _snapshotLabel.text,
                        );
                        _snapshotLabel.clear();
                      }, 'Snapshot saved.'),
                      child: const Text('Snapshot now'),
                    ),
                  ],
                ),
                const Divider(height: 28),
                if (controller.backupSnapshots.isEmpty)
                  const LabEmptyState(
                    icon: PhosphorIconsRegular.archive,
                    title: 'No snapshots yet',
                    message:
                        'Snapshot before big changes; restore verifies '
                        'the checksum before touching your data.',
                  )
                else
                  for (var i = 0; i < controller.backupSnapshots.length; i++)
                    _snapshotTile(context, controller, i),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _exportRow(
    BuildContext context,
    String title,
    String subtitle,
    VoidCallback onCopy,
  ) {
    return LabRecordTile(
      icon: PhosphorIconsRegular.fileText,
      title: title,
      subtitle: subtitle,
      trailing: IconButton(
        tooltip: 'Copy $title',
        icon: const PhosphorIcon(PhosphorIconsRegular.copy),
        onPressed: onCopy,
      ),
    );
  }

  Widget _snapshotTile(
    BuildContext context,
    BrewLogController controller,
    int index,
  ) {
    final snapshot = controller.backupSnapshots[index];
    final valid = FullBackup.verifyChecksum(
      snapshot.payloadJson,
      snapshot.checksum,
    );
    return LabRecordTile(
      index: index,
      icon: PhosphorIconsRegular.archive,
      title: snapshot.label,
      subtitle:
          '${labDateLabel(snapshot.createdAt)} · ${(snapshot.sizeBytes / 1024).toStringAsFixed(1)} KB · '
          'checksum ${snapshot.checksum.substring(0, 8)}… ${valid ? 'valid' : 'INVALID'}',
      trailing: IconButton(
        tooltip: 'Restore snapshot',
        icon: const PhosphorIcon(PhosphorIconsRegular.arrowCounterClockwise),
        onPressed: () => _run(
          () => controller.restoreBackupSnapshot(snapshot),
          'Snapshot "${snapshot.label}" restored.',
        ),
      ),
      onDelete: () => controller.deleteBackupSnapshot(snapshot.id),
    );
  }
}
