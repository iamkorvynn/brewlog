import '../models/lab_records.dart';

/// Pure analysis helpers for grinder dial-in logs.
///
/// Supports extracting numeric positions from free-form grinder labels,
/// finding the best recorded setting per bean/method, and summarising
/// dialed-in progress.
abstract final class GrinderLogAnalyzer {
  /// Default clicks per full rotation when parsing `R+C` notation
  /// (for example `"2+3 clicks"` -> `2 * 10 + 3 = 23.0`).
  static const int defaultClicksPerRotation = 10;

  /// Upper bound on free-form setting labels to keep tiles readable.
  static const int maxLabelLength = 60;

  static final RegExp _rotationClicksPattern = RegExp(
    r'^[^\d-]*(\d+)\s*(?:r(?:ot(?:ations?)?)?|turns?)?\s*\+\s*(\d+(?:[.,]\d+)?)\s*(?:c(?:licks?)?)?',
    caseSensitive: false,
  );

  static final RegExp _firstNumberPattern = RegExp(r'-?\d+(?:[.,]\d+)?');

  /// Parses a numeric grinder position from a free-form [label].
  ///
  /// Notation rules (in order):
  /// 1. Rotation + clicks (`"2+3 clicks"`, `"1 + 4"`, `"2r+1.5"`):
  ///    returns `rotations * clicksPerRotation + clicks`.
  ///    Uses [defaultClicksPerRotation] (10) unless overridden.
  /// 2. Plain or annotated number (`"18.5"`, `"18,5"`, `"22 clicks"`,
  ///    `"#3.2"`, `"setting 14"`): returns the first number when it is
  ///    finite and non-negative.
  ///
  /// Returns `null` when empty, negative, non-finite, or unparseable.
  static double? parseSettingValue(
    String label, {
    int clicksPerRotation = defaultClicksPerRotation,
  }) {
    final trimmed = label.trim();
    if (trimmed.isEmpty || clicksPerRotation <= 0) return null;

    final rotMatch = _rotationClicksPattern.firstMatch(trimmed);
    if (rotMatch != null) {
      final rotations = int.tryParse(rotMatch.group(1)!);
      final clicks = double.tryParse(rotMatch.group(2)!.replaceAll(',', '.'));
      if (rotations == null || clicks == null || !clicks.isFinite) return null;
      if (rotations < 0 || clicks < 0) return null;
      return rotations * clicksPerRotation + clicks;
    }

    final numMatch = _firstNumberPattern.firstMatch(trimmed);
    if (numMatch == null) return null;
    final parsed = double.tryParse(numMatch.group(0)!.replaceAll(',', '.'));
    if (parsed == null || !parsed.isFinite || parsed < 0) return null;
    return parsed;
  }

  /// Resolves the numeric setting for [log]: prefers an explicit finite
  /// non-negative [GrinderSettingLog.settingValue], otherwise parses
  /// [GrinderSettingLog.settingLabel].
  static double? effectiveSettingValue(
    GrinderSettingLog log, {
    int clicksPerRotation = defaultClicksPerRotation,
  }) {
    final explicit = log.settingValue;
    if (explicit != null && explicit.isFinite && explicit >= 0) {
      return explicit;
    }
    return parseSettingValue(
      log.settingLabel,
      clicksPerRotation: clicksPerRotation,
    );
  }

  /// Filters [logs] by any non-null [beanId], [methodId], or [equipmentId].
  static List<GrinderSettingLog> filterLogs(
    List<GrinderSettingLog> logs, {
    int? beanId,
    int? methodId,
    int? equipmentId,
  }) {
    return logs
        .where((log) {
          if (beanId != null && log.beanId != beanId) return false;
          if (methodId != null && log.methodId != methodId) return false;
          if (equipmentId != null && log.equipmentId != equipmentId) {
            return false;
          }
          return true;
        })
        .toList(growable: false);
  }

