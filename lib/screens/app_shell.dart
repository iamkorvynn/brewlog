import 'package:material_ui/material_ui.dart';

import '../widgets/animated_primitives.dart';
import '../widgets/phosphor_shim.dart';
import 'add_edit_brew_screen.dart';
import 'beans_screen.dart';
import 'brews_screen.dart';
import 'home_screen.dart';
import 'lab/lab_hub_screen.dart';
import 'recipes_screen.dart';
import 'stats_screen.dart';

/// Main Material 3 navigation shell with 6 tabs and an animated "Log brew" FAB.
class AppShell extends StatefulWidget {
  const AppShell({super.key, this.initialIndex = 0});

  final int initialIndex;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  late int _index = widget.initialIndex;
  int _fabSpinCount = 0;

  void _selectTab(int idx) {
    if (idx == _index) return;
    setState(() => _index = idx);
  }

  Future<void> _openLogBrew() async {
    setState(() => _fabSpinCount++);
    await Navigator.of(context).push(
      BrewPageRoute<void>(
        builder: (_) => const AddEditBrewScreen(),
        slideFromBottom: true,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(onJumpToTab: _selectTab),
      const BeansScreen(),
      const BrewsScreen(),
      const RecipesScreen(),
      const StatsScreen(),
      const LabHubScreen(),
    ];

    final showFab = _index <= 2;

    return Scaffold(
      body: IndexedStack(index: _index, children: pages),
      floatingActionButton: showFab
          ? FloatingActionButton.extended(
              tooltip: 'Log brew',
              onPressed: _openLogBrew,
              icon: AnimatedRotation(
                turns: _fabSpinCount * 0.25,
                duration: const Duration(milliseconds: 260),
                curve: Curves.easeOutBack,
                child: PhosphorIcon(
                  PhosphorIconsBold.plus,
                  size: 19,
                  color: Theme.of(context).colorScheme.onPrimary,
                ),
              ),
              label: const Text('Log brew'),
            )
          : null,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: _selectTab,
        destinations: const [
          NavigationDestination(
            icon: PhosphorIcon(PhosphorIconsRegular.house),
            selectedIcon: PhosphorIcon(PhosphorIconsFill.house),
            label: 'Home',
          ),
          NavigationDestination(
            icon: PhosphorIcon(PhosphorIconsRegular.coffeeBean),
            selectedIcon: PhosphorIcon(PhosphorIconsFill.coffeeBean),
            label: 'Beans',
          ),
          NavigationDestination(
            icon: PhosphorIcon(PhosphorIconsRegular.coffee),
            selectedIcon: PhosphorIcon(PhosphorIconsFill.coffee),
            label: 'Brews',
          ),
          NavigationDestination(
            icon: PhosphorIcon(PhosphorIconsRegular.bookmarkSimple),
            selectedIcon: PhosphorIcon(PhosphorIconsFill.bookmarkSimple),
            label: 'Recipes',
          ),
          NavigationDestination(
            icon: PhosphorIcon(PhosphorIconsRegular.chartBar),
            selectedIcon: PhosphorIcon(PhosphorIconsFill.chartBar),
            label: 'Stats',
          ),
          NavigationDestination(
            icon: PhosphorIcon(PhosphorIconsRegular.flask),
            selectedIcon: PhosphorIcon(PhosphorIconsRegular.flask),
            label: 'Lab',
          ),
        ],
      ),
    );
  }
}
