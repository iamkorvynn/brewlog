import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../theme/brew_colors.dart';

/// Hand-painted coffee cup mark with animated Caramel steam strokes for Splash.
class CoffeeCupMark extends StatelessWidget {
  const CoffeeCupMark({
    super.key,
    required this.progress,
    this.size = 112,
    this.isDark = false,
  });

  /// Animation progress from 0.0 (hidden) to 1.0 (fully drawn).
  final double progress;
  final double size;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _CoffeeCupPainter(progress: progress, isDark: isDark),
      ),
    );
  }
}

class _CoffeeCupPainter extends CustomPainter {
  _CoffeeCupPainter({required this.progress, required this.isDark});

  final double progress;
  final bool isDark;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final cupT = (progress / 0.55).clamp(0.0, 1.0);
    final steamT = ((progress - 0.35) / 0.65).clamp(0.0, 1.0);

    final primary = isDark ? BrewColors.cream : BrewColors.espresso;
    final accent = isDark ? BrewColors.darkCaramel : BrewColors.caramel;
    final saucerTint = isDark ? BrewColors.darkSurfaceHigh : BrewColors.latte;

    // Warm backing disc
    final bgPaint = Paint()..color = saucerTint;
    canvas.drawCircle(
      Offset(w * 0.5, h * 0.54),
      w * 0.40 * Curves.easeOutBack.transform(cupT),
      bgPaint,
    );

    canvas.save();
    canvas.translate(w * 0.5, h * 0.62);
    final cupScale = 0.72 + 0.28 * Curves.easeOutBack.transform(cupT);
    canvas.scale(cupScale);
    canvas.translate(-w * 0.5, -h * 0.62);

    // Saucer ellipse
    final saucerPaint = Paint()
      ..color = primary
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.042
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      Offset(w * 0.24, h * 0.78),
      Offset(w * 0.72, h * 0.78),
      saucerPaint,
    );

    // Cup body
    final cupPath = Path()
      ..moveTo(w * 0.27, h * 0.46)
      ..lineTo(w * 0.69, h * 0.46)
      ..lineTo(w * 0.66, h * 0.63)
      ..quadraticBezierTo(w * 0.64, h * 0.75, w * 0.48, h * 0.75)
      ..quadraticBezierTo(w * 0.32, h * 0.75, w * 0.30, h * 0.63)
      ..close();
    canvas.drawPath(cupPath, Paint()..color = primary);

    // Caramel crema stripe near rim
    final rimPaint = Paint()
      ..color = accent
      ..strokeWidth = w * 0.04
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      Offset(w * 0.33, h * 0.52),
      Offset(w * 0.63, h * 0.52),
      rimPaint,
    );

    // Handle
    final handlePaint = Paint()
      ..color = primary
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.055
      ..strokeCap = StrokeCap.round;
    final handlePath = Path()
      ..moveTo(w * 0.67, h * 0.50)
      ..cubicTo(
        w * 0.84,
        h * 0.49,
        w * 0.84,
        h * 0.68,
        w * 0.65,
        h * 0.67,
      );
    canvas.drawPath(handlePath, handlePaint);
    canvas.restore();

    // Animated steam wisps drawn along path metrics
    if (steamT > 0.01) {
      final steamPaint = Paint()
        ..color = accent
        ..style = PaintingStyle.stroke
        ..strokeWidth = w * 0.036
        ..strokeCap = StrokeCap.round;

      final xs = [w * 0.38, w * 0.48, w * 0.58];
      for (int i = 0; i < xs.length; i++) {
        final localT = ((steamT - i * 0.14) / 0.72).clamp(0.0, 1.0);
        if (localT <= 0) continue;
        final x = xs[i];
        final topY = i == 1 ? h * 0.14 : h * 0.20;
        final path = Path()
          ..moveTo(x, h * 0.40)
          ..quadraticBezierTo(x - w * 0.045, h * 0.33, x, (h * 0.40 + topY) / 2)
          ..quadraticBezierTo(x + w * 0.045, topY + h * 0.05, x, topY);
        for (final metric in path.computeMetrics()) {
          final extracted = metric.extractPath(0, metric.length * localT);
          canvas.drawPath(extracted, steamPaint);
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant _CoffeeCupPainter oldDelegate) {
    return oldDelegate.progress != progress || oldDelegate.isDark != isDark;
  }
}

/// Hand-painted illustrations in the locked palette for onboarding and empty states.
enum BrewIllustrationKind { beans, pourOver, tasting, methods, stats }

class BrewIllustration extends StatelessWidget {
  const BrewIllustration({
    super.key,
    required this.kind,
    this.size = 160,
  });

  final BrewIllustrationKind kind;
  final double size;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return SizedBox(
      width: size,
      height: size * 0.84,
      child: CustomPaint(
        painter: _BrewIllustrationPainter(kind: kind, isDark: isDark),
      ),
    );
  }
}

