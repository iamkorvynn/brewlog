import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../domain/logic/extraction_calculator.dart';
import '../../theme/brew_colors.dart';

/// One plotted point on the brew-control chart.
class BrewControlPoint {
  const BrewControlPoint({required this.eyPercent, required this.tdsPercent});
  final double eyPercent;
  final double tdsPercent;
}

/// Animated brew-control chart: extraction yield (x) vs strength/TDS (y),
/// with the ideal box shaded and brew-ratio diagonals (TDS = EY / ratio).
/// Espresso-strength points are clamped to the top edge with a ring marker.
class BrewControlChart extends StatelessWidget {
  const BrewControlChart({
    super.key,
    required this.points,
    this.highlightIndex,
    this.height = 240,
  });

  final List<BrewControlPoint> points;
  final int? highlightIndex;
  final double height;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Semantics(
      label: points.isEmpty
          ? 'Brew control chart, no readings plotted yet'
          : 'Brew control chart with ${points.length} readings. '
                'Latest extraction ${points.first.eyPercent.toStringAsFixed(1)} percent '
                'at ${points.first.tdsPercent.toStringAsFixed(2)} percent TDS.',
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: 1),
        duration: const Duration(milliseconds: 700),
        curve: Curves.easeOutCubic,
        builder: (context, progress, _) => SizedBox(
          height: height,
          width: double.infinity,
          child: CustomPaint(
            painter: _BrewControlPainter(
              points: points,
              highlightIndex: highlightIndex,
              progress: progress,
              isDark: isDark,
              labelStyle: Theme.of(context).textTheme.labelSmall!,
            ),
          ),
        ),
      ),
    );
  }
}

class _BrewControlPainter extends CustomPainter {
  _BrewControlPainter({
    required this.points,
    required this.highlightIndex,
    required this.progress,
    required this.isDark,
    required this.labelStyle,
  });

  final List<BrewControlPoint> points;
  final int? highlightIndex;
  final double progress;
  final bool isDark;
  final TextStyle labelStyle;

  static const double eyMin = 14;
  static const double eyMax = 26;
  static const double tdsMin = 0.8;
  static const double tdsMax = 1.8;

  @override
  void paint(Canvas canvas, Size size) {
    const leftPad = 34.0;
    const bottomPad = 22.0;
    const topPad = 8.0;
    const rightPad = 10.0;
    final plot = Rect.fromLTRB(
      leftPad,
      topPad,
      size.width - rightPad,
      size.height - bottomPad,
    );

    double x(double ey) =>
        plot.left + (ey - eyMin) / (eyMax - eyMin) * plot.width;
    double y(double tds) =>
        plot.bottom - (tds - tdsMin) / (tdsMax - tdsMin) * plot.height;

    final gridPaint = Paint()
      ..color = (isDark ? BrewColors.darkOutline : BrewColors.espressoOutline16)
      ..strokeWidth = 1;
    final axisColor = isDark
        ? BrewColors.darkOnSurfaceMuted
        : BrewColors.inkMuted;

    // Grid + axis labels.
    for (var ey = 14; ey <= 26; ey += 2) {
      canvas.drawLine(
        Offset(x(ey.toDouble()), plot.top),
        Offset(x(ey.toDouble()), plot.bottom),
        gridPaint,
      );
      _drawLabel(
        canvas,
        '$ey%',
        Offset(x(ey.toDouble()) - 10, plot.bottom + 5),
        axisColor,
      );
    }
    for (var tds = 0.9; tds <= 1.71; tds += 0.2) {
      canvas.drawLine(
        Offset(plot.left, y(tds)),
        Offset(plot.right, y(tds)),
        gridPaint,
      );
      _drawLabel(
        canvas,
        tds.toStringAsFixed(1),
        Offset(2, y(tds) - 6),
        axisColor,
      );
    }

    // Ratio diagonals TDS = EY / ratio for 1:12 .. 1:18.
    final diagPaint = Paint()
      ..color = (isDark ? BrewColors.darkCaramel : BrewColors.caramel)
          .withValues(alpha: 0.35)
      ..strokeWidth = 1;
    for (final ratio in [12, 14, 16, 18]) {
      final startEy = math.max(eyMin, tdsMin * ratio);
      final endEy = math.min(eyMax, tdsMax * ratio);
      if (endEy <= startEy) continue;
      canvas.drawLine(
        Offset(x(startEy), y(startEy / ratio)),
        Offset(x(endEy), y(endEy / ratio)),
        diagPaint,
      );
      _drawLabel(
        canvas,
        '1:$ratio',
        Offset(x(endEy) - 26, y(endEy / ratio) - 14),
        axisColor,
      );
    }

    // Ideal box.
    final idealRect = Rect.fromLTRB(
      x(ExtractionCalculator.idealEyMin),
      y(ExtractionCalculator.idealTdsMax),
      x(ExtractionCalculator.idealEyMax),
      y(ExtractionCalculator.idealTdsMin),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(idealRect, const Radius.circular(6)),
      Paint()
        ..color = (isDark ? BrewColors.darkSage : BrewColors.sage).withValues(
          alpha: 0.28,
        ),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(idealRect, const Radius.circular(6)),
      Paint()
        ..color = isDark ? BrewColors.darkSage : BrewColors.sageDeep
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4,
    );
    _drawLabel(
      canvas,
      'ideal',
      idealRect.topLeft + const Offset(5, 3),
      isDark ? BrewColors.darkSage : BrewColors.sageDeep,
    );

    // Points (staggered reveal by index).
    for (var i = 0; i < points.length; i++) {
      final p = points[i];
      final local = ((progress * (points.length + 2)) - i).clamp(0.0, 1.0);
      if (local <= 0) continue;
      final clampedEy = p.eyPercent.clamp(eyMin, eyMax);
      final clampedTds = p.tdsPercent.clamp(tdsMin, tdsMax);
      final centre = Offset(x(clampedEy), y(clampedTds));
      final highlighted = highlightIndex == i;
      final zone = ExtractionCalculator.classify(
        eyPercent: p.eyPercent,
        tdsPercent: p.tdsPercent,
      );
      final fill = zone == ExtractionZone.ideal
          ? (isDark ? BrewColors.darkSage : BrewColors.sageDeep)
          : (isDark ? BrewColors.darkBerry : BrewColors.berry);
      final radius = (highlighted ? 7.0 : 5.0) * local;
      canvas.drawCircle(
        centre,
        radius,
        Paint()..color = fill.withValues(alpha: 0.9 * local),
      );
      canvas.drawCircle(
        centre,
        radius,
        Paint()
          ..color = isDark ? BrewColors.darkBg : BrewColors.cream
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.6,
      );
      if (p.tdsPercent > tdsMax || p.eyPercent > eyMax || p.eyPercent < eyMin) {
        // Ring marks a clamped (off-chart) reading such as espresso.
        canvas.drawCircle(
          centre,
          radius + 3.5,
          Paint()
            ..color = fill.withValues(alpha: 0.7 * local)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.2,
        );
      }
    }
  }

  void _drawLabel(Canvas canvas, String text, Offset offset, Color color) {
    final painter = TextPainter(
      text: TextSpan(
        text: text,
        style: labelStyle.copyWith(color: color),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    painter.paint(canvas, offset);
  }

  @override
  bool shouldRepaint(_BrewControlPainter old) =>
      old.points != points ||
      old.progress != progress ||
      old.highlightIndex != highlightIndex ||
      old.isDark != isDark;
}
