import 'package:brewlog/domain/logic/brew_timer_engine.dart';
import 'package:brewlog/domain/models/lab_records.dart';
import 'package:flutter_test/flutter_test.dart';

TimerStep step(int id, String title, int seconds, int order, {double? water}) {
  final now = DateTime(2026, 12, 26);
  return TimerStep(
    id: id,
    title: title,
    durationSeconds: seconds,
    targetWaterGrams: water,
    sortOrder: order,
    createdAt: now,
    updatedAt: now,
  );
}

TimerLap lap(String session, int split, int total) {
  final now = DateTime(2026, 12, 26);
  return TimerLap(
    id: total,
    sessionLabel: session,
    stepTitle: 'Pour',
    splitSeconds: split,
    totalSeconds: total,
    recordedAt: now,
    createdAt: now,
  );
}

void main() {
  final steps = [
    step(2, 'First pour', 60, 1, water: 150),
    step(1, 'Bloom', 45, 0, water: 50),
    step(3, 'Drawdown', 90, 2),
  ];

  test('ordered sorts by sortOrder then id', () {
    expect(BrewTimerEngine.ordered(steps).map((s) => s.title), [
      'Bloom',
      'First pour',
      'Drawdown',
    ]);
  });
  test('total and cumulative ends', () {
    expect(BrewTimerEngine.totalSeconds(steps), 195);
    expect(BrewTimerEngine.cumulativeEnds(steps), [45, 105, 195]);
    expect(BrewTimerEngine.totalSeconds(const []), 0);
  });
  test('activeStepIndex across boundaries', () {
    expect(BrewTimerEngine.activeStepIndex(steps, -1), -1);
    expect(BrewTimerEngine.activeStepIndex(steps, 0), 0);
    expect(BrewTimerEngine.activeStepIndex(steps, 44), 0);
    expect(BrewTimerEngine.activeStepIndex(steps, 45), 1);
    expect(BrewTimerEngine.activeStepIndex(steps, 194), 2);
    expect(BrewTimerEngine.activeStepIndex(steps, 195), 3);
    expect(BrewTimerEngine.activeStepIndex(const [], 10), -1);
  });
  test('isFinished and secondsLeftInStep', () {
    expect(BrewTimerEngine.isFinished(steps, 195), isTrue);
    expect(BrewTimerEngine.isFinished(steps, 194), isFalse);
    expect(BrewTimerEngine.secondsLeftInStep(steps, 30), 15);
    expect(BrewTimerEngine.secondsLeftInStep(steps, 200), 0);
  });
  test('progress and stepProgress clamp', () {
    expect(BrewTimerEngine.progress(steps, 0), 0);
    expect(BrewTimerEngine.progress(steps, 999), 1);
    expect(BrewTimerEngine.progress(const [], 10), 0);
    expect(BrewTimerEngine.stepProgress(steps, 45), closeTo(0, 0.001));
    expect(BrewTimerEngine.stepProgress(steps, 75), closeTo(0.5, 0.001));
  });
  test('targetWaterAt follows active step', () {
    expect(BrewTimerEngine.targetWaterAt(steps, 10), 50);
    expect(BrewTimerEngine.targetWaterAt(steps, 60), 150);
    expect(BrewTimerEngine.targetWaterAt(steps, 150), isNull);
  });
  test('lapSplit from previous totals', () {
    expect(BrewTimerEngine.lapSplit(45, const []), 45);
    expect(BrewTimerEngine.lapSplit(105, const [45]), 60);
    expect(BrewTimerEngine.lapSplit(40, const [45]), 0);
  });
  test('splitStats and lapsBySession', () {
    final laps = [lap('A', 45, 45), lap('A', 60, 105), lap('B', 50, 50)];
    final stats = BrewTimerEngine.splitStats(laps)!;
    expect(stats.fastest, 45);
    expect(stats.slowest, 60);
    expect(stats.average, closeTo(51.67, 0.01));
    expect(BrewTimerEngine.splitStats(const []), isNull);
    final grouped = BrewTimerEngine.lapsBySession(laps);
    expect(grouped.keys, containsAll(['A', 'B']));
    expect(grouped['A']!.first.totalSeconds, 45);
  });
  test('formatClock', () {
    expect(BrewTimerEngine.formatClock(0), '0:00');
    expect(BrewTimerEngine.formatClock(65), '1:05');
    expect(BrewTimerEngine.formatClock(3661), '1:01:01');
    expect(BrewTimerEngine.formatClock(-5), '0:00');
  });
  test('parseDuration accepts m:ss, seconds, s suffix', () {
    expect(BrewTimerEngine.parseDuration('0:45'), 45);
    expect(BrewTimerEngine.parseDuration('2:00'), 120);
    expect(BrewTimerEngine.parseDuration('90'), 90);
    expect(BrewTimerEngine.parseDuration('90s'), 90);
    expect(BrewTimerEngine.parseDuration('1:75'), isNull);
    expect(BrewTimerEngine.parseDuration('abc'), isNull);
    expect(BrewTimerEngine.parseDuration(''), isNull);
  });
  test('validateStep', () {
    expect(
      BrewTimerEngine.validateStep(title: ' ', durationSeconds: 45),
      isNotNull,
    );
    expect(
      BrewTimerEngine.validateStep(title: 'Bloom', durationSeconds: null),
      isNotNull,
    );
    expect(
      BrewTimerEngine.validateStep(title: 'Bloom', durationSeconds: 7200),
      isNotNull,
    );
    expect(
      BrewTimerEngine.validateStep(title: 'Bloom', durationSeconds: 45),
      isNull,
    );
  });
}
