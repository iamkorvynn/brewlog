import 'package:brewlog/domain/logic/reminder_digest.dart';
import 'package:brewlog/domain/models/app_preferences.dart';
import 'package:brewlog/domain/models/brew_records.dart';
import 'package:brewlog/domain/models/lab_records.dart';
import 'package:flutter_test/flutter_test.dart';

CoffeeBean bean({
  int id = 1,
  String name = 'Bean',
  double remaining = 200,
  DateTime? roast,
}) => CoffeeBean(
  id: id,
  name: name,
  roastDate: roast,
  bagSizeGrams: 250,
  remainingGrams: remaining,
  createdAt: DateTime(2026, 12, 1),
  updatedAt: DateTime(2026, 12, 1),
);

void main() {
  final now = DateTime(2026, 12, 26);
  List<DigestItem> compose({
    List<CoffeeBean> beans = const [],
    List<MaintenanceTask> tasks = const [],
    List<WishlistItem> wishes = const [],
    AppPreferences prefs = const AppPreferences(),
  }) => ReminderDigest.compose(
    preferences: prefs,
    beans: beans,
    brews: const [],
    maintenanceTasks: tasks,
    storageEvents: const [],
    wishlistItems: wishes,
    now: now,
  );

  test('empty state composes no items and quiet preview', () {
    final items = compose();
    expect(items, isEmpty);
    expect(
      ReminderDigest.previewText(items, digestHour: 8),
      contains('all quiet'),
    );
  });
  test('overdue maintenance is urgent and first', () {
    final items = compose(
      tasks: [
        MaintenanceTask(
          id: 1,
          title: 'Descale machine',
          taskType: 'descale',
          intervalDays: 90,
          nextDueAt: DateTime(2026, 12, 20),
          createdAt: now,
          updatedAt: now,
        ),
      ],
      wishes: [
        WishlistItem(
          id: 1,
          name: 'Guji',
          priority: 5,
          createdAt: now,
          updatedAt: now,
        ),
      ],
    );
    expect(items.first.severity, DigestSeverity.urgent);
    expect(items.first.title, 'Descale machine');
    expect(ReminderDigest.urgentCount(items), 1);
  });
  test('low stock below threshold flagged', () {
    final items = compose(
      beans: [bean(name: 'Low Bean', remaining: 30)],
      prefs: const AppPreferences(lowStockThresholdGrams: 60),
    );
    expect(items.any((i) => i.title.contains('running low')), isTrue);
  });
  test('peak ending within alert window flagged', () {
    // Roasted 18 days ago: 3 days of peak left, alert window 7.
    final items = compose(
      beans: [bean(name: 'Peak Bean', roast: DateTime(2026, 12, 8))],
    );
    expect(items.any((i) => i.title.contains('peak ending')), isTrue);
  });
  test('past prime flagged as info', () {
    final items = compose(
      beans: [bean(name: 'Old Bean', roast: DateTime(2026, 11, 1))],
    );
    expect(items.any((i) => i.title.contains('past prime')), isTrue);
  });
  test('preview lists items with hour', () {
    final items = compose(
      wishes: [
        WishlistItem(
          id: 1,
          name: 'Guji',
          priority: 5,
          roaster: 'Roastery',
          createdAt: now,
          updatedAt: now,
        ),
      ],
    );
    final preview = ReminderDigest.previewText(items, digestHour: 7);
    expect(preview, contains('07:00'));
    expect(preview, contains('Wishlist: Guji'));
  });
}
