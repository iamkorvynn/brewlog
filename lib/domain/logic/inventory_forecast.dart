import '../models/brew_records.dart';

/// Reorder forecast for one bean bag.
class BeanForecast {
  const BeanForecast({
    required this.bean,
    required this.gramsPerDay,
    required this.daysLeft,
    required this.reorderBy,
    required this.suggestedOrderGrams,
    required this.brewsInWindow,
  });

  final CoffeeBean bean;

  /// Estimated consumption rate (g/day); 0 when no recent brews.
  final double gramsPerDay;

  /// Days until remaining hits zero at current rate; null when rate is 0.
  final double? daysLeft;

  /// Date to reorder by (lead time before running out); null when unknown.
  final DateTime? reorderBy;

  /// Suggested next order size to cover the cover period.
  final double suggestedOrderGrams;
  final int brewsInWindow;

  bool get isLowStock => daysLeft != null && daysLeft! <= 7;
  bool get isUnknown => gramsPerDay <= 0;
}

/// Consumption-based inventory forecasting.
///
/// Rate estimation blends a plain window average with an exponentially
/// weighted moving average (recent brews count more), so a new daily
/// habit shows up faster than a 90-day average would.
abstract final class InventoryForecast {
  static const int defaultWindowDays = 60;
  static const int defaultLeadDays = 5;
  static const int defaultCoverDays = 30;

  /// Grams/day for one bean from brews in the trailing window.
  static double gramsPerDay(
    int beanId,
    List<BrewSession> brews, {
    DateTime? now,
    int windowDays = defaultWindowDays,
  }) {
    final ref = now ?? DateTime.now();
    final cutoff = ref.subtract(Duration(days: windowDays));
    final relevant = brews
        .where(
          (b) =>
              b.beanId == beanId &&
              !b.brewedAt.isBefore(cutoff) &&
              !b.brewedAt.isAfter(ref),
        )
        .toList();
    if (relevant.isEmpty) return 0;
    // Span from first brew in window (min 7 days) to now, so a single
    // brew yesterday does not imply a huge daily rate.
    final earliest = relevant
        .map((b) => b.brewedAt)
        .reduce((a, b) => a.isBefore(b) ? a : b);
    var spanDays = ref.difference(earliest).inMinutes / 1440;
    if (spanDays < 7) spanDays = 7;
    if (spanDays > windowDays) spanDays = windowDays.toDouble();
    final totalDose = relevant.fold(0.0, (sum, b) => sum + b.doseGrams);
    final plainRate = totalDose / spanDays;

    // EWMA over daily buckets, half-life 14 days.
    final daily = <int, double>{};
    for (final brew in relevant) {
      final dayIndex = ref.difference(brew.brewedAt).inDays;
      daily[dayIndex] = (daily[dayIndex] ?? 0) + brew.doseGrams;
    }
    var weighted = 0.0;
    var weightSum = 0.0;
    for (var day = 0; day < windowDays; day++) {
      final weight = _pow(0.5, day / 14);
      weighted += (daily[day] ?? 0) * weight;
      weightSum += weight;
    }
    final ewmaRate = weightSum == 0 ? 0 : weighted / weightSum;
    // Blend: EWMA reacts, plain rate stabilises sparse data.
    final brewCount = relevant.length;
    final ewmaShare = brewCount >= 10 ? 0.65 : brewCount / 10 * 0.65;
    return plainRate * (1 - ewmaShare) + ewmaRate * ewmaShare;
  }

  static double _pow(double base, double exponent) {
    // Small helper avoiding dart:math import churn in this file's tests.
    var result = 1.0;
    final whole = exponent.floor();
    for (var i = 0; i < whole; i++) {
      result *= base;
    }
    final frac = exponent - whole;
    if (frac > 0) {
      // exp(frac * ln(base)) via series on ln(0.5).
      final x = frac * -0.6931471805599453;
      var term = 1.0;
      var sum = 1.0;
      for (var i = 1; i <= 16; i++) {
        term *= x / i;
        sum += term;
      }
      result *= sum;
    }
    return result;
  }

  static BeanForecast forecastFor(
    CoffeeBean bean,
    List<BrewSession> brews, {
    DateTime? now,
    int leadDays = defaultLeadDays,
    int coverDays = defaultCoverDays,
  }) {
    final ref = now ?? DateTime.now();
    final rate = gramsPerDay(bean.id, brews, now: ref);
    final cutoff = ref.subtract(const Duration(days: defaultWindowDays));
    final count = brews
        .where((b) => b.beanId == bean.id && !b.brewedAt.isBefore(cutoff))
        .length;
    if (rate <= 0) {
      return BeanForecast(
        bean: bean,
        gramsPerDay: 0,
        daysLeft: null,
        reorderBy: null,
        suggestedOrderGrams: bean.bagSizeGrams,
        brewsInWindow: count,
      );
    }
    final daysLeft = bean.remainingGrams / rate;
    final runOut = ref.add(Duration(minutes: (daysLeft * 1440).round()));
    final reorderBy = runOut.subtract(Duration(days: leadDays));
    // Cover period demand minus what will remain, rounded up to 50g.
    final demand = rate * coverDays;
    var suggested = demand - bean.remainingGrams;
    if (suggested < 0) suggested = 0;
    suggested = (suggested / 50).ceil() * 50.0;
    return BeanForecast(
      bean: bean,
      gramsPerDay: rate,
      daysLeft: daysLeft,
      reorderBy: reorderBy,
      suggestedOrderGrams: suggested,
      brewsInWindow: count,
    );
  }

  /// Forecasts for active beans, soonest to run out first (unknown last).
  static List<BeanForecast> forecastAll(
    List<CoffeeBean> beans,
    List<BrewSession> brews, {
    DateTime? now,
  }) {
    final forecasts =
        [
          for (final bean in beans.where((b) => b.isActive))
            forecastFor(bean, brews, now: now),
        ]..sort((a, b) {
          if (a.daysLeft == null && b.daysLeft == null) {
            return a.bean.name.compareTo(b.bean.name);
          }
          if (a.daysLeft == null) return 1;
          if (b.daysLeft == null) return -1;
          return a.daysLeft!.compareTo(b.daysLeft!);
        });
    return forecasts;
  }

  /// Total grams/day across all beans (overall consumption pace).
  static double overallGramsPerDay(
    List<CoffeeBean> beans,
    List<BrewSession> brews, {
    DateTime? now,
  }) {
    return beans
        .where((b) => b.isActive)
        .fold(0.0, (sum, b) => sum + gramsPerDay(b.id, brews, now: now));
  }

  /// Beans at/below the low-stock gram threshold (active only).
  static List<CoffeeBean> lowStockBeans(
    List<CoffeeBean> beans,
    double thresholdGrams,
  ) {
    return beans
        .where((b) => b.isActive && b.remainingGrams <= thresholdGrams)
        .toList()
      ..sort((a, b) => a.remainingGrams.compareTo(b.remainingGrams));
  }
}
