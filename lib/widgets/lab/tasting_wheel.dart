import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../theme/brew_colors.dart';

/// Animated ring wheel showing flavour category shares from user entries.
/// Empty states should be handled by the parent screen.
class TastingWheel extends StatelessWidget {
  const TastingWheel({
    super.key,
    required this.categoryShares,
    this.size = 210,
  });

  /// Map of category name -> share in `[0, 1]`.
  final Map<String, double> categoryShares;
  final double size;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final palette = isDark
        ? BrewColors.darkChartSeries
        : BrewColors.chartSeries;
    final sorted = categoryShares.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    final topLabel = sorted.isEmpty
        ? 'no categories yet'
        : '${sorted.first.key} '
              '${(sorted.first.value * 100).round()} percent';

    return Semantics(
      label: sorted.isEmpty
          ? 'Tasting wheel, no flavour entries logged yet'
          : 'Tasting wheel with ${sorted.length} categories. '
                'Top category: $topLabel.',
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: 1),
        duration: const Duration(milliseconds: 700),
        curve: Curves.easeOutCubic,
        builder: (context, progress, _) => SizedBox(
          width: size,
          height: size,
          child: CustomPaint(
            painter: _TastingWheelPainter(
              entries: sorted,
              palette: palette,
              progress: progress,
              trackColor: isDark
                  ? BrewColors.darkSurfaceHigh
                  : BrewColors.latteDeep,
              textColor: isDark ? BrewColors.darkOnSurface : BrewColors.ink,
              mutedColor: isDark
                  ? BrewColors.darkOnSurfaceMuted
                  : BrewColors.inkMuted,
            ),
          ),
        ),
      ),
    );
  }
}

class _TastingWheelPainter extends CustomPainter {
  _TastingWheelPainter({
    required this.entries,
    required this.palette,
    required this.progress,
    required this.trackColor,
    required this.textColor,
    required this.mutedColor,
  });

  final List<MapEntry<String, double>> entries;
  final List<Color> palette;
  final double progress;
  final Color trackColor;
  final Color textColor;
  final Color mutedColor;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final stroke = size.shortestSide * 0.16;
    final radius = (size.shortestSide - stroke) / 2 - 4;
    final rect = Rect.fromCircle(center: center, radius: radius);

    // Background ring track.
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = trackColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke,
    );

    if (entries.isEmpty) return;

    var startAngle = -math.pi / 2;
    const gap = 0.03;
    final totalSweep = 2 * math.pi * progress;
    var used = 0.0;

    for (var i = 0; i < entries.length; i++) {
      final rawSweep = entries[i].value * 2 * math.pi;
      final remaining = math.max(0.0, totalSweep - used);
      final sweep = math.min(rawSweep, remaining);
      if (sweep <= 0) break;
      final drawSweep = math.max(0.0, sweep - (entries.length > 1 ? gap : 0));
      if (drawSweep > 0) {
        canvas.drawArc(
          rect,
          startAngle + (entries.length > 1 ? gap / 2 : 0),
          drawSweep,
          false,
          Paint()
            ..color = palette[i % palette.length]
            ..style = PaintingStyle.stroke
            ..strokeWidth = stroke
            ..strokeCap = StrokeCap.butt,
        );
      }
      startAngle += rawSweep;
      used += rawSweep;
    }

    // Center summary text: top category and share.
    final top = entries.first;
    final pctPainter = TextPainter(
      text: TextSpan(
        text: '${(top.value * 100).round()}%',
        style: TextStyle(
          fontSize: size.shortestSide * 0.14,
          fontWeight: FontWeight.w700,
          color: textColor,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    pctPainter.paint(
      canvas,
      center - Offset(pctPainter.width / 2, pctPainter.height * 0.72),
    );

    final catPainter = TextPainter(
      text: TextSpan(
        text: top.key,
        style: TextStyle(
          fontSize: size.shortestSide * 0.068,
          fontWeight: FontWeight.w500,
          color: mutedColor,
        ),
      ),
      textDirection: TextDirection.ltr,
      maxLines: 1,
      ellipsis: '…',
    )..layout(maxWidth: radius * 1.4);
    catPainter.paint(
      canvas,
      center + Offset(-catPainter.width / 2, pctPainter.height * 0.2),
    );
  }

  @override
  bool shouldRepaint(_TastingWheelPainter old) =>
      old.entries != entries ||
      old.progress != progress ||
      old.trackColor != trackColor ||
      old.textColor != textColor;
}
