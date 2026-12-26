import 'dart:async';
import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../theme/brew_colors.dart';
import 'phosphor_shim.dart';

/// Shared-axis-feel page transition combining fade with a gentle directional slide.
class BrewPageRoute<T> extends PageRouteBuilder<T> {
  BrewPageRoute({
    required WidgetBuilder builder,
    super.settings,
    bool slideFromBottom = false,
  }) : super(
          transitionDuration: const Duration(milliseconds: 280),
          reverseTransitionDuration: const Duration(milliseconds: 220),
          pageBuilder: (context, animation, secondaryAnimation) =>
              builder(context),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            final reduceMotion =
                MediaQuery.maybeOf(context)?.disableAnimations ?? false;
            if (reduceMotion) return child;

            final curved = CurvedAnimation(
              parent: animation,
              curve: Curves.easeOutCubic,
              reverseCurve: Curves.easeInCubic,
            );
            final beginOffset = slideFromBottom
                ? const Offset(0, 0.06)
                : const Offset(0.05, 0);
            return FadeTransition(
              opacity: curved,
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: beginOffset,
                  end: Offset.zero,
                ).animate(curved),
                child: child,
              ),
            );
          },
        );
}

/// Staggered fade + rise entrance that respects reduced-motion preferences.
class FadeSlideEntrance extends StatefulWidget {
  const FadeSlideEntrance({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.duration = const Duration(milliseconds: 300),
    this.offsetY = 14.0,
  });

  final Widget child;
  final Duration delay;
  final Duration duration;
  final double offsetY;

  @override
  State<FadeSlideEntrance> createState() => _FadeSlideEntranceState();
}

class _FadeSlideEntranceState extends State<FadeSlideEntrance>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _opacity;
  late final Animation<double> _shift;
  bool _started = false;
  Timer? _delayTimer;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration);
    final curved = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    );
    _opacity = curved;
    _shift = Tween<double>(begin: widget.offsetY, end: 0).animate(curved);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    final reduce = MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    if (reduce) {
      _controller.value = 1.0;
    } else if (widget.delay == Duration.zero) {
      _controller.forward();
    } else {
      _delayTimer = Timer(widget.delay, () {
        if (mounted) _controller.forward();
      });
    }
  }

  @override
  void dispose() {
    _delayTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Opacity(
          opacity: _opacity.value,
          child: Transform.translate(
            offset: Offset(0, _shift.value),
            child: child,
          ),
        );
      },
      child: widget.child,
    );
  }
}

/// Smoothly counts integer values up or down.
class AnimatedCounter extends StatelessWidget {
  const AnimatedCounter({
    super.key,
    required this.value,
    this.style,
    this.suffix = '',
    this.prefix = '',
    this.duration = const Duration(milliseconds: 500),
  });

  final int value;
  final TextStyle? style;
  final String suffix;
  final String prefix;
  final Duration duration;

  @override
  Widget build(BuildContext context) {
    final reduce = MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    if (reduce) {
      return Text('$prefix$value$suffix', style: style);
    }
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(end: value.toDouble()),
      duration: duration,
      curve: Curves.easeOutCubic,
      builder: (context, current, _) {
        return Text('$prefix${current.round()}$suffix', style: style);
      },
    );
  }
}

/// Smoothly animates a decimal metric (e.g., average rating, ratio, grams/oz).
class AnimatedDoubleCounter extends StatelessWidget {
  const AnimatedDoubleCounter({
    super.key,
    required this.value,
    required this.formatter,
    this.style,
    this.duration = const Duration(milliseconds: 480),
  });

  final double value;
  final String Function(double) formatter;
  final TextStyle? style;
  final Duration duration;

  @override
  Widget build(BuildContext context) {
    final reduce = MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    if (reduce) {
      return Text(formatter(value), style: style);
    }
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(end: value),
      duration: duration,
      curve: Curves.easeOutCubic,
      builder: (context, current, _) => Text(formatter(current), style: style),
    );
  }
}

/// Animated circular freshness ring sweeping from Sage → Caramel → Berry.
class AnimatedFreshnessRing extends StatelessWidget {
  const AnimatedFreshnessRing({
    super.key,
    required this.progress,
    this.size = 104,
    this.strokeWidth = 10,
    this.trackColor,
    this.startColor,
    this.endColor,
    this.child,
    this.duration = const Duration(milliseconds: 700),
  });

  final double progress;
  final double size;
  final double strokeWidth;
  final Color? trackColor;
  final Color? startColor;
  final Color? endColor;
  final Widget? child;
  final Duration duration;