  /// Returns the best setting from [logs], optionally scoped to a bean,
  /// method, and/or equipment item.
  ///
  /// Ranking order:
  /// 1. `dialedIn == true` ahead of `dialedIn == false`
  /// 2. Higher numeric `rating` (unrated ranks below rated)
  /// 3. More recent `loggedAt` timestamp
  static GrinderSettingLog? bestSetting(
    List<GrinderSettingLog> logs, {
    int? beanId,
    int? methodId,
    int? equipmentId,
  }) {
    final candidates = filterLogs(
      logs,
      beanId: beanId,
      methodId: methodId,
      equipmentId: equipmentId,
    );
    if (candidates.isEmpty) return null;
    var best = candidates.first;
    for (var i = 1; i < candidates.length; i++) {
      if (_isBetter(candidates[i], best)) {
        best = candidates[i];
      }
    }
    return best;
  }

  static bool _isBetter(GrinderSettingLog a, GrinderSettingLog b) {
    if (a.dialedIn != b.dialedIn) return a.dialedIn;
    final ra = a.rating;
    final rb = b.rating;
    if (ra != null && rb != null && ra != rb) return ra > rb;
    if (ra != null && rb == null) return true;
    if (ra == null && rb != null) return false;
    return a.loggedAt.isAfter(b.loggedAt);
  }

  /// Best recorded setting per linked bean id. Unlinked logs are omitted.
  static Map<int, GrinderSettingLog> bestSettingsByBean(
    List<GrinderSettingLog> logs,
  ) {
    final grouped = <int, List<GrinderSettingLog>>{};
    for (final log in logs) {
      final id = log.beanId;
      if (id == null) continue;
      grouped.putIfAbsent(id, () => []).add(log);
    }
    return {
      for (final entry in grouped.entries) entry.key: bestSetting(entry.value)!,
    };
  }

  /// Best recorded setting grouped by `(beanId, methodId)` pairs for logs
  /// linked to at least a bean or a method.
  static List<GrinderGroupBest> bestSettingsByBeanAndMethod(
    List<GrinderSettingLog> logs,
  ) {
    final grouped = <(int?, int?), List<GrinderSettingLog>>{};
    for (final log in logs) {
      if (log.beanId == null && log.methodId == null) continue;
      final key = (log.beanId, log.methodId);
      grouped.putIfAbsent(key, () => []).add(log);
    }
    final result = <GrinderGroupBest>[
      for (final entry in grouped.entries)
        GrinderGroupBest(
          beanId: entry.key.$1,
          methodId: entry.key.$2,
          best: bestSetting(entry.value)!,
          count: entry.value.length,
        ),
    ];
    result.sort((a, b) {
      if (a.best.dialedIn != b.best.dialedIn) return a.best.dialedIn ? -1 : 1;
      return b.best.loggedAt.compareTo(a.best.loggedAt);
    });
    return result;
  }

  /// Share of logs marked dialed in, in `0..1` (`0` when [logs] is empty).
  static double dialedInShare(List<GrinderSettingLog> logs) {
    if (logs.isEmpty) return 0;
    final count = logs.where((l) => l.dialedIn).length;
    return count / logs.length;
  }

  /// Mean rating across rated logs, or `null` when none have a rating.
  static double? averageRating(List<GrinderSettingLog> logs) {
    final ratings = logs.map((l) => l.rating).whereType<double>().toList();
    if (ratings.isEmpty) return null;
    return ratings.reduce((a, b) => a + b) / ratings.length;
  }

  /// Validates raw form inputs; returns a concise error message or `null`.
  static String? validate({
    required String settingLabel,
    String? rawSettingValue,
    double? rating,
  }) {
    final trimmedLabel = settingLabel.trim();
    if (trimmedLabel.isEmpty) {
      return 'Enter a grinder setting label (e.g. 18.5 or 2+3 clicks).';
    }
    if (trimmedLabel.length > maxLabelLength) {
      return 'Keep the setting label under $maxLabelLength characters.';
    }
    if (rawSettingValue != null && rawSettingValue.trim().isNotEmpty) {
      final parsed = double.tryParse(
        rawSettingValue.trim().replaceAll(',', '.'),
      );
      if (parsed == null || !parsed.isFinite || parsed < 0) {
        return 'Numeric value must be 0 or greater.';
      }
    }
    if (rating != null && (!rating.isFinite || rating < 1 || rating > 5)) {
      return 'Rating must be between 1 and 5.';
    }
    return null;
  }

