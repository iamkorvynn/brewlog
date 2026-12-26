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