  @override
  Widget build(BuildContext context) {
    final clamped = progress.clamp(0.0, 1.0);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final reduce = MediaQuery.maybeOf(context)?.disableAnimations ?? false;

    final track = trackColor ??
        (isDark ? BrewColors.darkSurfaceHighest : BrewColors.latteDeep);
    final cStart = startColor ?? BrewColors.sage;
    final cEnd = endColor ??
        (clamped > 0.52
            ? BrewColors.sage
            : clamped > 0.22
                ? BrewColors.caramel
                : BrewColors.berry);

    Widget buildPaint(double animatedValue) {
      return SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          painter: _FreshnessRingPainter(
            progress: animatedValue,
            strokeWidth: strokeWidth,
            trackColor: track,
            startColor: cStart,
            endColor: cEnd,
          ),
          child: Center(child: child),
        ),
      );
    }

    if (reduce) return buildPaint(clamped);

    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: clamped),
      duration: duration,
      curve: Curves.easeOutCubic,
      builder: (context, value, _) => buildPaint(value),
    );
  }
}

class _FreshnessRingPainter extends CustomPainter {
  _FreshnessRingPainter({
    required this.progress,
    required this.strokeWidth,
    required this.trackColor,
    required this.startColor,
    required this.endColor,
  });

  final double progress;
  final double strokeWidth;
  final Color trackColor;
  final Color startColor;
  final Color endColor;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (math.min(size.width, size.height) - strokeWidth) / 2;
    final rect = Rect.fromCircle(center: center, radius: radius);

    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, trackPaint);

    if (progress <= 0.001) return;

    final sweep = 2 * math.pi * progress;
    final gradient = SweepGradient(
      startAngle: 0,
      endAngle: 2 * math.pi,
      colors: [startColor, endColor, startColor],
      transform: const GradientRotation(-math.pi / 2),
    );

    final progressPaint = Paint()
      ..shader = gradient.createShader(rect)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(rect, -math.pi / 2, sweep, false, progressPaint);
  }

  @override
  bool shouldRepaint(covariant _FreshnessRingPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.strokeWidth != strokeWidth ||
        oldDelegate.trackColor != trackColor ||
        oldDelegate.startColor != startColor ||
        oldDelegate.endColor != endColor;
  }
}

/// Tactile press-scale micro-interaction.
class BouncyPress extends StatefulWidget {
  const BouncyPress({
    super.key,
    required this.child,
    this.onTap,
    this.onLongPress,
    this.scaleDown = 0.97,
  });

  final Widget child;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final double scaleDown;

  @override
  State<BouncyPress> createState() => _BouncyPressState();
}

class _BouncyPressState extends State<BouncyPress> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final reduce = MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    final scale = (_pressed && !reduce) ? widget.scaleDown : 1.0;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown:
          widget.onTap == null ? null : (_) => setState(() => _pressed = true),
      onTapUp:
          widget.onTap == null ? null : (_) => setState(() => _pressed = false),
      onTapCancel:
          widget.onTap == null ? null : () => setState(() => _pressed = false),
      onTap: widget.onTap,
      onLongPress: widget.onLongPress,
      child: AnimatedScale(
        scale: scale,
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOutCubic,
        child: widget.child,
      ),
    );
  }
}

/// Gentle vertical float loop for empty-state and onboarding artwork.
class GentleFloat extends StatefulWidget {
  const GentleFloat({
    super.key,
    required this.child,
    this.amplitude = 5.0,
    this.duration = const Duration(milliseconds: 3000),
  });

  final Widget child;
  final double amplitude;
  final Duration duration;

  @override
  State<GentleFloat> createState() => _GentleFloatState();
}

class _GentleFloatState extends State<GentleFloat>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final reduce = MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    if (reduce) {
      _controller.stop();
      _controller.value = 0;
    } else if (!_controller.isAnimating) {
      _controller.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final offset =
            math.sin(_controller.value * math.pi) * -widget.amplitude;
        return Transform.translate(offset: Offset(0, offset), child: child);
      },
      child: widget.child,
    );
  }
}

/// Subtle horizontal shake triggered when inline validation fails on submit.
class ShakingField extends StatefulWidget {
  const ShakingField({
    super.key,
    required this.triggerCount,
    required this.child,
  });

  final int triggerCount;
  final Widget child;

  @override
  State<ShakingField> createState() => _ShakingFieldState();
}