  /// Estimates whether grinder settings moved finer, coarser, or held steady
  /// over time for the matching logs.
  ///
  /// Numeric samples are sorted oldest-to-newest and split into balanced early
  /// and late halves (for odd counts, the median sample is excluded). A shift
  /// within `[−steadyThreshold, +steadyThreshold]` counts as [GrindTrendDirection.steady].
  static GrindTrendResult trend(
    List<GrinderSettingLog> logs, {
    int? beanId,
    int? methodId,
    int? equipmentId,
    double steadyThreshold = 0.25,
    int clicksPerRotation = defaultClicksPerRotation,
  }) {
    final samples =
        filterLogs(
              logs,
              beanId: beanId,
              methodId: methodId,
              equipmentId: equipmentId,
            )
            .map(
              (log) => (
                at: log.loggedAt,
                value: effectiveSettingValue(
                  log,
                  clicksPerRotation: clicksPerRotation,
                ),
              ),
            )
            .where((entry) => entry.value != null)
            .toList()
          ..sort((a, b) => a.at.compareTo(b.at));

    if (samples.length < 2) {
      return GrindTrendResult(
        direction: GrindTrendDirection.insufficient,
        sampleCount: samples.length,
      );
    }

    final half = samples.length ~/ 2;
    final early = samples.take(half).map((s) => s.value!);
    final late = samples.skip(samples.length - half).map((s) => s.value!);
    final startAvg = early.reduce((a, b) => a + b) / half;
    final endAvg = late.reduce((a, b) => a + b) / half;
    final delta = endAvg - startAvg;

    final direction = delta.abs() <= steadyThreshold
        ? GrindTrendDirection.steady
        : (delta < 0 ? GrindTrendDirection.finer : GrindTrendDirection.coarser);

    return GrindTrendResult(
      direction: direction,
      delta: delta,
      startValue: startAvg,
      endValue: endAvg,
      sampleCount: samples.length,
    );
  }

  /// Groups numeric logs into half-open setting buckets `[start, end)` and
  /// computes count, dialed-in count, and mean rating for each bucket.
  static List<SettingBucket> ratingByBucket(
    List<GrinderSettingLog> logs, {
    double bucketSize = 1.0,
    int clicksPerRotation = defaultClicksPerRotation,
  }) {
    if (bucketSize <= 0 || !bucketSize.isFinite) return const [];
    final buckets = <int, _BucketAccumulator>{};
    for (final log in logs) {
      final value = effectiveSettingValue(
        log,
        clicksPerRotation: clicksPerRotation,
      );
      if (value == null) continue;
      final index = (value / bucketSize).floor();
      final acc = buckets.putIfAbsent(index, _BucketAccumulator.new);
      acc.count++;
      if (log.dialedIn) acc.dialedInCount++;
      if (log.rating != null && log.rating!.isFinite) {
        acc.ratingSum += log.rating!;
        acc.ratingCount++;
      }
    }
    final keys = buckets.keys.toList()..sort();
    return [
      for (final key in keys)
        SettingBucket(
          label: _bucketLabel(key * bucketSize, (key + 1) * bucketSize),
          start: key * bucketSize,
          end: (key + 1) * bucketSize,
          count: buckets[key]!.count,
          dialedInCount: buckets[key]!.dialedInCount,
          averageRating: buckets[key]!.ratingCount == 0
              ? null
              : buckets[key]!.ratingSum / buckets[key]!.ratingCount,
        ),
    ];
  }

