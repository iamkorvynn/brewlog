import '../models/brew_records.dart';

/// Cost breakdown for a group (bean, method, or month).
class CostSlice {
  const CostSlice({
    required this.label,
    required this.brewCount,
    required this.totalCost,
    required this.totalDoseGrams,
  });

  final String label;
  final int brewCount;
  final double totalCost;
  final double totalDoseGrams;

  double get costPerCup => brewCount == 0 ? 0 : totalCost / brewCount;
}

/// Cost-per-cup analytics from bean prices and logged doses.
///
/// A brew's cost is dose x bean price-per-gram. Brews whose bean has no
/// price (or was deleted) are counted separately as unpriced so averages
/// never silently pretend to cover them.
abstract final class CostAnalytics {
  static double? brewCost(BrewSession brew, Map<int, CoffeeBean> beansById) {
    final bean = beansById[brew.beanId];
    final perGram = bean?.pricePerGram;
    if (perGram == null) return null;
    return brew.doseGrams * perGram;
  }

  static ({int priced, int unpriced, double totalCost, double costPerCup})
  summary(List<BrewSession> brews, Map<int, CoffeeBean> beansById) {
    var priced = 0;
    var total = 0.0;
    for (final brew in brews) {
      final cost = brewCost(brew, beansById);
      if (cost != null) {
        priced++;
        total += cost;
      }
    }
    return (
      priced: priced,
      unpriced: brews.length - priced,
      totalCost: total,
      costPerCup: priced == 0 ? 0 : total / priced,
    );
  }

  static List<CostSlice> byBean(
    List<BrewSession> brews,
    Map<int, CoffeeBean> beansById,
  ) {
    final groups = <int, List<BrewSession>>{};
    for (final brew in brews) {
      if (brew.beanId != null && brewCost(brew, beansById) != null) {
        groups.putIfAbsent(brew.beanId!, () => []).add(brew);
      }
    }
    final slices = [
      for (final entry in groups.entries)
        CostSlice(
          label: beansById[entry.key]?.name ?? 'Bean ${entry.key}',
          brewCount: entry.value.length,
          totalCost: entry.value.fold(
            0.0,
            (sum, b) => sum + (brewCost(b, beansById) ?? 0),
          ),
          totalDoseGrams: entry.value.fold(0.0, (sum, b) => sum + b.doseGrams),
        ),
    ]..sort((a, b) => b.costPerCup.compareTo(a.costPerCup));
    return slices;
  }

  static List<CostSlice> byMethod(
    List<BrewSession> brews,
    Map<int, CoffeeBean> beansById,
    Map<int, BrewMethod> methodsById,
  ) {
    final groups = <int, List<BrewSession>>{};
    for (final brew in brews) {
      if (brew.methodId != null && brewCost(brew, beansById) != null) {
        groups.putIfAbsent(brew.methodId!, () => []).add(brew);
      }
    }
    final slices = [
      for (final entry in groups.entries)
        CostSlice(
          label: methodsById[entry.key]?.name ?? 'Method ${entry.key}',
          brewCount: entry.value.length,
          totalCost: entry.value.fold(
            0.0,
            (sum, b) => sum + (brewCost(b, beansById) ?? 0),
          ),
          totalDoseGrams: entry.value.fold(0.0, (sum, b) => sum + b.doseGrams),
        ),
    ]..sort((a, b) => b.costPerCup.compareTo(a.costPerCup));
    return slices;
  }

  /// Monthly spend, oldest first, label `YYYY-MM`.
  static List<CostSlice> byMonth(
    List<BrewSession> brews,
    Map<int, CoffeeBean> beansById,
  ) {
    final groups = <String, List<BrewSession>>{};
    for (final brew in brews) {
      if (brewCost(brew, beansById) == null) continue;
      final key =
          '${brew.brewedAt.year}-${brew.brewedAt.month.toString().padLeft(2, '0')}';
      groups.putIfAbsent(key, () => []).add(brew);
    }
    final keys = groups.keys.toList()..sort();
    return [
      for (final key in keys)
        CostSlice(
          label: key,
          brewCount: groups[key]!.length,
          totalCost: groups[key]!.fold(
            0.0,
            (sum, b) => sum + (brewCost(b, beansById) ?? 0),
          ),
          totalDoseGrams: groups[key]!.fold(0.0, (sum, b) => sum + b.doseGrams),
        ),
    ];
  }

  /// Value of beans currently in stock (remaining x price/gram).
  static double stockValue(List<CoffeeBean> beans) {
    return beans.where((b) => b.isActive).fold(0.0, (sum, bean) {
      final perGram = bean.pricePerGram;
      return perGram == null ? sum : sum + bean.remainingGrams * perGram;
    });
  }

  /// Projected spend over [days] at the recent cost-per-day pace.
  static double projectedSpend(
    List<BrewSession> brews,
    Map<int, CoffeeBean> beansById, {
    DateTime? now,
    int windowDays = 30,
    int days = 30,
  }) {
    final ref = now ?? DateTime.now();
    final cutoff = ref.subtract(Duration(days: windowDays));
    var total = 0.0;
    for (final brew in brews) {
      if (brew.brewedAt.isBefore(cutoff) || brew.brewedAt.isAfter(ref)) {
        continue;
      }
      total += brewCost(brew, beansById) ?? 0;
    }
    if (windowDays <= 0) return 0;
    return total / windowDays * days;
  }

  /// Cheapest and priciest priced bean by price per gram.
  static ({CoffeeBean cheapest, CoffeeBean priciest})? priceExtremes(
    List<CoffeeBean> beans,
  ) {
    final priced = beans.where((b) => b.pricePerGram != null).toList()
      ..sort((a, b) => a.pricePerGram!.compareTo(b.pricePerGram!));
    if (priced.isEmpty) return null;
    return (cheapest: priced.first, priciest: priced.last);
  }

  /// Money formatting without intl: symbol + 2 decimals.
  static String formatMoney(double value, {String symbol = '₹'}) {
    final sign = value < 0 ? '-' : '';
    return '$sign$symbol${value.abs().toStringAsFixed(2)}';
  }
}
