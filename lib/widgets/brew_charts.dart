import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../domain/logic/stats_calculator.dart';
import '../domain/logic/unit_converter.dart';
import '../domain/models/app_preferences.dart';
import '../theme/brew_colors.dart';

/// Animated horizontal bar chart showing brews per method.
class MethodBarChart extends StatelessWidget {
  const MethodBarChart({
    super.key,
    required this.stats,
    this.duration = const Duration(milliseconds: 620),
  });

  final List<MethodStat> stats;
  final Duration duration;

  @override
  Widget build(BuildContext context) {
    if (stats.isEmpty) return const SizedBox.shrink();
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final reduce = MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    final series = isDark ? BrewColors.darkChartSeries : BrewColors.chartSeries;
    final maxCount =
        stats.fold<int>(1, (maxV, s) => s.brewCount > maxV ? s.brewCount : maxV);
    final trackColor =
        isDark ? BrewColors.darkSurfaceHighest : BrewColors.latteDeep;
    final textTheme = Theme.of(context).textTheme;

    Widget buildBars(double t) {
      return Column(
        children: List.generate(stats.length, (i) {
          final item = stats[i];
          final fraction = (item.brewCount / maxCount) * t;
          final barColor = series[i % series.length];
          return Padding(
            padding: EdgeInsets.only(bottom: i == stats.length - 1 ? 0 : 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        item.methodName,
                        style: textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Text(
                      '${item.brewCount}',
                      style: textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: isDark
                            ? BrewColors.darkCaramel
                            : BrewColors.caramelDeep,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                SizedBox(
                  height: 12,
                  width: double.infinity,
                  child: CustomPaint(
                    painter: _HorizontalBarPainter(
                      fraction: fraction,
                      barColor: barColor,
                      trackColor: trackColor,
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
      );
    }

    if (reduce) return buildBars(1.0);

    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: 1),
      duration: duration,
      curve: Curves.easeOutCubic,
      builder: (context, t, _) => buildBars(t),
    );
  }
}

class _HorizontalBarPainter extends CustomPainter {
  _HorizontalBarPainter({
    required this.fraction,
    required this.barColor,
    required this.trackColor,
  });

  final double fraction;
  final Color barColor;
  final Color trackColor;

  @override
  void paint(Canvas canvas, Size size) {
    final radius = Radius.circular(size.height / 2);
    canvas.drawRRect(
      RRect.fromRectAndRadius(Offset.zero & size, radius),
      Paint()..color = trackColor,
    );
    final fillW = (size.width * fraction.clamp(0.0, 1.0));
    if (fillW <= 1) return;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 0, math.max(fillW, size.height), size.height),
        radius,
      ),
      Paint()..color = barColor,
    );
  }

  @override
  bool shouldRepaint(covariant _HorizontalBarPainter oldDelegate) {
    return oldDelegate.fraction != fraction ||
        oldDelegate.barColor != barColor ||
        oldDelegate.trackColor != trackColor;
  }
}

/// Animated vertical bar chart for weekly/monthly coffee consumption.
class ConsumptionBarChart extends StatelessWidget {
  const ConsumptionBarChart({
    super.key,
    required this.buckets,
    required this.weightUnit,
    this.duration = const Duration(milliseconds: 680),
  });

  final List<PeriodConsumption> buckets;
  final WeightUnit weightUnit;
  final Duration duration;

  @override
  Widget build(BuildContext context) {
    if (buckets.isEmpty) return const SizedBox.shrink();
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final reduce = MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    final maxGrams = buckets.fold<double>(
      1,
      (maxV, b) => b.grams > maxV ? b.grams : maxV,
    );
    final barColor = isDark ? BrewColors.darkCaramel : BrewColors.caramel;
    final highlightColor = isDark ? BrewColors.cream : BrewColors.espresso;
    final trackColor =
        isDark ? BrewColors.darkSurfaceHighest : BrewColors.latteDeep;
    final muted = Theme.of(context).colorScheme.onSurfaceVariant;

    Widget buildChart(double t) {
      return SizedBox(
        height: 158,
        child: Column(
          children: [
            Expanded(
              child: CustomPaint(
                size: Size.infinite,
                painter: _VerticalBarsPainter(
                  values: buckets
                      .map((b) => (b.grams / maxGrams) * t)
                      .toList(growable: false),
                  barColor: barColor,
                  highlightColor: highlightColor,
                  trackColor: trackColor,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: buckets.map((b) {
                final valText = b.grams > 0
                    ? UnitConverter.formatWeight(
                        b.grams,
                        weightUnit,
                        compact: true,
                      )
                    : '—';
                return Expanded(
                  child: Column(
                    children: [
                      Text(
                        valText,
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              fontSize: 10,
                              letterSpacing: 0,
                              color: b.grams > 0
                                  ? Theme.of(context).colorScheme.onSurface
                                  : muted,
                            ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        b.label,
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              fontSize: 10,
                              letterSpacing: 0.2,
                              color: muted,
                            ),
                        maxLines: 1,
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      );
    }

    if (reduce) return buildChart(1.0);

    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: 1),
      duration: duration,
      curve: Curves.easeOutCubic,
      builder: (context, t, _) => buildChart(t),
    );
  }
}

class _VerticalBarsPainter extends CustomPainter {
  _VerticalBarsPainter({
    required this.values,
    required this.barColor,
    required this.highlightColor,
    required this.trackColor,
  });

  final List<double> values;
  final Color barColor;
  final Color highlightColor;
  final Color trackColor;

  @override
  void paint(Canvas canvas, Size size) {
    if (values.isEmpty) return;
    final slotW = size.width / values.length;
    final barW = math.min(slotW * 0.56, 30.0);
    final baselineY = size.height - 2;

    for (int i = 0; i < values.length; i++) {
      final centerX = slotW * i + slotW / 2;
      final left = centerX - barW / 2;
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(left, 0, barW, baselineY),
          const Radius.circular(8),
        ),
        Paint()..color = trackColor.withValues(alpha: 0.45),
      );
      final frac = values[i].clamp(0.0, 1.0);
      if (frac > 0.005) {
        final barH = math.max(baselineY * frac, 6.0);
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(left, baselineY - barH, barW, barH),
            const Radius.circular(8),
          ),
          Paint()..color = i == values.length - 1 ? highlightColor : barColor,
        );
      }
    }

    canvas.drawLine(
      Offset(0, baselineY),
      Offset(size.width, baselineY),
      Paint()
        ..color = trackColor
        ..strokeWidth = 1.5,
    );
  }

  @override
  bool shouldRepaint(covariant _VerticalBarsPainter oldDelegate) {
    return oldDelegate.values != values ||
        oldDelegate.barColor != barColor ||
        oldDelegate.highlightColor != highlightColor ||
        oldDelegate.trackColor != trackColor;
  }
}

/// Animated 0–5 rating comparison bar list (used for avg rating by method/bean).
class RatingComparisonBars extends StatelessWidget {
  const RatingComparisonBars({
    super.key,
    required this.entries,
    this.duration = const Duration(milliseconds: 620),
  });

  final List<({String label, double avgRating, int count})> entries;
  final Duration duration;

  @override
  Widget build(BuildContext context) {
    if (entries.isEmpty) return const SizedBox.shrink();
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final reduce = MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    final barColor = isDark ? BrewColors.darkBerry : BrewColors.berry;
    final trackColor =
        isDark ? BrewColors.darkSurfaceHighest : BrewColors.latteDeep;
    final textTheme = Theme.of(context).textTheme;

    Widget buildList(double t) {
      return Column(
        children: List.generate(entries.length, (i) {
          final e = entries[i];
          final frac = (e.avgRating / 5.0) * t;
          return Padding(
            padding: EdgeInsets.only(bottom: i == entries.length - 1 ? 0 : 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        '${e.label} (${e.count})',
                        style: textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Text(
                      '${e.avgRating.toStringAsFixed(1)} / 5',
                      style: textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: barColor,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                SizedBox(
                  height: 10,
                  width: double.infinity,
                  child: CustomPaint(
                    painter: _HorizontalBarPainter(
                      fraction: frac,
                      barColor: barColor,
                      trackColor: trackColor,
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
      );
    }

    if (reduce) return buildList(1.0);

    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: 1),
      duration: duration,
      curve: Curves.easeOutCubic,
      builder: (context, t, _) => buildList(t),
    );
  }
}
