import 'package:brewlog/domain/logic/inventory_forecast.dart';
import 'package:brewlog/domain/models/brew_records.dart';
import 'package:flutter_test/flutter_test.dart';

CoffeeBean bean({int id = 1, double remaining = 150, bool finished = false}) =>
    CoffeeBean(
      id: id,
      name: 'Bean $id',
      bagSizeGrams: 250,
      remainingGrams: remaining,
      isFinished: finished,
      createdAt: DateTime(2026, 11, 1),
      updatedAt: DateTime(2026, 11, 1),
    );

BrewSession brew(int beanId, DateTime at, double dose) => BrewSession(
  id: at.day * 100 + beanId,
  beanId: beanId,
  brewedAt: at,
  doseGrams: dose,
  yieldGrams: dose * 16,
  createdAt: at,
  updatedAt: at,
);

void main() {
  final now = DateTime(2026, 12, 26);
  // 15g every day for the last 14 days.
  final dailyBrews = [
    for (var i = 0; i < 14; i++) brew(1, now.subtract(Duration(days: i)), 15),
  ];

  test('gramsPerDay near 15 for daily 15g brews', () {
    final rate = InventoryForecast.gramsPerDay(1, dailyBrews, now: now);
    expect(rate, greaterThan(10));
    expect(rate, lessThan(20));
  });
  test('no brews means zero rate and unknown forecast', () {
    expect(InventoryForecast.gramsPerDay(1, const [], now: now), 0);
    final forecast = InventoryForecast.forecastFor(bean(), const [], now: now);
    expect(forecast.isUnknown, isTrue);
    expect(forecast.daysLeft, isNull);
    expect(forecast.reorderBy, isNull);
  });
  test('days left and reorder-by from rate', () {
    final forecast = InventoryForecast.forecastFor(
      bean(remaining: 150),
      dailyBrews,
      now: now,
    );
    expect(forecast.daysLeft, isNotNull);
    expect(forecast.daysLeft!, greaterThan(5));
    expect(forecast.daysLeft!, lessThan(20));
    expect(
      forecast.reorderBy!.isBefore(now.add(const Duration(days: 20))),
      isTrue,
    );
    expect(forecast.brewsInWindow, 14);
  });
  test('suggested order rounds up to 50g and covers demand', () {
    final forecast = InventoryForecast.forecastFor(
      bean(remaining: 30),
      dailyBrews,
      now: now,
    );
    expect(forecast.suggestedOrderGrams % 50, 0);
    expect(forecast.suggestedOrderGrams, greaterThan(0));
    expect(forecast.isLowStock, isTrue);
  });
  test('old brews outside window do not count', () {
    final old = [brew(1, now.subtract(const Duration(days: 90)), 15)];
    expect(InventoryForecast.gramsPerDay(1, old, now: now), 0);
  });
  test('forecastAll sorts soonest first, unknown last, skips finished', () {
    final beans = [
      bean(id: 1, remaining: 30),
      bean(id: 2, remaining: 200),
      bean(id: 3, remaining: 100, finished: true),
    ];
    final brews = [
      ...dailyBrews,
      for (var i = 0; i < 14; i++) brew(2, now.subtract(Duration(days: i)), 15),
    ];
    final forecasts = InventoryForecast.forecastAll(beans, brews, now: now);
    expect(forecasts.map((f) => f.bean.id), [1, 2]);
  });
  test('lowStockBeans respects threshold and active only', () {
    final beans = [
      bean(id: 1, remaining: 40),
      bean(id: 2, remaining: 200),
      bean(id: 3, remaining: 10, finished: true),
    ];
    expect(InventoryForecast.lowStockBeans(beans, 60).map((b) => b.id), [1]);
  });
  test('overall pace sums active beans', () {
    final overall = InventoryForecast.overallGramsPerDay(
      [bean(id: 1), bean(id: 2, finished: true)],
      dailyBrews,
      now: now,
    );
    expect(overall, greaterThan(10));
  });
}
