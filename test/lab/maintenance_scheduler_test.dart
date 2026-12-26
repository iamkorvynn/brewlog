import 'package:brewlog/domain/logic/maintenance_scheduler.dart';
import 'package:brewlog/domain/models/lab_records.dart';
import 'package:flutter_test/flutter_test.dart';

MaintenanceTask task({
  required DateTime due,
  int interval = 90,
  bool active = true,
  int completions = 0,
}) => MaintenanceTask(
  id: 1,
  title: 'Descale',
  taskType: 'descale',
  intervalDays: interval,
  nextDueAt: due,
  completionCount: completions,
  isActive: active,
  createdAt: DateTime(2026, 12, 1),
  updatedAt: DateTime(2026, 12, 1),
);

void main() {
  final now = DateTime(2026, 12, 26, 10);
  test('status bands by days until due', () {
    expect(
      MaintenanceScheduler.status(task(due: DateTime(2026, 12, 20)), now: now),
      MaintenanceStatus.overdue,
    );
    expect(
      MaintenanceScheduler.status(task(due: DateTime(2026, 12, 26)), now: now),
      MaintenanceStatus.dueToday,
    );
    expect(
      MaintenanceScheduler.status(task(due: DateTime(2026, 12, 30)), now: now),
      MaintenanceStatus.dueSoon,
    );
    expect(
      MaintenanceScheduler.status(task(due: DateTime(2027, 2, 1)), now: now),
      MaintenanceStatus.scheduled,
    );
    expect(
      MaintenanceScheduler.status(
        task(due: DateTime(2026, 12, 20), active: false),
        now: now,
      ),
      MaintenanceStatus.inactive,
    );
  });
  test('status labels', () {
    expect(
      MaintenanceScheduler.statusLabel(
        task(due: DateTime(2026, 12, 23)),
        now: now,
      ),
      'Overdue by 3d',
    );
    expect(
      MaintenanceScheduler.statusLabel(
        task(due: DateTime(2026, 12, 26)),
        now: now,
      ),
      'Due today',
    );
  });
  test('complete reschedules and counts', () {
    final done = MaintenanceScheduler.complete(
      task(due: DateTime(2026, 12, 20), completions: 2),
      now: now,
    );
    expect(done.lastDoneAt, now);
    expect(done.nextDueAt, now.add(const Duration(days: 90)));
    expect(done.completionCount, 3);
  });
  test('snooze pushes from later of due/now', () {
    final snoozed = MaintenanceScheduler.snooze(
      task(due: DateTime(2026, 12, 20)),
      7,
      now: now,
    );
    expect(snoozed.nextDueAt, now.add(const Duration(days: 7)));
    final future = MaintenanceScheduler.snooze(
      task(due: DateTime(2027, 1, 10)),
      7,
      now: now,
    );
    expect(future.nextDueAt, DateTime(2027, 1, 17));
  });
  test('byUrgency sorts and excludes paused', () {
    final tasks = [
      task(due: DateTime(2027, 1, 10)),
      task(due: DateTime(2026, 12, 20)),
      task(due: DateTime(2026, 12, 19), active: false),
    ];
    final sorted = MaintenanceScheduler.byUrgency(tasks, now: now);
    expect(sorted.length, 2);
    expect(sorted.first.nextDueAt, DateTime(2026, 12, 20));
    expect(MaintenanceScheduler.overdueCount(tasks, now: now), 1);
    expect(MaintenanceScheduler.dueWithinCount(tasks, 7, now: now), 1);
  });
  test('descale interval by hardness', () {
    expect(MaintenanceScheduler.descaleIntervalForHardness(40), 180);
    expect(MaintenanceScheduler.descaleIntervalForHardness(90), 120);
    expect(MaintenanceScheduler.descaleIntervalForHardness(150), 90);
    expect(MaintenanceScheduler.descaleIntervalForHardness(200), 60);
    expect(MaintenanceScheduler.descaleIntervalForHardness(300), 30);
  });
  test('suggested intervals and labels', () {
    expect(MaintenanceScheduler.suggestedIntervalDays('backflush'), 7);
    expect(MaintenanceScheduler.typeLabel('filter-change'), 'Filter change');
  });
  test('validate', () {
    expect(
      MaintenanceScheduler.validate(title: ' ', intervalDays: 30),
      isNotNull,
    );
    expect(
      MaintenanceScheduler.validate(title: 'x', intervalDays: 0),
      isNotNull,
    );
    expect(MaintenanceScheduler.validate(title: 'x', intervalDays: 30), isNull);
  });
}
