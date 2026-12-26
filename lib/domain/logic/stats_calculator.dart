import '../models/brew_records.dart';
import '../models/freshness_status.dart';
import 'date_utils.dart';
import 'freshness_calculator.dart';

class MethodStat {
  const MethodStat({
    required this.methodId,
    required this.methodName,
    required this.brewCount,
    this.avgRating,
    required this.totalDoseGrams,
  });

  final int? methodId;
  final String methodName;
  final int brewCount;
  final double? avgRating;
  final double totalDoseGrams;
}

class BeanStat {
  const BeanStat({
    required this.beanId,
    required this.beanName,
    required this.brewCount,
    this.avgRating,
    required this.totalDoseGrams,
  });

  final int beanId;
  final String beanName;
  final int brewCount;
  final double? avgRating;
  final double totalDoseGrams;
}

class PeriodConsumption {
  const PeriodConsumption({
    required this.label,
    required this.periodStart,
    required this.grams,
    required this.brewCount,
  });

  final String label;
  final DateTime periodStart;
  final double grams;
  final int brewCount;
}

class FlavourTagCount {
  const FlavourTagCount({required this.tag, required this.count});
  final String tag;
  final int count;
}

class FreshnessAlert {
  const FreshnessAlert({
    required this.bean,
    required this.report,
    required this.isRunningLow,
  });

  final CoffeeBean bean;
  final FreshnessReport report;
  final bool isRunningLow;
}

class BrewStatsSnapshot {
  const BrewStatsSnapshot({
    required this.totalBrews,
    required this.brewsThisWeek,
    required this.activeBeansCount,
    required this.totalRemainingGrams,
    required this.overallAvgRating,
    required this.totalDoseGrams,
    required this.gramsThisWeek,
    required this.gramsThisMonth,
    required this.currentStreakDays,
    required this.longestStreakDays,
    required this.methodStats,
    required this.beanStats,
    required this.weeklyConsumption,
    required this.monthlyConsumption,
    required this.topTags,
    required this.alerts,
  });

  final int totalBrews;
  final int brewsThisWeek;
  final int activeBeansCount;
  final double totalRemainingGrams;
  final double? overallAvgRating;
  final double totalDoseGrams;
  final double gramsThisWeek;
  final double gramsThisMonth;
  final int currentStreakDays;
  final int longestStreakDays;
  final List<MethodStat> methodStats;
  final List<BeanStat> beanStats;
  final List<PeriodConsumption> weeklyConsumption;
  final List<PeriodConsumption> monthlyConsumption;
  final List<FlavourTagCount> topTags;
  final List<FreshnessAlert> alerts;
}

