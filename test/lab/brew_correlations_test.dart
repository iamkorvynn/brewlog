import 'package:brewlog/domain/logic/brew_correlations.dart';
import 'package:brewlog/domain/models/brew_records.dart';
import 'package:flutter_test/flutter_test.dart';

BrewSession brew({
  required double dose,
  required double yieldGrams,
  required double rating,
  double? temp,
  String? grind,
  int? seconds,
}) => BrewSession(
  id: (dose * 10).round(),
  brewedAt: DateTime(2026, 12, 26),
  doseGrams: dose,
  yieldGrams: yieldGrams,
  waterTempC: temp,
  grindSetting: grind,
  brewTimeSeconds: seconds,
  rating: rating,
  createdAt: DateTime(2026, 12, 26),
  updatedAt: DateTime(2026, 12, 26),
);

void main() {
  test('pearson perfect positive and negative', () {
    final up = [(x: 1.0, y: 2.0), (x: 2.0, y: 4.0), (x: 3.0, y: 6.0)];
    expect(BrewCorrelations.pearson(up), closeTo(1, 0.001));
    final down = [(x: 1.0, y: 6.0), (x: 2.0, y: 4.0), (x: 3.0, y: 2.0)];
    expect(BrewCorrelations.pearson(down), closeTo(-1, 0.001));
  });
  test('pearson undefined for small or constant data', () {
    expect(BrewCorrelations.pearson([(x: 1.0, y: 1.0)]), isNull);
    expect(
      BrewCorrelations.pearson([
        (x: 2.0, y: 1.0),
        (x: 2.0, y: 2.0),
        (x: 2.0, y: 3.0),
      ]),
      isNull,
    );
  });
  test('spearman handles monotonic nonlinear and ties', () {
    final points = [
      (x: 1.0, y: 1.0),
      (x: 2.0, y: 4.0),
      (x: 3.0, y: 9.0),
      (x: 4.0, y: 16.0),
    ];
    expect(BrewCorrelations.spearman(points), closeTo(1, 0.001));
  });
  test('slope per unit', () {
    final points = [(x: 90.0, y: 3.0), (x: 95.0, y: 4.0), (x: 100.0, y: 5.0)];
    expect(BrewCorrelations.slope(points), closeTo(0.2, 0.001));
  });
  test('grind value parsing', () {
    expect(BrewCorrelations.grindValue('18'), 18);
    expect(BrewCorrelations.grindValue('2+3 clicks'), 2);
    expect(BrewCorrelations.grindValue('fine'), isNull);
    expect(BrewCorrelations.grindValue(null), isNull);
  });
  test('analyze ranks strongest correlation first', () {
    // Rating rises exactly with temperature.
    final brews = [
      for (var i = 0; i < 6; i++)
        brew(
          dose: 15,
          yieldGrams: 240,
          rating: 2.5 + i * 0.5,
          temp: 88.0 + i,
          grind: '18',
          seconds: 180,
        ),
    ];
    final results = BrewCorrelations.analyze(brews);
    expect(results.first.variable, 'Water temp °C');
    expect(results.first.pearson, closeTo(1, 0.001));
    expect(results.first.strengthLabel, 'strong');
    expect(results.first.directionLabel, contains('higher rated'));
  });
  test('tercile means split low/mid/high', () {
    final points = [
      for (var i = 1; i <= 9; i++) (x: i.toDouble(), y: i.toDouble()),
    ];
    final terciles = BrewCorrelations.tercileMeans(points);
    expect(terciles.low, 2);
    expect(terciles.mid, 5);
    expect(terciles.high, 8);
    expect(BrewCorrelations.tercileMeans(points.take(3).toList()).low, isNull);
  });
}
