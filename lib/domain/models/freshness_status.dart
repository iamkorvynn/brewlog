/// Freshness bands computed from days elapsed since roast date.
///
/// Band definitions (documented in README.md and tested in domain tests):
/// - [resting]: 0–3 days since roast (degassing window).
/// - [peak]: 4–21 days since roast (optimal flavour window).
/// - [fading]: 22–35 days since roast (past peak, aromatics tapering).
/// - [stale]: 36+ days since roast (best refreshed soon).
/// - [unknown]: no roast date set, or roast date is in the future.
enum FreshnessStatus {
  resting('resting', 'Resting'),
  peak('peak', 'Peak'),
  fading('fading', 'Fading'),
  stale('stale', 'Stale'),
  unknown('unknown', 'Unknown');

  const FreshnessStatus(this.code, this.label);

  final String code;
  final String label;

  static FreshnessStatus fromCode(String? code) {
    for (final value in FreshnessStatus.values) {
      if (value.code == code) return value;
    }
    return FreshnessStatus.unknown;
  }
}

/// Detailed freshness evaluation for a single bag of coffee beans.
class FreshnessReport {
  const FreshnessReport({
    required this.status,
    required this.daysSinceRoast,
    required this.ringProgress,
    required this.summary,
  });

  final FreshnessStatus status;

  /// Days elapsed since roast date, or `null` when roast date is missing or
  /// in the future.
  final int? daysSinceRoast;

  /// Value in `[0.0, 1.0]` for the freshness ring sweep (1.0 = freshest).
  final double ringProgress;

  /// Concise human-readable description shown on detail/alert surfaces.
  final String summary;

  bool get needsAttention => status == FreshnessStatus.stale;
}