/// Pure analytics calculator for Home dashboard and Stats screens.
abstract final class StatsCalculator {
  static BrewStatsSnapshot compute({
    required List<CoffeeBean> beans,
    required List<BrewMethod> methods,
    required List<BrewSession> brews,
    DateTime? now,
    int weeklyBuckets = 6,
    int monthlyBuckets = 6,
  }) {
    final ref = now ?? DateTime.now();
    final today = BrewDateUtils.dateOnly(ref);
    final weekStart = BrewDateUtils.startOfWeek(today);
    final monthStart = BrewDateUtils.startOfMonth(today);

    final activeBeans = beans.where((b) => b.isActive).toList();
    final totalRemainingGrams =
        activeBeans.fold<double>(0, (sum, b) => sum + b.remainingGrams);

    final methodNames = {for (final m in methods) m.id: m.name};
    final beanMap = {for (final b in beans) b.id: b};

    int brewsThisWeek = 0;
    double gramsThisWeek = 0;
    double gramsThisMonth = 0;
    double totalDose = 0;
    double ratingSum = 0;
    int ratedCount = 0;

    final methodBuckets = <int?, List<BrewSession>>{};
    final beanBuckets = <int, List<BrewSession>>{};
    final tagCounts = <String, int>{};
    final tagDisplay = <String, String>{};
    final brewDays = <DateTime>{};

    for (final brew in brews) {
      totalDose += brew.doseGrams;
      final d = BrewDateUtils.dateOnly(brew.brewedAt);
      brewDays.add(d);

      if (!d.isBefore(weekStart) && !d.isAfter(today)) {
        brewsThisWeek++;
        gramsThisWeek += brew.doseGrams;
      }
      if (!d.isBefore(monthStart) && !d.isAfter(today)) {
        gramsThisMonth += brew.doseGrams;
      }
      if (brew.rating != null) {
        ratingSum += brew.rating!;
        ratedCount++;
      }

      methodBuckets.putIfAbsent(brew.methodId, () => []).add(brew);
      if (brew.beanId != null && beanMap.containsKey(brew.beanId)) {
        beanBuckets.putIfAbsent(brew.beanId!, () => []).add(brew);
      }

      for (final tag in brew.flavourTags) {
        final key = tag.trim().toLowerCase();
        if (key.isEmpty) continue;
        tagDisplay.putIfAbsent(key, () => tag.trim());
        tagCounts[key] = (tagCounts[key] ?? 0) + 1;
      }
    }

    final methodStats = methodBuckets.entries.map((entry) {
      final list = entry.value;
      final rated = list.where((b) => b.rating != null).toList();
      final avg = rated.isEmpty
          ? null
          : rated.fold<double>(0, (s, b) => s + b.rating!) / rated.length;
      final dose = list.fold<double>(0, (s, b) => s + b.doseGrams);
      final name = entry.key == null
          ? 'No method'
          : (methodNames[entry.key] ?? 'Deleted method');
      return MethodStat(
        methodId: entry.key,
        methodName: name,
        brewCount: list.length,
        avgRating: avg,
        totalDoseGrams: dose,
      );
    }).toList()
      ..sort((a, b) {
        final cmp = b.brewCount.compareTo(a.brewCount);
        return cmp != 0
            ? cmp
            : a.methodName.toLowerCase().compareTo(b.methodName.toLowerCase());
      });

    final beanStats = beanBuckets.entries.map((entry) {
      final list = entry.value;
      final rated = list.where((b) => b.rating != null).toList();
      final avg = rated.isEmpty
          ? null
          : rated.fold<double>(0, (s, b) => s + b.rating!) / rated.length;
      final dose = list.fold<double>(0, (s, b) => s + b.doseGrams);
      final bean = beanMap[entry.key]!;
      return BeanStat(
        beanId: bean.id,
        beanName: bean.name,
        brewCount: list.length,
        avgRating: avg,
        totalDoseGrams: dose,
      );
    }).toList()
      ..sort((a, b) {
        final ar = a.avgRating ?? -1;
        final br = b.avgRating ?? -1;
        final cmp = br.compareTo(ar);
        return cmp != 0 ? cmp : b.brewCount.compareTo(a.brewCount);
      });

    final weekly = _buildWeeklyConsumption(brews, weekStart, weeklyBuckets);
    final monthly = _buildMonthlyConsumption(brews, monthStart, monthlyBuckets);

    final topTags = tagCounts.entries
        .map((e) => FlavourTagCount(tag: tagDisplay[e.key]!, count: e.value))
        .toList()
      ..sort((a, b) {
        final cmp = b.count.compareTo(a.count);
        return cmp != 0 ? cmp : a.tag.toLowerCase().compareTo(b.tag.toLowerCase());
      });

    final alerts = <FreshnessAlert>[];
    for (final bean in activeBeans) {
      final report = FreshnessCalculator.evaluate(bean.roastDate, now: ref);
      final low = FreshnessCalculator.isRunningLow(bean);
      if (report.needsAttention || low) {
        alerts.add(
          FreshnessAlert(bean: bean, report: report, isRunningLow: low),
        );
      }
    }
    alerts.sort((a, b) {
      if (a.report.needsAttention != b.report.needsAttention) {
        return a.report.needsAttention ? -1 : 1;
      }
      return a.bean.remainingGrams.compareTo(b.bean.remainingGrams);
    });

    final streaks = _computeStreaks(brewDays, today);

    return BrewStatsSnapshot(
      totalBrews: brews.length,
      brewsThisWeek: brewsThisWeek,
      activeBeansCount: activeBeans.length,
      totalRemainingGrams: totalRemainingGrams,
      overallAvgRating: ratedCount == 0 ? null : ratingSum / ratedCount,
      totalDoseGrams: totalDose,
      gramsThisWeek: gramsThisWeek,
      gramsThisMonth: gramsThisMonth,
      currentStreakDays: streaks.$1,
      longestStreakDays: streaks.$2,
      methodStats: methodStats,
      beanStats: beanStats,
      weeklyConsumption: weekly,
      monthlyConsumption: monthly,
      topTags: topTags.take(10).toList(),
      alerts: alerts,
    );
  }

