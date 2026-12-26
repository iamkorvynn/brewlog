import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../state/brewlog_controller.dart';
import '../theme/brew_colors.dart';
import '../widgets/animated_primitives.dart';
import '../widgets/brew_illustrations.dart';
import 'app_shell.dart';
import 'onboarding_screen.dart';

/// Animated Splash screen: cup mark draws in with Caramel steam, wordmark
/// letters stagger gently, then auto-advances to onboarding or the main shell.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  Timer? _advanceTimer;
  bool _navigated = false;

  static const _wordmark = 'BrewLog';

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1150),
    )..forward();
    _advanceTimer = Timer(const Duration(milliseconds: 1450), _tryAdvance);
  }

  void _tryAdvance() {
    if (!mounted || _navigated) return;
    final controller = BrewLogScope.of(context);
    if (!controller.isLoaded) {
      controller.refresh().whenComplete(() {
        if (mounted) _navigateNow();
      });
      return;
    }
    _navigateNow();
  }

  void _navigateNow() {
    if (!mounted || _navigated) return;
    _navigated = true;
    final controller = BrewLogScope.of(context);
    final destination = controller.preferences.onboardingCompleted
        ? const AppShell()
        : const OnboardingScreen();
    Navigator.of(context).pushReplacement(
      BrewPageRoute<void>(builder: (_) => destination),
    );
  }

  @override
  void dispose() {
    _advanceTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textStyle = Theme.of(context).textTheme.displayLarge?.copyWith(
          color: isDark ? BrewColors.cream : BrewColors.espresso,
          letterSpacing: -0.4,
        );

    return Scaffold(
      backgroundColor: isDark ? BrewColors.darkBg : BrewColors.cream,
      body: SafeArea(
        child: Center(
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, _) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CoffeeCupMark(
                    progress: _controller.value,
                    size: 132,
                    isDark: isDark,
                  ),
                  const SizedBox(height: 18),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: List.generate(_wordmark.length, (i) {
                      final start = (0.32 + i * 0.065).clamp(0.0, 0.9);
                      final end = (start + 0.25).clamp(0.0, 1.0);
                      final local =
                          ((_controller.value - start) / (end - start))
                              .clamp(0.0, 1.0);
                      final curved = Curves.easeOutCubic.transform(local);
                      return Opacity(
                        opacity: curved,
                        child: Transform.translate(
                          offset: Offset(0, (1 - curved) * 14),
                          child: Text(_wordmark[i], style: textStyle),
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 8),
                  Opacity(
                    opacity: ((_controller.value - 0.65) / 0.35).clamp(0.0, 1.0),
                    child: Text(
                      'Offline coffee brewing journal',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: isDark
                                ? BrewColors.darkOnSurfaceMuted
                                : BrewColors.inkMuted,
                          ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
