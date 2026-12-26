import 'package:brewlog/domain/logic/query_engine.dart';
import 'package:brewlog/domain/logic/stats_calculator.dart';
import 'package:brewlog/domain/models/brew_records.dart';
import 'package:brewlog/domain/models/freshness_status.dart';
import 'package:brewlog/domain/models/roast_level.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final now = DateTime(2026, 12, 26, 10, 0);

  final beanAlpha = CoffeeBean(
    id: 1,
    name: 'Ethiopia Guji',
    roaster: 'Sunbeam',
    origin: 'Ethiopia',
    roastDate: DateTime(2026, 12, 16), // 10d -> peak
    roastLevel: RoastLevel.light,
    bagSizeGrams: 250,
    remainingGrams: 200,
    createdAt: now,
    updatedAt: now,
  );
  final beanBeta = CoffeeBean(
    id: 2,
    name: 'Brazil Santos',
    roaster: 'Ridge',
    origin: 'Brazil',
    roastDate: DateTime(2026, 11, 10), // 46d -> stale
    roastLevel: RoastLevel.dark,
    bagSizeGrams: 340,
    remainingGrams: 40,
    notes: 'chocolate hazelnut',
    createdAt: now,
    updatedAt: now,
  );
  final beanGamma = CoffeeBean(
    id: 3,
    name: 'Colombia Huila',
    roaster: 'Sunbeam',
    origin: 'Colombia',
    roastDate: null,
    roastLevel: RoastLevel.medium,
    bagSizeGrams: 250,
    remainingGrams: 120,
    isFinished: true,
    createdAt: now,
    updatedAt: now,
  );

  final beans = [beanAlpha, beanBeta, beanGamma];
  final methods = [
    BrewMethod(id: 10, name: 'Filter', createdAt: now, updatedAt: now),
    BrewMethod(id: 20, name: 'Pressure', createdAt: now, updatedAt: now),
  ];

  final brews = [
    BrewSession(
      id: 100,
      beanId: 1,
      methodId: 10,
      brewedAt: DateTime(2026, 12, 26, 8, 0), // today (Sat)
      doseGrams: 18,
      yieldGrams: 288, // 1:16
      rating: 4.5,
      grindSetting: '24 clicks',
      tastingNotes: 'bright bergamot finish',
      flavourTags: const ['Bergamot', 'Citrus'],
      isFavourite: true,
      createdAt: now,
      updatedAt: now,
    ),
    BrewSession(
      id: 101,
      beanId: 2,
      methodId: 20,
      brewedAt: DateTime(2026, 12, 25, 9, 0), // yesterday
      doseGrams: 19,
      yieldGrams: 38, // 1:2
      rating: 3.5,
      flavourTags: const ['Chocolate', 'citrus'],
      createdAt: now,
      updatedAt: now,
    ),
    BrewSession(
      id: 102,
      beanId: 1,
      methodId: 10,
      brewedAt: DateTime(2026, 12, 24, 9, 0), // 2 days ago
      doseGrams: 16,
      yieldGrams: 256, // 1:16
      rating: 5.0,
      flavourTags: const ['Floral', 'Citrus'],
      isFavourite: true,
      createdAt: now,
      updatedAt: now,
    ),
    BrewSession(
      id: 103,
      beanId: 2,
      methodId: null, // deleted/no method
      brewedAt: DateTime(2026, 12, 10, 9, 0), // older week, same month
      doseGrams: 15,
      yieldGrams: 225, // 1:15
      rating: null,
      createdAt: now,
      updatedAt: now,
    ),
  ];

  group('QueryEngine beans', () {
    test('hides finished/archived by default and shows when toggled', () {
      final active = QueryEngine.filterAndSortBeans(beans, const BeanQuery(), now: now);
      expect(active.map((b) => b.id), [1, 2]);
      final all = QueryEngine.filterAndSortBeans(
        beans,
        const BeanQuery(includeFinishedOrArchived: true),
        now: now,
      );
      expect(all.length, 3);
    });

    test('text search matches name, roaster, origin, notes, and roast level', () {
      expect(
        QueryEngine.filterAndSortBeans(beans, const BeanQuery(text: 'guji'), now: now)
            .map((b) => b.id),
        [1],
      );
      expect(
        QueryEngine.filterAndSortBeans(beans, const BeanQuery(text: 'hazelnut'), now: now)
            .map((b) => b.id),
        [2],
      );
      expect(
        QueryEngine.filterAndSortBeans(beans, const BeanQuery(text: 'dark'), now: now)
            .map((b) => b.id),
        [2],
      );
    });

    test('roast level and freshness filters work accurately', () {
      expect(
        QueryEngine.filterAndSortBeans(
          beans,
          const BeanQuery(roastLevel: RoastLevel.light),
          now: now,
        ).map((b) => b.id),
        [1],
      );
      expect(
        QueryEngine.filterAndSortBeans(
          beans,
          const BeanQuery(freshness: FreshnessStatus.stale),
          now: now,
        ).map((b) => b.id),
        [2],
      );
      expect(
        QueryEngine.filterAndSortBeans(
          beans,
          const BeanQuery(freshness: FreshnessStatus.peak),
          now: now,
        ).map((b) => b.id),
        [1],
      );
    });

    test('all 5 bean sort orders behave accurately (null roast date last)', () {
      const base = BeanQuery(includeFinishedOrArchived: true);
      expect(
        QueryEngine.filterAndSortBeans(beans, base.copyWith(sort: BeanSortOrder.roastDateDesc), now: now)
            .map((b) => b.id),
        [1, 2, 3],
      );
      expect(
        QueryEngine.filterAndSortBeans(beans, base.copyWith(sort: BeanSortOrder.roastDateAsc), now: now)
            .map((b) => b.id),
        [2, 1, 3],
      );
      expect(
        QueryEngine.filterAndSortBeans(beans, base.copyWith(sort: BeanSortOrder.remainingDesc), now: now)
            .map((b) => b.id),
        [1, 3, 2],
      );
      expect(
        QueryEngine.filterAndSortBeans(beans, base.copyWith(sort: BeanSortOrder.remainingAsc), now: now)
            .map((b) => b.id),
        [2, 3, 1],
      );
      expect(
        QueryEngine.filterAndSortBeans(beans, base.copyWith(sort: BeanSortOrder.nameAsc), now: now)
            .map((b) => b.id),
        [2, 3, 1],
      );
    });
  });

  group('QueryEngine brews', () {
    final beansById = {for (final b in beans) b.id: b};
    final methodsById = {for (final m in methods) m.id: m};

    test('search matches bean name, method name, grind, notes, and flavour tags', () {
      expect(
        QueryEngine.filterAndSortBrews(
          brews,
          const BrewQuery(text: 'bergamot'),
          beansById: beansById,
          methodsById: methodsById,
        ).map((b) => b.id),
        [100],
      );
      expect(
        QueryEngine.filterAndSortBrews(
          brews,
          const BrewQuery(text: 'pressure'),
          beansById: beansById,
          methodsById: methodsById,
        ).map((b) => b.id),
        [101],
      );
      expect(
        QueryEngine.filterAndSortBrews(
          brews,
          const BrewQuery(text: '24 clicks'),
          beansById: beansById,
          methodsById: methodsById,
        ).map((b) => b.id),
        [100],
      );
    });

    test('method, bean, minRating, and favourites filters', () {
      expect(
        QueryEngine.filterAndSortBrews(brews, const BrewQuery(methodId: 10)).map((b) => b.id),
        [100, 102],
      );
      expect(
        QueryEngine.filterAndSortBrews(brews, const BrewQuery(beanId: 2)).map((b) => b.id),
        [101, 103],
      );
      expect(
        QueryEngine.filterAndSortBrews(brews, const BrewQuery(minRating: 4.5)).map((b) => b.id),
        [100, 102],
      );
      expect(
        QueryEngine.filterAndSortBrews(brews, const BrewQuery(favouritesOnly: true)).map((b) => b.id),
        [100, 102],
      );
    });

    test('all 5 brew sort orders handle nulls cleanly', () {
      expect(
        QueryEngine.filterAndSortBrews(brews, const BrewQuery(sort: BrewSortOrder.dateDesc))
            .map((b) => b.id),
        [100, 101, 102, 103],
      );
      expect(
        QueryEngine.filterAndSortBrews(brews, const BrewQuery(sort: BrewSortOrder.dateAsc))
            .map((b) => b.id),
        [103, 102, 101, 100],
      );
      expect(
        QueryEngine.filterAndSortBrews(brews, const BrewQuery(sort: BrewSortOrder.ratingDesc))
            .map((b) => b.id),
        [102, 100, 101, 103],
      );
      expect(
        QueryEngine.filterAndSortBrews(brews, const BrewQuery(sort: BrewSortOrder.ratioDesc))
            .map((b) => b.id),
        [100, 102, 103, 101],
      );
      expect(
        QueryEngine.filterAndSortBrews(brews, const BrewQuery(sort: BrewSortOrder.ratioAsc))
            .map((b) => b.id),
        [101, 103, 100, 102],
      );
    });
  });

  group('StatsCalculator', () {
    test('empty dataset produces clean zero snapshot', () {
      final snap = StatsCalculator.compute(
        beans: const [],
        methods: const [],
        brews: const [],
        now: now,
      );
      expect(snap.totalBrews, 0);
      expect(snap.brewsThisWeek, 0);
      expect(snap.activeBeansCount, 0);
      expect(snap.totalRemainingGrams, 0);
      expect(snap.overallAvgRating, isNull);
      expect(snap.currentStreakDays, 0);
      expect(snap.longestStreakDays, 0);
      expect(snap.methodStats, isEmpty);
      expect(snap.beanStats, isEmpty);
      expect(snap.alerts, isEmpty);
      expect(snap.weeklyConsumption.length, 6);
      expect(snap.monthlyConsumption.length, 6);
    });

    test('computes counts, averages, consumption, streaks, tags, and alerts', () {
      final snap = StatsCalculator.compute(
        beans: beans,
        methods: methods,
        brews: brews,
        now: now,
      );
      expect(snap.activeBeansCount, 2);
      expect(snap.totalRemainingGrams, 240);
      expect(snap.totalBrews, 4);
      expect(snap.brewsThisWeek, 3);
      expect(snap.gramsThisWeek, 53); // 18 + 19 + 16
      expect(snap.gramsThisMonth, 68); // 53 + 15
      expect(snap.totalDoseGrams, 68);
      expect(snap.overallAvgRating, closeTo((4.5 + 3.5 + 5.0) / 3, 0.001));
      expect(snap.currentStreakDays, 3);
      expect(snap.longestStreakDays, 3);

      // Method stats ordered by brewCount desc
      expect(snap.methodStats.first.methodName, 'Filter');
      expect(snap.methodStats.first.brewCount, 2);
      expect(snap.methodStats.first.avgRating, closeTo(4.75, 0.001));
      expect(snap.methodStats.any((m) => m.methodName == 'No method'), isTrue);

      // Bean stats ordered by avgRating desc
      expect(snap.beanStats.first.beanName, 'Ethiopia Guji');
      expect(snap.beanStats.first.avgRating, closeTo(4.75, 0.001));

      // Top tags merge case-insensitively
      expect(snap.topTags.first.tag.toLowerCase(), 'citrus');
      expect(snap.topTags.first.count, 3);

      // Alerts: beanBeta is both stale and running low
      expect(snap.alerts.length, 1);
      expect(snap.alerts.first.bean.id, 2);
      expect(snap.alerts.first.report.needsAttention, isTrue);
      expect(snap.alerts.first.isRunningLow, isTrue);
    });

    test('streak stays active if latest brew was yesterday and resets after gap', () {
      final yesterdayBrew = brews[1];
      final active = StatsCalculator.compute(
        beans: const [],
        methods: const [],
        brews: [yesterdayBrew],
        now: now,
      );
      expect(active.currentStreakDays, 1);
      expect(active.longestStreakDays, 1);

      final oldBrew = brews[3];
      final broken = StatsCalculator.compute(
        beans: const [],
        methods: const [],
        brews: [oldBrew],
        now: now,
      );
      expect(broken.currentStreakDays, 0);
      expect(broken.longestStreakDays, 1);
    });
  });
}