  static String _bucketLabel(double start, double end) {
    String fmt(double v) =>
        v == v.roundToDouble() ? v.toStringAsFixed(0) : v.toStringAsFixed(1);
    return '${fmt(start)}–${fmt(end)}';
  }

  /// Produces concise, plain-language dial-in guidance from saved history for
  /// the given optional bean/method/equipment scope.
  static String recommend(
    List<GrinderSettingLog> logs, {
    int? beanId,
    int? methodId,
    int? equipmentId,
    String? beanName,
    String? methodName,
    int clicksPerRotation = defaultClicksPerRotation,
  }) {
    final scoped = filterLogs(
      logs,
      beanId: beanId,
      methodId: methodId,
      equipmentId: equipmentId,
    );
    final scopeLabel = _scopeLabel(beanName: beanName, methodName: methodName);
    if (scoped.isEmpty) {
      return 'No grinder logs yet$scopeLabel. Save a starting setting and rating to build guidance.';
    }

    final best = bestSetting(scoped)!;
    final trendResult = trend(scoped, clicksPerRotation: clicksPerRotation);
    final ratingPart = best.rating == null
        ? ''
        : ' (${best.rating!.toStringAsFixed(1)}/5)';
    final trendPart = switch (trendResult.direction) {
      GrindTrendDirection.finer =>
        ' Recent logs trend finer (${trendResult.delta!.toStringAsFixed(1)}).',
      GrindTrendDirection.coarser =>
        ' Recent logs trend coarser (+${trendResult.delta!.toStringAsFixed(1)}).',
      GrindTrendDirection.steady => ' Recent logs are holding steady.',
      GrindTrendDirection.insufficient => '',
    };

    if (best.dialedIn) {
      return 'Dialed in at ${best.settingLabel}$ratingPart$scopeLabel.$trendPart';
    }
    if (best.rating != null && best.rating! >= 4.0) {
      return 'Start at ${best.settingLabel}$ratingPart$scopeLabel and mark it dialed in once repeatable.$trendPart';
    }
    return 'Best logged so far is ${best.settingLabel}$ratingPart$scopeLabel — adjust one step finer or coarser and re-rate.$trendPart';
  }

  static String _scopeLabel({String? beanName, String? methodName}) {
    final parts = [
      if (beanName != null && beanName.trim().isNotEmpty) beanName.trim(),
      if (methodName != null && methodName.trim().isNotEmpty) methodName.trim(),
    ];
    if (parts.isEmpty) return '';
    return ' for ${parts.join(' · ')}';
  }
}

/// Direction of grinder setting changes over time.
enum GrindTrendDirection {
  finer('Trending finer'),
  coarser('Trending coarser'),
  steady('Holding steady'),
  insufficient('Needs 2+ numeric logs');

  const GrindTrendDirection(this.label);
  final String label;
}

/// Summary of grinder movement across chronological numeric samples.
class GrindTrendResult {
  const GrindTrendResult({
    required this.direction,
    required this.sampleCount,
    this.delta,
    this.startValue,
    this.endValue,
  });

  final GrindTrendDirection direction;
  final int sampleCount;
  final double? delta;
  final double? startValue;
  final double? endValue;
}

/// Aggregated statistics for a numeric grinder setting range `[start, end)`.
class SettingBucket {
  const SettingBucket({
    required this.label,
    required this.start,
    required this.end,
    required this.count,
    required this.dialedInCount,
    required this.averageRating,
  });

  final String label;
  final double start;
  final double end;
  final int count;
  final int dialedInCount;
  final double? averageRating;
}

class _BucketAccumulator {
  int count = 0;
  int dialedInCount = 0;
  double ratingSum = 0;
  int ratingCount = 0;
}

/// Summary of the best setting recorded for a `(beanId, methodId)` pair.
class GrinderGroupBest {
  const GrinderGroupBest({
    required this.beanId,
    required this.methodId,
    required this.best,
    required this.count,
  });

  final int? beanId;
  final int? methodId;
  final GrinderSettingLog best;
  final int count;
}