  static List<PeriodConsumption> _buildWeeklyConsumption(
    List<BrewSession> brews,
    DateTime currentWeekStart,
    int buckets,
  ) {
    final result = <PeriodConsumption>[];
    for (int i = buckets - 1; i >= 0; i--) {
      final start = DateTime(
        currentWeekStart.year,
        currentWeekStart.month,
        currentWeekStart.day - i * 7,
      );
      final end = DateTime(start.year, start.month, start.day + 7);
      double grams = 0;
      int count = 0;
      for (final brew in brews) {
        final d = BrewDateUtils.dateOnly(brew.brewedAt);
        if (!d.isBefore(start) && d.isBefore(end)) {
          grams += brew.doseGrams;
          count++;
        }
      }
      result.add(
        PeriodConsumption(
          label: '${start.day}/${start.month}',
          periodStart: start,
          grams: grams,
          brewCount: count,
        ),
      );
    }
    return result;
  }

  static List<PeriodConsumption> _buildMonthlyConsumption(
    List<BrewSession> brews,
    DateTime currentMonthStart,
    int buckets,
  ) {
    final result = <PeriodConsumption>[];
    for (int i = buckets - 1; i >= 0; i--) {
      final start = DateTime(
        currentMonthStart.year,
        currentMonthStart.month - i,
        1,
      );
      final end = DateTime(start.year, start.month + 1, 1);
      double grams = 0;
      int count = 0;
      for (final brew in brews) {
        final d = BrewDateUtils.dateOnly(brew.brewedAt);
        if (!d.isBefore(start) && d.isBefore(end)) {
          grams += brew.doseGrams;
          count++;
        }
      }
      result.add(
        PeriodConsumption(
          label: BrewDateUtils.formatMonthShort(start),
          periodStart: start,
          grams: grams,
          brewCount: count,
        ),
      );
    }
    return result;
  }

  /// Returns `(currentStreakDays, longestStreakDays)` using calendar days.
  ///
  /// A streak stays active if the user brewed today OR yesterday.
  static (int, int) _computeStreaks(Set<DateTime> brewDays, DateTime today) {
    if (brewDays.isEmpty) return (0, 0);

    // Filter out future dates when computing streaks.
    final pastOrToday = brewDays.where((d) => !d.isAfter(today)).toList()
      ..sort();
    if (pastOrToday.isEmpty) return (0, 0);

    int longest = 1;
    int run = 1;
    for (int i = 1; i < pastOrToday.length; i++) {
      final diff = BrewDateUtils.daysBetween(pastOrToday[i - 1], pastOrToday[i]);
      if (diff == 1) {
        run++;
        if (run > longest) longest = run;
      } else if (diff > 1) {
        run = 1;
      }
    }

    final latest = pastOrToday.last;
    final daysSinceLatest = BrewDateUtils.daysBetween(latest, today);
    if (daysSinceLatest > 1) {
      return (0, longest);
    }

    int current = 1;
    for (int i = pastOrToday.length - 2; i >= 0; i--) {
      final diff = BrewDateUtils.daysBetween(pastOrToday[i], pastOrToday[i + 1]);
      if (diff == 1) {
        current++;
      } else if (diff > 1) {
        break;
      }
    }

    return (current, longest);
  }
}
