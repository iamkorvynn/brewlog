import 'package:material_ui/material_ui.dart';

import '../state/brewlog_controller.dart';
import '../theme/brew_colors.dart';
import '../widgets/animated_primitives.dart';
import '../widgets/brew_illustrations.dart';
import '../widgets/phosphor_shim.dart';
import 'app_shell.dart';

/// Four-step first-run onboarding persisted in SQLite (`onboardingCompleted`).
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _pageIndex = 0;
  double _pageOffset = 0;

  static const List<
    ({BrewIllustrationKind art, String eyebrow, String title, String body})
  >
  _steps = [
    (
      art: BrewIllustrationKind.beans,
      eyebrow: 'Step 1 of 4',
      title: 'Track your beans',
      body: 'Log each bag with roast date, origin, and weight. BrewLog monitors freshness windows and deducts every dose automatically.',
    ),
    (
      art: BrewIllustrationKind.pourOver,
      eyebrow: 'Step 2 of 4',
      title: 'Dial in every brew',
      body: 'Create your own brew methods, capture dose, yield, water temp, grind setting, and time with live 1:X ratio calculation.',
    ),
    (
      art: BrewIllustrationKind.tasting,
      eyebrow: 'Step 3 of 4',
      title: 'Taste, rate, repeat',
      body: 'Save tasting notes, flavour tags, and half-star ratings. Turn winning cups into reusable recipes and spot your trends.',
    ),
    (
      art: BrewIllustrationKind.stats,
      eyebrow: 'Step 4 of 4',
      title: 'Enter the Brew Lab',
      body: 'Extraction charts, grinder logs, water recipes, guided timers, forecasts, and cost analytics — a dialling-in workbench on your own data.',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _pageController.addListener(() {
      if (mounted) {
        setState(() {
          _pageOffset = _pageController.hasClients
              ? (_pageController.page ?? _pageIndex.toDouble())
              : _pageIndex.toDouble();
        });
      }
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    final controller = BrewLogScope.of(context);
    await controller.completeOnboarding();
    if (!mounted) return;
    Navigator.of(context)
        .pushReplacement(BrewPageRoute<void>(builder: (_) => const AppShell()));
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isLast = _pageIndex == _steps.length - 1;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Row(
                children: [
                  Text(
                    'BrewLog',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontFamily: 'Lora',
                      color: isDark ? BrewColors.cream : BrewColors.espresso,
                    ),
                  ),
                  const Spacer(),
                  TextButton(onPressed: _finish, child: const Text('Skip')),
                ],
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _steps.length,
                onPageChanged: (idx) => setState(() => _pageIndex = idx),
                itemBuilder: (context, index) {
                  final step = _steps[index];
                  final delta = (index - _pageOffset).clamp(-1.0, 1.0);
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 28),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Transform.translate(
                          offset: Offset(delta * 36, 0),
                          child: GentleFloat(
                            amplitude: 5,
                            child: BrewIllustration(kind: step.art, size: 220),
                          ),
                        ),
                        const SizedBox(height: 30),
                        EyebrowLabel(
                          step.eyebrow,
                          color: isDark
                              ? BrewColors.darkCaramel
                              : BrewColors.caramelDeep,
                        ),
                        const SizedBox(height: 10),
                        Text(
                          step.title,
                          style: Theme.of(context).textTheme.displayMedium,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          step.body,
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(
                                color: Theme.of(context)
                                    .colorScheme
                                    .onSurfaceVariant,
                              ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
              child: Row(
                children: [
                  Row(
                    children: List.generate(_steps.length, (i) {
                      final active = i == _pageIndex;
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 240),
                        curve: Curves.easeOutCubic,
                        margin: const EdgeInsets.only(right: 8),
                        height: 8,
                        width: active ? 28 : 8,
                        decoration: BoxDecoration(
                          color: active
                              ? (isDark
                                    ? BrewColors.darkCaramel
                                    : BrewColors.espresso)
                              : (isDark
                                    ? BrewColors.darkSurfaceHighest
                                    : BrewColors.latteDeep),
                          borderRadius: BorderRadius.circular(999),
                        ),
                      );
                    }),
                  ),
                  const Spacer(),
                  FilledButton.icon(
                    onPressed: isLast
                        ? _finish
                        : () => _pageController.nextPage(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeOutCubic,
                          ),
                    icon: PhosphorIcon(
                      isLast
                          ? PhosphorIconsBold.check
                          : PhosphorIconsBold.arrowRight,
                      size: 18,
                      color: Theme.of(context).colorScheme.onPrimary,
                    ),
                    label: Text(isLast ? 'Get started' : 'Next'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