class _ShakingFieldState extends State<ShakingField>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
  }

  @override
  void didUpdateWidget(covariant ShakingField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.triggerCount > oldWidget.triggerCount) {
      final reduce = MediaQuery.maybeOf(context)?.disableAnimations ?? false;
      if (!reduce) {
        _controller.forward(from: 0);
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final dx = math.sin(_controller.value * math.pi * 4) *
            6.0 *
            (1.0 - _controller.value);
        return Transform.translate(offset: Offset(dx, 0), child: child);
      },
      child: widget.child,
    );
  }
}

/// Read-only star row supporting full and half stars in Berry/Caramel.
class StarRatingDisplay extends StatelessWidget {
  const StarRatingDisplay({
    super.key,
    required this.rating,
    this.size = 16,
    this.color,
    this.emptyColor,
  });

  final double rating;
  final double size;
  final Color? color;
  final Color? emptyColor;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final fillColor =
        color ?? (isDark ? BrewColors.darkCaramel : BrewColors.berry);
    final muted = emptyColor ??
        (isDark ? BrewColors.darkSurfaceHighest : BrewColors.latteDeep);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (index) {
        final starNum = index + 1;
        final icon = rating >= starNum
            ? PhosphorIconsFill.star
            : rating >= starNum - 0.5
                ? PhosphorIconsFill.starHalf
                : PhosphorIconsRegular.star;
        final starColor = rating >= starNum - 0.5 ? fillColor : muted;
        return Padding(
          padding: const EdgeInsets.only(right: 2),
          child: PhosphorIcon(icon, size: size, color: starColor),
        );
      }),
    );
  }
}

/// Interactive spring-animated rating picker supporting half-star increments.
class StarRatingPicker extends StatelessWidget {
  const StarRatingPicker({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final double? value;
  final ValueChanged<double?> onChanged;

  static const List<double> _steps = [
    1.0,
    1.5,
    2.0,
    2.5,
    3.0,
    3.5,
    4.0,
    4.5,
    5.0,
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = isDark ? BrewColors.darkCaramel : BrewColors.berry;
    final muted =
        isDark ? BrewColors.darkSurfaceHighest : BrewColors.latteDeep;
    final current = value ?? 0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            ...List.generate(5, (index) {
              final starNum = index + 1;
              final active = current >= starNum - 0.5;
              final icon = current >= starNum
                  ? PhosphorIconsFill.star
                  : current >= starNum - 0.5
                      ? PhosphorIconsFill.starHalf
                      : PhosphorIconsRegular.star;
              return BouncyPress(
                scaleDown: 0.85,
                onTap: () {
                  if (current == starNum.toDouble()) {
                    onChanged(starNum - 0.5);
                  } else if (current == starNum - 0.5) {
                    onChanged(null);
                  } else {
                    onChanged(starNum.toDouble());
                  }
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
                  child: AnimatedScale(
                    scale: active ? 1.12 : 1.0,
                    duration: const Duration(milliseconds: 220),
                    curve: Curves.easeOutBack,
                    child: PhosphorIcon(
                      icon,
                      size: 32,
                      color: active ? accent : muted,
                    ),
                  ),
                ),
              );
            }),
            const SizedBox(width: 8),
            Text(
              value == null ? 'Unrated' : value!.toStringAsFixed(1),
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: value == null
                        ? Theme.of(context).colorScheme.onSurfaceVariant
                        : accent,
                  ),
            ),
            if (value != null) ...[
              const Spacer(),
              TextButton(
                onPressed: () => onChanged(null),
                child: const Text('Clear'),
              ),
            ],
          ],
        ),
        const SizedBox(height: 6),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: _steps.map((step) {
              final selected = value == step;
              return Padding(
                padding: const EdgeInsets.only(right: 6),
                child: ChoiceChip(
                  label: Text(
                    step % 1 == 0
                        ? '${step.toInt()}.0'
                        : step.toStringAsFixed(1),
                  ),
                  selected: selected,
                  onSelected: (on) => onChanged(on ? step : null),
                  visualDensity: VisualDensity.compact,
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

/// Uppercase-ish tracked eyebrow label matching DESIGN.md §3.
class EyebrowLabel extends StatelessWidget {
  const EyebrowLabel(
    this.text, {
    super.key,
    this.color,
  });

  final String text;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.labelSmall;
    return Text(
      text.toUpperCase(),
      style: style?.copyWith(
        color: color ?? Theme.of(context).colorScheme.onSurfaceVariant,
      ),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
  }
}
