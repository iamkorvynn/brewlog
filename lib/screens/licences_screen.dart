import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/brew_theme.dart';
import '../widgets/phosphor_shim.dart';

/// Displays bundled font/icon licence texts and version metadata.
class LicencesScreen extends StatefulWidget {
  const LicencesScreen({super.key});

  @override
  State<LicencesScreen> createState() => _LicencesScreenState();
}

class _LicencesScreenState extends State<LicencesScreen> {
  static const _assets = [
    (
      title: 'Lora (Google Fonts — SIL OFL 1.1)',
      path: 'assets/licenses/OFL_Lora.txt',
    ),
    (
      title: 'Work Sans (Google Fonts — SIL OFL 1.1)',
      path: 'assets/licenses/OFL_WorkSans.txt',
    ),
    (
      title: 'Phosphor Icons (MIT License)',
      path: 'assets/licenses/LICENSE_Phosphor.txt',
    ),
  ];

  late final Future<List<String>> _loadedTexts = Future.wait(
    _assets.map((entry) async {
      try {
        return await rootBundle.loadString(entry.path);
      } catch (_) {
        return 'Licence asset could not be loaded from ${entry.path}.';
      }
    }),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Licences')),
      body: FutureBuilder<List<String>>(
        future: _loadedTexts,
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final texts = snapshot.data!;
          return ListView(
            padding: const EdgeInsets.fromLTRB(
              BrewTheme.screenPadding,
              8,
              BrewTheme.screenPadding,
              40,
            ),
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BrewTheme.cardDecoration(context),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const PhosphorIcon(PhosphorIconsDuotone.coffee),
                        const SizedBox(width: 10),
                        Text(
                          'BrewLog v1.0.0+1',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Onboarding and empty-state illustrations are hand-painted with Flutter CustomPainter in the app palette — no third-party illustration packs or Lottie/Rive assets are bundled.',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Brew Lab reference material (flavour lexicon, water target profiles, extraction ideal box) is original reference copy written for BrewLog — no third-party datasets are bundled.',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              ...List.generate(_assets.length, (i) {
                final entry = _assets[i];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Container(
                    decoration: BrewTheme.cardDecoration(context),
                    child: Material(
                      type: MaterialType.transparency,
                      borderRadius: BorderRadius.circular(BrewTheme.radiusCard),
                      clipBehavior: Clip.antiAlias,
                      child: ExpansionTile(
                        shape: const Border(),
                        collapsedShape: const Border(),
                        title: Text(
                          entry.title,
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                        childrenPadding: const EdgeInsets.fromLTRB(
                          16,
                          0,
                          16,
                          16,
                        ),
                        children: [
                          SelectableText(
                            texts[i],
                            style: const TextStyle(
                              fontFamily: 'monospace',
                              fontSize: 11.5,
                              height: 1.45,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
            ],
          );
        },
      ),
    );
  }
}
