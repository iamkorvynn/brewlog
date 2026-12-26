import 'package:brewlog/domain/logic/cost_analytics.dart';
import 'package:brewlog/domain/models/brew_records.dart';
import 'package:flutter_test/flutter_test.dart';

CoffeeBean bean(int id, {double? price, double remaining = 200}) => CoffeeBean(
  id: id,
  name: 'Bean $id',
  bagSizeGrams: 250,
  remainingGrams: remaining,
  price: price,
  createdAt: DateTime(2026, 12, 1),
  updatedAt: DateTime(2026, 12, 1),
);

BrewSession brew(int beanId, double dose, DateTime at, {int? methodId}) =>
    BrewSession(
      id: at.day * 10 + beanId,
      beanId: beanId,
      methodId: methodId,
      brewedAt: at,
      doseGrams: dose,
      yieldGrams: dose * 16,
      createdAt: at,
      updatedAt: at,
    );

void main() {
  final beans = {1: bean(1, price: 500), 2: bean(2), 3: bean(3, price: 1000)};
  final brews = [
    brew(1, 15, DateTime(2026, 12, 20), methodId: 1), // 15 * 2 = 30
    brew(1, 20, DateTime(2026, 12, 21), methodId: 1), // 40
    brew(3, 15, DateTime(2026, 11, 15), methodId: 2), // 15 * 4 = 60
    brew(2, 15, DateTime(2026, 12, 22)), // unpriced
  ];

  test('brewCost is dose times price per gram', () {
    expect(CostAnalytics.brewCost(brews[0], beans), closeTo(30, 0.001));
    expect(CostAnalytics.brewCost(brews[3], beans), isNull);
  });
  test('summary counts priced vs unpriced', () {
    final s = CostAnalytics.summary(brews, beans);
    expect(s.priced, 3);
    expect(s.unpriced, 1);
    expect(s.totalCost, closeTo(130, 0.001));
    expect(s.costPerCup, closeTo(130 / 3, 0.001));
  });
  test('byBean sorted by cost per cup descending', () {
    final slices = CostAnalytics.byBean(brews, beans);
    expect(slices.map((s) => s.label), ['Bean 3', 'Bean 1']);
    expect(slices.last.costPerCup, closeTo(35, 0.001));
  });
  test('byMethod groups priced brews', () {
    final methods = {
      1: BrewMethod(
        id: 1,
        name: 'Pour over',
        createdAt: DateTime(2026),
        updatedAt: DateTime(2026),
      ),
      2: BrewMethod(
        id: 2,
        name: 'Espresso',
        createdAt: DateTime(2026),
        updatedAt: DateTime(2026),
      ),
    };
    final slices = CostAnalytics.byMethod(brews, beans, methods);
    expect(slices.first.label, 'Espresso');
    expect(slices.last.brewCount, 2);
  });
  test('byMonth oldest first with totals', () {
    final slices = CostAnalytics.byMonth(brews, beans);
    expect(slices.map((s) => s.label), ['2026-11', '2026-12']);
    expect(slices.last.totalCost, closeTo(70, 0.001));
  });
  test('stock value uses remaining grams', () {
    // Bean1 200g*2=400, Bean3 200g*4=800, Bean2 unpriced.
    expect(
      CostAnalytics.stockValue(beans.values.toList()),
      closeTo(1200, 0.001),
    );
  });
  test('projected spend from recent pace', () {
    final projected = CostAnalytics.projectedSpend(
      brews,
      beans,
      now: DateTime(2026, 12, 26),
    );
    // Dec brews in 30d window: 70 over 30 days -> 70 next 30.
    expect(projected, closeTo(70, 0.001));
  });
  test('price extremes', () {
    final extremes = CostAnalytics.priceExtremes(beans.values.toList())!;
    expect(extremes.cheapest.id, 1);
    expect(extremes.priciest.id, 3);
    expect(CostAnalytics.priceExtremes([bean(9)]), isNull);
  });
  test('formatMoney', () {
    expect(CostAnalytics.formatMoney(12.5), '₹12.50');
    expect(CostAnalytics.formatMoney(-3), '-₹3.00');
  });
  test('empty inputs are safe', () {
    final s = CostAnalytics.summary(const [], const {});
    expect(s.costPerCup, 0);
    expect(CostAnalytics.byBean(const [], const {}), isEmpty);
  });
}
