import '../models/brew_records.dart';
import '../models/freshness_status.dart';
import 'date_utils.dart';

/// Computes coffee freshness bands from a bean's roast date.
///
/// Band thresholds:
/// - **Resting**: 0–3 days post-roast (degassing window)
/// - **Peak**: 4–21 days post-roast (optimal brewing window)
/// - **Fading**: 22–35 days post-roast (aromatics starting to taper)
/// - **Stale**: 36+ days post-roast (past prime window)
/// - **Unknown**: no roast date or roast date in the future
abstract final class FreshnessCalculator {
  static const int restingMaxDays = 3;
  static const int peakMaxDays = 21;
  static const int fadingMaxDays = 35;

  /// Full ring drains linearly from day 0 (1.0) to day 45 (0.0).
  static const int ringHorizonDays = 45;

  /// Default threshold (grams) below which an active bag is flagged running low.
  static const double defaultLowGramsThreshold = 50.0;

  static FreshnessReport evaluate(
    DateTime? roastDate, {
    DateTime? now,
  }) {
    if (roastDate == null) {
      return const FreshnessReport(
        status: FreshnessStatus.unknown,
        daysSinceRoast: null,
        ringProgress: 0.0,
        summary: 'No roast date recorded',
      );
    }

    final ref = now ?? DateTime.now();
    final days = BrewDateUtils.daysBetween(roastDate, ref);
    if (days < 0) {
      return const FreshnessReport(
        status: FreshnessStatus.unknown,
        daysSinceRoast: null,
        ringProgress: 0.0,
        summary: 'Roast date is in the future',
      );
    }

    final progress = (1.0 - (days / ringHorizonDays)).clamp(0.0, 1.0);

    if (days <= restingMaxDays) {
      return FreshnessReport(
        status: FreshnessStatus.resting,
        daysSinceRoast: days,
        ringProgress: progress,
        summary: days == 0
            ? 'Roasted today — resting'
            : 'Day $days — degassing & resting',
      );
    }

    if (days <= peakMaxDays) {
      return FreshnessReport(
        status: FreshnessStatus.peak,
        daysSinceRoast: days,
        ringProgress: progress,
        summary: 'Day $days — in peak window',
      );
    }

    if (days <= fadingMaxDays) {
      return FreshnessReport(
        status: FreshnessStatus.fading,
        daysSinceRoast: days,
        ringProgress: progress,
        summary: 'Day $days — past peak',
      );
    }

    return FreshnessReport(
      status: FreshnessStatus.stale,
      daysSinceRoast: days,
      ringProgress: progress,
      summary: 'Day $days — stale window',
    );
  }

  /// True when an active bag has remaining grams at or below [thresholdGrams].
  static bool isRunningLow(
    CoffeeBean bean, {
    double thresholdGrams = defaultLowGramsThreshold,
  }) {
    if (!bean.isActive) return false;
    return bean.remainingGrams <= thresholdGrams;
  }

  /// True when an active bag is stale OR running low.
  static bool needsAttention(
    CoffeeBean bean, {
    DateTime? now,
    double thresholdGrams = defaultLowGramsThreshold,
  }) {
    if (!bean.isActive) return false;
    final report = evaluate(bean.roastDate, now: now);
    return report.needsAttention ||
        isRunningLow(bean, thresholdGrams: thresholdGrams);
  }

  /// Applies a dose delta safely when logging, editing, or deleting a brew.
  ///
  /// Positive [deltaGrams] adds coffee back to the bag (e.g., deleting a brew);
  /// negative [deltaGrams] deducts coffee (e.g., logging a brew).
  /// Result is always clamped to `[0, double.infinity)` — never negative.
  static double adjustRemaining(double currentGrams, double deltaGrams) {
    final next = currentGrams + deltaGrams;
    if (next < 0) return 0;
    return double.parse(next.toStringAsFixed(2));
  }
}