class _BrewIllustrationPainter extends CustomPainter {
  _BrewIllustrationPainter({required this.kind, required this.isDark});

  final BrewIllustrationKind kind;
  final bool isDark;

  Color get _primary => isDark ? BrewColors.cream : BrewColors.espresso;
  Color get _surface => isDark ? BrewColors.darkSurfaceHigh : BrewColors.latte;
  Color get _surfaceDeep =>
      isDark ? BrewColors.darkSurfaceHighest : BrewColors.latteDeep;
  Color get _caramel => isDark ? BrewColors.darkCaramel : BrewColors.caramel;
  Color get _sage => isDark ? BrewColors.darkSage : BrewColors.sage;
  Color get _berry => isDark ? BrewColors.darkBerry : BrewColors.berry;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Soft organic backdrop blob
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(w * 0.5, h * 0.55),
        width: w * 0.86,
        height: h * 0.72,
      ),
      Paint()..color = _surface,
    );

    switch (kind) {
      case BrewIllustrationKind.beans:
        _paintBeans(canvas, w, h);
      case BrewIllustrationKind.pourOver:
        _paintPourOver(canvas, w, h);
      case BrewIllustrationKind.tasting:
        _paintTasting(canvas, w, h);
      case BrewIllustrationKind.methods:
        _paintMethods(canvas, w, h);
      case BrewIllustrationKind.stats:
        _paintStats(canvas, w, h);
    }
  }

  void _paintBeans(Canvas canvas, double w, double h) {
    // Coffee bag silhouette
    final bag = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.30, h * 0.16, w * 0.40, h * 0.62),
      const Radius.circular(14),
    );
    canvas.drawRRect(bag, Paint()..color = _primary);

    // Folded top band
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.28, h * 0.14, w * 0.44, h * 0.11),
        const Radius.circular(8),
      ),
      Paint()..color = _caramel,
    );

    // Label panel
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.36, h * 0.36, w * 0.28, h * 0.28),
        const Radius.circular(8),
      ),
      Paint()..color = isDark ? BrewColors.darkBg : BrewColors.cream,
    );

    // Label bean glyph
    _drawBean(
      canvas,
      Offset(w * 0.50, h * 0.50),
      w * 0.06,
      h * 0.08,
      -0.35,
      _caramel,
      isDark ? BrewColors.darkBg : BrewColors.cream,
    );

    // Floating side beans
    _drawBean(
      canvas,
      Offset(w * 0.20, h * 0.64),
      w * 0.06,
      h * 0.085,
      0.5,
      _caramel,
      _primary,
    );
    _drawBean(
      canvas,
      Offset(w * 0.78, h * 0.32),
      w * 0.055,
      h * 0.075,
      -0.6,
      _sage,
      _surface,
    );
  }

  void _drawBean(
    Canvas canvas,
    Offset center,
    double rx,
    double ry,
    double angle,
    Color fill,
    Color seamColor,
  ) {
    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(angle);
    canvas.drawOval(
      Rect.fromCenter(center: Offset.zero, width: rx * 2, height: ry * 2),
      Paint()..color = fill,
    );
    final seam = Path()
      ..moveTo(0, -ry * 0.78)
      ..quadraticBezierTo(-rx * 0.38, -ry * 0.2, 0, 0)
      ..quadraticBezierTo(rx * 0.38, ry * 0.2, 0, ry * 0.78);
    canvas.drawPath(
      seam,
      Paint()
        ..color = seamColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0
        ..strokeCap = StrokeCap.round,
    );
    canvas.restore();
  }

  void _paintPourOver(Canvas canvas, double w, double h) {
    // Carafe base
    final carafe = Path()
      ..moveTo(w * 0.36, h * 0.44)
      ..lineTo(w * 0.64, h * 0.44)
      ..lineTo(w * 0.70, h * 0.76)
      ..quadraticBezierTo(w * 0.50, h * 0.82, w * 0.30, h * 0.76)
      ..close();
    canvas.drawPath(carafe, Paint()..color = _surfaceDeep);
    canvas.drawPath(
      carafe,
      Paint()
        ..color = _primary
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3.0,
    );

    // Liquid inside carafe
    final liquid = Path()
      ..moveTo(w * 0.33, h * 0.60)
      ..quadraticBezierTo(w * 0.50, h * 0.56, w * 0.67, h * 0.60)
      ..lineTo(w * 0.69, h * 0.75)
      ..quadraticBezierTo(w * 0.50, h * 0.80, w * 0.31, h * 0.75)
      ..close();
    canvas.drawPath(liquid, Paint()..color = _caramel);

    // Cone dripper
    final dripper = Path()
      ..moveTo(w * 0.30, h * 0.22)
      ..lineTo(w * 0.70, h * 0.22)
      ..lineTo(w * 0.56, h * 0.45)
      ..lineTo(w * 0.44, h * 0.45)
      ..close();
    canvas.drawPath(dripper, Paint()..color = _primary);

    // Collar
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.33, h * 0.43, w * 0.34, h * 0.05),
        const Radius.circular(6),
      ),
      Paint()..color = _sage,
    );

    // Falling drip
    canvas.drawCircle(Offset(w * 0.50, h * 0.53), 4.0, Paint()..color = _caramel);
    // Floating accent dot
    canvas.drawCircle(Offset(w * 0.20, h * 0.34), 6.0, Paint()..color = _sage);
    canvas.drawCircle(Offset(w * 0.80, h * 0.28), 5.0, Paint()..color = _berry);
  }

  void _paintTasting(Canvas canvas, double w, double h) {
    // Saucer + cup
    canvas.drawLine(
      Offset(w * 0.26, h * 0.76),
      Offset(w * 0.74, h * 0.76),
      Paint()
        ..color = _primary
        ..strokeWidth = 5
        ..strokeCap = StrokeCap.round,
    );
    final cup = Path()
      ..moveTo(w * 0.32, h * 0.44)
      ..lineTo(w * 0.68, h * 0.44)
      ..lineTo(w * 0.65, h * 0.62)
      ..quadraticBezierTo(w * 0.63, h * 0.73, w * 0.50, h * 0.73)
      ..quadraticBezierTo(w * 0.37, h * 0.73, w * 0.35, h * 0.62)
      ..close();
    canvas.drawPath(cup, Paint()..color = _primary);

    // Stars above cup
    final centers = [
      Offset(w * 0.33, h * 0.28),
      Offset(w * 0.50, h * 0.20),
      Offset(w * 0.67, h * 0.28),
    ];
    for (int i = 0; i < centers.length; i++) {
      _drawStar(
        canvas,
        centers[i],
        i == 1 ? w * 0.085 : w * 0.06,
        i == 1 ? _berry : _caramel,
      );
    }

    // Accent steam dots
    canvas.drawCircle(Offset(w * 0.44, h * 0.38), 3, Paint()..color = _sage);
    canvas.drawCircle(Offset(w * 0.56, h * 0.38), 3, Paint()..color = _sage);
  }

  void _drawStar(Canvas canvas, Offset center, double outer, Color color) {
    final inner = outer * 0.44;
    final path = Path();
    for (int i = 0; i < 10; i++) {
      final r = i.isEven ? outer : inner;
      final angle = -math.pi / 2 + i * math.pi / 5;
      final pt = Offset(center.dx + math.cos(angle) * r, center.dy + math.sin(angle) * r);
      if (i == 0) {
        path.moveTo(pt.dx, pt.dy);
      } else {
        path.lineTo(pt.dx, pt.dy);
      }
    }
    path.close();
    canvas.drawPath(path, Paint()..color = color);
  }

  void _paintMethods(Canvas canvas, double w, double h) {
    // Scale platform
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.18, h * 0.58, w * 0.64, h * 0.18),
        const Radius.circular(12),
      ),
      Paint()..color = _primary,
    );
    // Digital readout bar
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.34, h * 0.64, w * 0.32, h * 0.06),
        const Radius.circular(6),
      ),
      Paint()..color = _caramel,
    );

    // Three method silhouettes sitting on scale
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.24, h * 0.30, w * 0.16, h * 0.28),
        const Radius.circular(6),
      ),
      Paint()..color = _sage,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.44, h * 0.22, w * 0.16, h * 0.36),
        const Radius.circular(6),
      ),
      Paint()..color = _caramel,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.64, h * 0.38, w * 0.12, h * 0.20),
        const Radius.circular(6),
      ),
      Paint()..color = _berry,
    );
  }

  void _paintStats(Canvas canvas, double w, double h) {
    final heights = [0.28, 0.52, 0.38, 0.66];
    final colors = [_sage, _caramel, _primary, _berry];
    final barW = w * 0.11;
    final startX = w * 0.22;
    final baseY = h * 0.76;

    for (int i = 0; i < heights.length; i++) {
      final bh = h * heights[i];
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(startX + i * (barW + w * 0.045), baseY - bh, barW, bh),
          const Radius.circular(8),
        ),
        Paint()..color = colors[i],
      );
    }
    canvas.drawLine(
      Offset(w * 0.16, baseY),
      Offset(w * 0.84, baseY),
      Paint()
        ..color = _primary
        ..strokeWidth = 3
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant _BrewIllustrationPainter oldDelegate) {
    return oldDelegate.kind != kind || oldDelegate.isDark != isDark;
  }
}
