import '../models/lab_records.dart';

/// Pure guided-brew-timer engine: step sequencing, progress, lap splits,
/// and time formatting. The screen owns the clock; this owns the math.
abstract final class BrewTimerEngine {
  /// Steps in run order (sortOrder, then id for stability).
  static List<TimerStep> ordered(List<TimerStep> steps) {
    final copy = [...steps]
      ..sort((a, b) {
        final byOrder = a.sortOrder.compareTo(b.sortOrder);
        return byOrder != 0 ? byOrder : a.id.compareTo(b.id);
      });
    return copy;
  }

  static int totalSeconds(List<TimerStep> steps) =>
      steps.fold(0, (sum, s) => sum + s.durationSeconds);

  /// Cumulative end time (seconds from start) of each ordered step.
  static List<int> cumulativeEnds(List<TimerStep> steps) {
    var running = 0;
    return [for (final step in ordered(steps)) running += step.durationSeconds];
  }

  /// Index of the step active at [elapsedSeconds], or -1 before start /
  /// steps.length when finished.
  static int activeStepIndex(List<TimerStep> steps, int elapsedSeconds) {
    if (steps.isEmpty || elapsedSeconds < 0) return -1;
    final ends = cumulativeEnds(steps);
    for (var i = 0; i < ends.length; i++) {
      if (elapsedSeconds < ends[i]) return i;
    }
    return steps.length;
  }

  static bool isFinished(List<TimerStep> steps, int elapsedSeconds) =>
      steps.isNotEmpty && elapsedSeconds >= totalSeconds(steps);

  /// Seconds remaining in the active step (0 when finished/empty).
  static int secondsLeftInStep(List<TimerStep> steps, int elapsedSeconds) {
    final index = activeStepIndex(steps, elapsedSeconds);
    if (index < 0 || index >= steps.length) return 0;
    return cumulativeEnds(steps)[index] - elapsedSeconds;
  }

  /// Overall progress 0..1.
  static double progress(List<TimerStep> steps, int elapsedSeconds) {
    final total = totalSeconds(steps);
    if (total <= 0) return 0;
    return (elapsedSeconds / total).clamp(0.0, 1.0);
  }

  /// Progress within the active step, 0..1.
  static double stepProgress(List<TimerStep> steps, int elapsedSeconds) {
    final index = activeStepIndex(steps, elapsedSeconds);
    if (index < 0 || index >= steps.length) return 0;
    final step = ordered(steps)[index];
    if (step.durationSeconds <= 0) return 1;
    final left = secondsLeftInStep(steps, elapsedSeconds);
    return (1 - left / step.durationSeconds).clamp(0.0, 1.0);
  }

  /// Target cumulative water (g) by the end of the active step, if set.
  static double? targetWaterAt(List<TimerStep> steps, int elapsedSeconds) {
    final index = activeStepIndex(steps, elapsedSeconds);
    if (index < 0 || index >= steps.length) return null;
    return ordered(steps)[index].targetWaterGrams;
  }

  /// Split for a lap pressed at [totalSeconds] given previous lap totals.
  static int lapSplit(int totalSeconds, List<int> previousTotals) {
    if (previousTotals.isEmpty) return totalSeconds;
    final previous = previousTotals.reduce((a, b) => a > b ? a : b);
    final split = totalSeconds - previous;
    return split < 0 ? 0 : split;
  }

  /// Fastest/slowest/average split across saved laps.
  static ({int fastest, int slowest, double average})? splitStats(
    List<TimerLap> laps,
  ) {
    if (laps.isEmpty) return null;
    final splits = laps.map((l) => l.splitSeconds).toList();
    return (
      fastest: splits.reduce((a, b) => a < b ? a : b),
      slowest: splits.reduce((a, b) => a > b ? a : b),
      average: splits.reduce((a, b) => a + b) / splits.length,
    );
  }

  /// Groups laps by session label, newest session first.
  static Map<String, List<TimerLap>> lapsBySession(List<TimerLap> laps) {
    final grouped = <String, List<TimerLap>>{};
    for (final lap in laps) {
      grouped.putIfAbsent(lap.sessionLabel, () => []).add(lap);
    }
    for (final session in grouped.values) {
      session.sort((a, b) => a.totalSeconds.compareTo(b.totalSeconds));
    }
    return grouped;
  }

  /// `m:ss` formatting (hours shown as `h:mm:ss` past 60 minutes).
  static String formatClock(int totalSeconds) {
    final s = totalSeconds < 0 ? 0 : totalSeconds;
    final hours = s ~/ 3600;
    final minutes = (s % 3600) ~/ 60;
    final seconds = s % 60;
    final ss = seconds.toString().padLeft(2, '0');
    if (hours > 0) {
      return '$hours:${minutes.toString().padLeft(2, '0')}:$ss';
    }
    return '$minutes:$ss';
  }

  /// Parses `m:ss`, `90s`, or plain seconds; null when invalid.
  static int? parseDuration(String raw) {
    final text = raw.trim().toLowerCase();
    if (text.isEmpty) return null;
    if (text.contains(':')) {
      final parts = text.split(':');
      if (parts.length != 2) return null;
      final minutes = int.tryParse(parts[0]);
      final seconds = int.tryParse(parts[1]);
      if (minutes == null || seconds == null) return null;
      if (minutes < 0 || seconds < 0 || seconds > 59) return null;
      return minutes * 60 + seconds;
    }
    final stripped = text.endsWith('s')
        ? text.substring(0, text.length - 1)
        : text;
    final value = int.tryParse(stripped);
    if (value == null || value < 0) return null;
    return value;
  }

  static String? validateStep({
    required String title,
    required int? durationSeconds,
  }) {
    if (title.trim().isEmpty) return 'Give the step a title.';
    if (durationSeconds == null || durationSeconds <= 0) {
      return 'Enter a duration like 0:45 or 45s.';
    }
    if (durationSeconds > 3600) return 'Steps are capped at 60 minutes.';
    return null;
  }
}
