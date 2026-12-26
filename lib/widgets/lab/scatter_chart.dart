import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../theme/brew_colors.dart';

/// Animated scatter plot with least-squares trend line, for rating
/// correlation exploration.
class ScatterChart extends StatelessWidget {
  const ScatterChart({
    super.key,
    required this.points,
    required this.xLabel,
    this.height = 200,
  });

  final List<({double x, double y})> points;
  final String xLabel;
  final double height;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Semantics(
      label: points.isEmpty
          ? 'Scatter chart of rating vs $xLabel, no data'
          : 'Scatter chart of rating vs $xLabel with ${points.length} brews',
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: 1),
        duration: const Duration(milliseconds: 650),
        curve: Curves.easeOutCubic,
        builder: (context, progress, _) => SizedBox(
          height: height,
          width: double.infinity,
          child: CustomPaint(
            painter: _ScatterPainter(
              points: points,
              progress: progress,
              isDark: isDark,
              labelStyle: Theme.of(context).textTheme.labelSmall!,
              xLabel: xLabel,
            ),
          ),
        ),
      ),
    );
  }
}

class _ScatterPainter extends CustomPainter {
  _ScatterPainter({
    required this.points,
    required this.progress,
    required this.isDark,
    required this.labelStyle,
    required this.xLabel,
  });

  final List<({double x, double y})> points;
  final double progress;
  final bool isDark;
  final TextStyle labelStyle;
  final String xLabel;

  @override
  void paint(Canvas canvas, Size size) {
    const leftPad = 28.0;
    const bottomPad = 26.0;
    const topPad = 8.0;
    const rightPad = 10.0;
    final plot = Rect.fromLTRB(
      leftPad,
      topPad,
      size.width - rightPad,
      size.height - bottomPad,
    );
    if (points.isEmpty) return;
    var minX = points.map((p) => p.x).reduce(math.min);
    var maxX = points.map((p) => p.x).reduce(math.max);
    if (maxX - minX < 0.001) {
      minX -= 1;
      maxX += 1;
    }
    const minY = 0.5;
    const maxY = 5.5;
    double x(double v) => plot.left + (v - minX) / (maxX - minX) * plot.width;
    double y(double v) =>
        plot.bottom - (v - minY) / (maxY - minY) * plot.height;

    final gridPaint = Paint()
      ..color = isDark ? BrewColors.darkOutline : BrewColors.espressoOutline16
      ..strokeWidth = 1;
    final axisColor = isDark
        ? BrewColors.darkOnSurfaceMuted
        : BrewColors.inkMuted;
    for (var rating = 1; rating <= 5; rating++) {
      canvas.drawLine(
        Offset(plot.left, y(rating.toDouble())),
        Offset(plot.right, y(rating.toDouble())),
        gridPaint,
      );
      _label(canvas, '$rating', Offset(8, y(rating.toDouble()) - 6), axisColor);
    }
    _label(
      canvas,
      minX.toStringAsFixed(1),
      Offset(plot.left, plot.bottom + 6),
      axisColor,
    );
    _label(
      canvas,
      maxX.toStringAsFixed(1),
      Offset(plot.right - 30, plot.bottom + 6),
      axisColor,
    );
    _label(
      canvas,
      xLabel,
      Offset(plot.center.dx - 40, plot.bottom + 6),
      axisColor,
    );

    // Trend line (least squares), drawn progressively.
    final n = points.length;
    final meanX = points.fold(0.0, (s, p) => s + p.x) / n;
    final meanY = points.fold(0.0, (s, p) => s + p.y) / n;
    var cov = 0.0;
    var varX = 0.0;
    for (final p in points) {
      cov += (p.x - meanX) * (p.y - meanY);
      varX += (p.x - meanX) * (p.x - meanX);
    }
    if (varX > 0) {
      final slope = cov / varX;
      final intercept = meanY - slope * meanX;
      final start = Offset(x(minX), y(slope * minX + intercept));
      final endX = minX + (maxX - minX) * progress;
      final end = Offset(x(endX), y(slope * endX + intercept));
      canvas.save();
      canvas.clipRect(plot);
      canvas.drawLine(
        start,
        end,
        Paint()
          ..color = isDark ? BrewColors.darkCaramel : BrewColors.caramelDeep
          ..strokeWidth = 2,
      );
      canvas.restore();
    }

    for (var i = 0; i < points.length; i++) {
      final local = ((progress * (points.length + 2)) - i).clamp(0.0, 1.0);
      if (local <= 0) continue;
      final centre = Offset(x(points[i].x), y(points[i].y.clamp(minY, maxY)));
      canvas.drawCircle(
        centre,
        5 * local,
        Paint()
          ..color = (isDark ? BrewColors.darkSage : BrewColors.sageDeep)
              .withValues(alpha: 0.85 * local),
      );
      canvas.drawCircle(
        centre,
        5 * local,
        Paint()
          ..color = isDark ? BrewColors.darkBg : BrewColors.cream
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.4,
      );
    }
  }

  void _label(Canvas canvas, String text, Offset offset, Color color) {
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
  bool shouldRepaint(_ScatterPainter old) =>
      old.points != points || old.progress != progress || old.isDark != isDark;
}
