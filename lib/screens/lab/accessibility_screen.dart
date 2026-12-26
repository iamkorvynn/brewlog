import 'package:material_ui/material_ui.dart';

import '../../theme/brew_colors.dart';
import '../../widgets/lab/lab_components.dart';
import '../../widgets/phosphor_shim.dart';

/// Accessibility pass surface: live text-scale and reduced-motion status,
/// locked-palette contrast pairs, and the semantics/touch-target rules
/// the Lab screens follow.
class AccessibilityScreen extends StatefulWidget {
  const AccessibilityScreen({super.key});

  @override
  State<AccessibilityScreen> createState() => _AccessibilityScreenState();
}

class _AccessibilityScreenState extends State<AccessibilityScreen> {
  double _previewScale = 1.0;

  static const _contrastPairs = [
    ('Ink on Cream', '13.65:1', BrewColors.ink, BrewColors.cream),
    ('Espresso on Cream', '14.52:1', BrewColors.espresso, BrewColors.cream),
    (
      'Caramel Deep on Cream',
      '5.72:1',
      BrewColors.caramelDeep,
      BrewColors.cream,
    ),
    ('Sage Deep on Cream', '6.38:1', BrewColors.sageDeep, BrewColors.cream),
    ('Berry on Cream', '6.43:1', BrewColors.berry, BrewColors.cream),
    ('Cream on Espresso', '14.52:1', BrewColors.cream, BrewColors.espresso),
  ];

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final systemScale = media.textScaler.scale(1);
    return Scaffold(
      appBar: AppBar(title: const Text('Accessibility')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
        children: [
          LabSectionCard(
            title: 'Your settings',
            icon: PhosphorIconsRegular.gear,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                LabRecordTile(
                  icon: PhosphorIconsRegular.notePencil,
                  title: 'System text scale',
                  subtitle:
                      '${systemScale.toStringAsFixed(2)}× — layouts use '
                      'flexible rows and ellipsis, no fixed-height text',
                ),
                LabRecordTile(
                  icon: PhosphorIconsRegular.sparkle,
                  title: 'Reduced motion',
                  subtitle: media.disableAnimations
                      ? 'On — entrances, counters, and charts render '
                            'without animation'
                      : 'Off — animations respect the system setting '
                            'when enabled',
                ),
                LabRecordTile(
                  icon: PhosphorIconsRegular.sun,
                  title: 'Theme',
                  subtitle:
                      '${Theme.of(context).brightness.name} — follows '
                      'Settings (system/light/dark)',
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          LabSectionCard(
            title: 'Text scale preview',
            icon: PhosphorIconsRegular.notePencil,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text('Preview scale ${_previewScale.toStringAsFixed(2)}×'),
                Slider(
                  value: _previewScale,
                  min: 0.8,
                  max: 2.0,
                  divisions: 24,
                  label: '${_previewScale.toStringAsFixed(2)}×',
                  onChanged: (value) => setState(() => _previewScale = value),
                ),
                MediaQuery(
                  data: media.copyWith(
                    textScaler: TextScaler.linear(_previewScale),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Peak window — 11d left',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Extraction 20.4% at 1.32% TDS. Reorder by '
                        'Friday; descale due in 6 days.',
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          LabSectionCard(
            title: 'Contrast (WCAG, locked palette)',
            icon: PhosphorIconsRegular.checkCircle,
            child: Column(
              children: [
                for (final (label, ratio, fg, bg) in _contrastPairs)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: bg,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: BrewColors.espressoOutline16),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              label,
                              style: TextStyle(
                                color: fg,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          Text(ratio, style: TextStyle(color: fg)),
                        ],
                      ),
                    ),
                  ),
                Text(
                  'Caramel and Sage are fills/rings/charts only — small '
                  'text always uses Caramel Deep, Sage Deep, Berry, or Ink.',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          LabSectionCard(
            title: 'Semantics & targets',
            icon: PhosphorIconsRegular.shieldCheck,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final rule in const [
                  'Every icon button carries a tooltip label.',
                  'Charts expose a spoken summary via Semantics.',
                  'Record tiles announce title + subtitle as one node.',
                  'Touch targets are at least 48dp (buttons, tiles, chips).',
                  'Empty, loading, and error states are text, never colour alone.',
                  'Status is never colour-only: labels say Overdue, Peak, Ideal.',
                ])
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const PhosphorIcon(
                          PhosphorIconsRegular.checkCircle,
                          size: 18,
                        ),
                        const SizedBox(width: 10),
                        Expanded(child: Text(rule)),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
