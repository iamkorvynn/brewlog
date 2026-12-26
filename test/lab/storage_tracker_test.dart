import 'package:brewlog/domain/logic/storage_tracker.dart';
import 'package:brewlog/domain/models/brew_records.dart';
import 'package:brewlog/domain/models/lab_records.dart';
import 'package:flutter_test/flutter_test.dart';

CoffeeBean bean({DateTime? roast}) => CoffeeBean(
  id: 1,
  name: 'Test Bean',
  roastDate: roast ?? DateTime(2026, 12, 1),
  bagSizeGrams: 250,
  remainingGrams: 200,
  createdAt: DateTime(2026, 12, 1),
  updatedAt: DateTime(2026, 12, 1),
);

StorageEvent event(String type, DateTime at, {double? grams}) => StorageEvent(
  id: at.day,
  beanId: 1,
  eventType: type,
  occurredAt: at,
  grams: grams,
  createdAt: at,
);

void main() {
  test('effective age without events is calendar age', () {
    final age = StorageTracker.effectiveAgeDays(
      bean(),
      const [],
      now: DateTime(2026, 12, 11),
    );
    expect(age, closeTo(10, 0.01));
  });
  test('frozen days are discounted from effective age', () {
    final events = [
      event('frozen', DateTime(2026, 12, 6)),
      event('thawed', DateTime(2026, 12, 16)),
    ];
    final age = StorageTracker.effectiveAgeDays(
      bean(),
      events,
      now: DateTime(2026, 12, 21),
    )!;
    // 20 calendar days - 10 frozen * 0.95 = 10.5
    expect(age, closeTo(10.5, 0.01));
    expect(
      StorageTracker.frozenDays(events, now: DateTime(2026, 12, 21)),
      closeTo(10, 0.01),
    );
    expect(StorageTracker.isFrozen(events), isFalse);
  });
  test('open freeze interval counts to now and isFrozen', () {
    final events = [event('frozen', DateTime(2026, 12, 18))];
    expect(StorageTracker.isFrozen(events), isTrue);
    expect(
      StorageTracker.frozenDays(events, now: DateTime(2026, 12, 21)),
      closeTo(3, 0.01),
    );
  });
  test('no roast date gives null age and guidance', () {
    final b = bean(roast: null);
    // bean() defaults roast; build explicitly:
    final noRoast = CoffeeBean(
      id: 2,
      name: 'No Roast',
      bagSizeGrams: 250,
      remainingGrams: 250,
      createdAt: DateTime(2026),
      updatedAt: DateTime(2026),
    );
    expect(b.roastDate, isNotNull);
    expect(StorageTracker.effectiveAgeDays(noRoast, const []), isNull);
    expect(
      StorageTracker.statusSummary(noRoast, const []),
      contains('roast date'),
    );
  });
  test('degassing decays with ~3 day half-life', () {
    expect(StorageTracker.degassingRemaining(0), 1);
    expect(StorageTracker.degassingRemaining(3), closeTo(0.5, 0.01));
    expect(StorageTracker.degassingRemaining(6), closeTo(0.25, 0.01));
    expect(StorageTracker.degassingRemaining(60), lessThan(0.01));
  });
  test('peak window boundaries', () {
    final window = StorageTracker.peakWindow(
      bean(),
      const [],
      now: DateTime(2026, 12, 11),
    )!;
    expect(window.toPeakStart, closeTo(-6, 0.01));
    expect(window.toPeakEnd, closeTo(11, 0.01));
  });
  test('status summary bands', () {
    expect(
      StorageTracker.statusSummary(
        bean(),
        const [],
        now: DateTime(2026, 12, 2),
      ),
      contains('Resting'),
    );
    expect(
      StorageTracker.statusSummary(
        bean(),
        const [],
        now: DateTime(2026, 12, 11),
      ),
      contains('Peak'),
    );
    expect(
      StorageTracker.statusSummary(
        bean(),
        const [],
        now: DateTime(2027, 1, 20),
      ),
      contains('Past prime'),
    );
  });
  test('frozen grams net of thaws', () {
    final events = [
      event('frozen', DateTime(2026, 12, 6), grams: 100),
      event('thawed', DateTime(2026, 12, 16), grams: 40),
    ];
    expect(StorageTracker.frozenGrams(events), 60);
  });
  test('validate', () {
    expect(
      StorageTracker.validate(beanId: null, eventType: 'frozen', grams: null),
      isNotNull,
    );
    expect(
      StorageTracker.validate(beanId: 1, eventType: 'bogus', grams: null),
      isNotNull,
    );
    expect(
      StorageTracker.validate(beanId: 1, eventType: 'frozen', grams: -1),
      isNotNull,
    );
    expect(
      StorageTracker.validate(beanId: 1, eventType: 'frozen', grams: 50),
      isNull,
    );
  });
  test('event labels', () {
    expect(StorageTracker.eventLabel('frozen'), 'Frozen');
    expect(StorageTracker.eventLabel('vacuum-sealed'), 'Vacuum sealed');
  });
}
