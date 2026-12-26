import 'dart:math' as math;

import '../models/brew_records.dart';

/// One rating-vs-variable relationship.
class CorrelationResult {
  const CorrelationResult({
    required this.variable,
    required this.pearson,
    required this.spearman,
    required this.sampleSize,
    required this.slopePerUnit,
    required this.points,
  });

  final String variable;

  /// Pearson r in [-1, 1]; null when undefined (no variance / n < 3).
  final double? pearson;
  final double? spearman;
  final int sampleSize;

  /// Rating change per unit of the variable (least-squares slope).
  final double? slopePerUnit;

  /// (x, rating) points for scatter plotting.
  final List<({double x, double y})> points;

  String get strengthLabel {
    final r = pearson?.abs();
    if (r == null) return 'not enough data';
    if (r >= 0.7) return 'strong';
    if (r >= 0.4) return 'moderate';
    if (r >= 0.2) return 'weak';
    return 'negligible';
  }

  String get directionLabel {
    final r = pearson;
    if (r == null || r.abs() < 0.2) return 'no clear direction';
    return r > 0 ? 'higher → higher rated' : 'higher → lower rated';
  }
}

/// Rating correlations vs ratio, temperature, grind, time, and dose.
/// Correlation is not causation — the UI says so.
abstract final class BrewCorrelations {
  static double? pearson(List<({double x, double y})> points) {
    if (points.length < 3) return null;
    final n = points.length;
    final meanX = points.fold(0.0, (s, p) => s + p.x) / n;
    final meanY = points.fold(0.0, (s, p) => s + p.y) / n;
    var cov = 0.0;
    var varX = 0.0;
    var varY = 0.0;
    for (final p in points) {
      cov += (p.x - meanX) * (p.y - meanY);
      varX += (p.x - meanX) * (p.x - meanX);
      varY += (p.y - meanY) * (p.y - meanY);
    }
    if (varX == 0 || varY == 0) return null;
    return (cov / math.sqrt(varX * varY)).clamp(-1.0, 1.0);
  }

  static List<double> _ranks(List<double> values) {
    final indexed = [
      for (var i = 0; i < values.length; i++) (index: i, value: values[i]),
    ]..sort((a, b) => a.value.compareTo(b.value));
    final ranks = List<double>.filled(values.length, 0);
    var i = 0;
    while (i < indexed.length) {
      var j = i;
      while (j + 1 < indexed.length &&
          indexed[j + 1].value == indexed[i].value) {
        j++;
      }
      final averageRank = (i + j) / 2 + 1;
      for (var k = i; k <= j; k++) {
        ranks[indexed[k].index] = averageRank;
      }
      i = j + 1;
    }
    return ranks;
  }

  static double? spearman(List<({double x, double y})> points) {
    if (points.length < 3) return null;
    final rankX = _ranks([for (final p in points) p.x]);
    final rankY = _ranks([for (final p in points) p.y]);
    return pearson([
      for (var i = 0; i < points.length; i++) (x: rankX[i], y: rankY[i]),
    ]);
  }

  static double? slope(List<({double x, double y})> points) {
    if (points.length < 3) return null;
    final n = points.length;
    final meanX = points.fold(0.0, (s, p) => s + p.x) / n;
    final meanY = points.fold(0.0, (s, p) => s + p.y) / n;
    var cov = 0.0;
    var varX = 0.0;
    for (final p in points) {
      cov += (p.x - meanX) * (p.y - meanY);
      varX += (p.x - meanX) * (p.x - meanX);
    }
    if (varX == 0) return null;
    return cov / varX;
  }

  /// Numeric grind value parsed from a free-text setting, if present.
  static double? grindValue(String? grindSetting) {
    if (grindSetting == null) return null;
    final match = RegExp(r'\d+(?:[.,]\d+)?').firstMatch(grindSetting);
    if (match == null) return null;
    return double.tryParse(match.group(0)!.replaceAll(',', '.'));
  }

  static CorrelationResult _result(
    String variable,
    List<({double x, double y})> points,
  ) {
    return CorrelationResult(
      variable: variable,
      pearson: pearson(points),
      spearman: spearman(points),
      sampleSize: points.length,
      slopePerUnit: slope(points),
      points: points,
    );
  }

  /// All rating correlations from rated brews, strongest first.
  static List<CorrelationResult> analyze(List<BrewSession> brews) {
    final rated = brews.where((b) => b.rating != null).toList();
    List<({double x, double y})> pointsFor(double? Function(BrewSession) f) {
      return [
        for (final brew in rated)
          if (f(brew) != null) (x: f(brew)!, y: brew.rating!),
      ];
    }

    final results =
        [
          _result(
            'Ratio (1:X)',
            pointsFor((b) => b.ratio > 0 ? b.ratio : null),
          ),
          _result('Water temp °C', pointsFor((b) => b.waterTempC)),
          _result(
            'Grind setting',
            pointsFor((b) => grindValue(b.grindSetting)),
          ),
          _result(
            'Brew time (s)',
            pointsFor((b) => b.brewTimeSeconds?.toDouble()),
          ),
          _result('Dose (g)', pointsFor((b) => b.doseGrams)),
          _result('Yield (g)', pointsFor((b) => b.yieldGrams)),
        ]..sort((a, b) {
          final ar = a.pearson?.abs() ?? -1;
          final br = b.pearson?.abs() ?? -1;
          return br.compareTo(ar);
        });
    return results;
  }

  /// Mean rating in low/mid/high terciles of a variable.
  static ({double? low, double? mid, double? high}) tercileMeans(
    List<({double x, double y})> points,
  ) {
    if (points.length < 6) return (low: null, mid: null, high: null);
    final sorted = [...points]..sort((a, b) => a.x.compareTo(b.x));
    final third = sorted.length ~/ 3;
    double mean(List<({double x, double y})> slice) =>
        slice.fold(0.0, (s, p) => s + p.y) / slice.length;
    return (
      low: mean(sorted.sublist(0, third)),
      mid: mean(sorted.sublist(third, third * 2)),
      high: mean(sorted.sublist(third * 2)),
    );
  }
}
