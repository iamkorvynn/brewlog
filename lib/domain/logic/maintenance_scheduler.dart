import '../models/lab_records.dart';

enum MaintenanceStatus { overdue, dueToday, dueSoon, scheduled, inactive }

/// Equipment maintenance scheduling: descale, backflush, burr cleaning,
/// filter changes — recurring tasks with due states and completion.
abstract final class MaintenanceScheduler {
  static const List<String> taskTypes = [
    'descale',
    'backflush',
    'clean',
    'burr-check',
    'filter-change',
    'gasket',
    'calibrate',
    'other',
  ];

  static String typeLabel(String type) => switch (type) {
    'descale' => 'Descale',
    'backflush' => 'Backflush',
    'clean' => 'Clean',
    'burr-check' => 'Burr check',
    'filter-change' => 'Filter change',
    'gasket' => 'Gasket',
    'calibrate' => 'Calibrate',
    _ => 'Other',
  };

  /// Suggested interval (days) per type — reference copy for the form.
  static int suggestedIntervalDays(String type) => switch (type) {
    'descale' => 90,
    'backflush' => 7,
    'clean' => 30,
    'burr-check' => 180,
    'filter-change' => 60,
    'gasket' => 365,
    'calibrate' => 90,
    _ => 30,
  };

  static int daysUntilDue(MaintenanceTask task, {DateTime? now}) {
    final ref = now ?? DateTime.now();
    final today = DateTime(ref.year, ref.month, ref.day);
    final due = DateTime(
      task.nextDueAt.year,
      task.nextDueAt.month,
      task.nextDueAt.day,
    );
    return due.difference(today).inDays;
  }

  static MaintenanceStatus status(MaintenanceTask task, {DateTime? now}) {
    if (!task.isActive) return MaintenanceStatus.inactive;
    final days = daysUntilDue(task, now: now);
    if (days < 0) return MaintenanceStatus.overdue;
    if (days == 0) return MaintenanceStatus.dueToday;
    if (days <= 7) return MaintenanceStatus.dueSoon;
    return MaintenanceStatus.scheduled;
  }

  static String statusLabel(MaintenanceTask task, {DateTime? now}) {
    final days = daysUntilDue(task, now: now);
    return switch (status(task, now: now)) {
      MaintenanceStatus.overdue => 'Overdue by ${-days}d',
      MaintenanceStatus.dueToday => 'Due today',
      MaintenanceStatus.dueSoon => 'Due in ${days}d',
      MaintenanceStatus.scheduled => 'Due in ${days}d',
      MaintenanceStatus.inactive => 'Paused',
    };
  }

  /// Task after completion: lastDone=now, nextDue=now+interval, count+1.
  static MaintenanceTask complete(MaintenanceTask task, {DateTime? now}) {
    final ref = now ?? DateTime.now();
    return task.copyWith(
      lastDoneAt: ref,
      nextDueAt: ref.add(Duration(days: task.intervalDays)),
      completionCount: task.completionCount + 1,
      updatedAt: ref,
    );
  }

  /// Snooze by pushing nextDue out [days] from today (or current due).
  static MaintenanceTask snooze(
    MaintenanceTask task,
    int days, {
    DateTime? now,
  }) {
    final ref = now ?? DateTime.now();
    final base = task.nextDueAt.isAfter(ref) ? task.nextDueAt : ref;
    return task.copyWith(
      nextDueAt: base.add(Duration(days: days)),
      updatedAt: ref,
    );
  }

  /// Active tasks sorted most urgent first.
  static List<MaintenanceTask> byUrgency(
    List<MaintenanceTask> tasks, {
    DateTime? now,
  }) {
    return tasks.where((t) => t.isActive).toList()..sort(
      (a, b) => daysUntilDue(a, now: now).compareTo(daysUntilDue(b, now: now)),
    );
  }

  static int overdueCount(List<MaintenanceTask> tasks, {DateTime? now}) => tasks
      .where((t) => status(t, now: now) == MaintenanceStatus.overdue)
      .length;

  static int dueWithinCount(
    List<MaintenanceTask> tasks,
    int days, {
    DateTime? now,
  }) => tasks
      .where((t) => t.isActive && daysUntilDue(t, now: now) <= days)
      .length;

  /// Descale urgency from water hardness: harder water, shorter interval.
  /// Returns a suggested descale interval in days for a GH ppm value.
  static int descaleIntervalForHardness(double ghPpm) {
    if (ghPpm <= 50) return 180;
    if (ghPpm <= 100) return 120;
    if (ghPpm <= 175) return 90;
    if (ghPpm <= 250) return 60;
    return 30;
  }

  static String? validate({required String title, required int? intervalDays}) {
    if (title.trim().isEmpty) return 'Name the task.';
    if (intervalDays == null || intervalDays <= 0) {
      return 'Enter an interval in days above 0.';
    }
    if (intervalDays > 3650) return 'Interval looks too long (max 10 years).';
    return null;
  }
}
