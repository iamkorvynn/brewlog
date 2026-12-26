import '../models/app_preferences.dart';
import '../models/brew_records.dart';
import '../models/lab_records.dart';
import 'freshness_calculator.dart';
import 'inventory_forecast.dart';
import 'maintenance_scheduler.dart';
import 'storage_tracker.dart';

enum DigestSeverity { urgent, soon, info }

class DigestItem {
  const DigestItem({
    required this.severity,
    required this.title,
    required this.detail,
    required this.category,
  });

  final DigestSeverity severity;
  final String title;
  final String detail;
  final String category;
}

/// Composes the in-app reminder digest from freshness, stock, forecast,
/// maintenance, storage, and wishlist state. Pure and testable; the
/// digest is a preference + preview (no notification plugin bundled).
abstract final class ReminderDigest {
  static List<DigestItem> compose({
    required AppPreferences preferences,
    required List<CoffeeBean> beans,
    required List<BrewSession> brews,
    required List<MaintenanceTask> maintenanceTasks,
    required List<StorageEvent> storageEvents,
    required List<WishlistItem> wishlistItems,
    DateTime? now,
  }) {
    final ref = now ?? DateTime.now();
    final items = <DigestItem>[];

    // Maintenance overdue / due soon.
    for (final task in MaintenanceScheduler.byUrgency(
      maintenanceTasks,
      now: ref,
    )) {
      final status = MaintenanceScheduler.status(task, now: ref);
      if (status == MaintenanceStatus.overdue) {
        items.add(
          DigestItem(
            severity: DigestSeverity.urgent,
            title: task.title,
            detail: MaintenanceScheduler.statusLabel(task, now: ref),
            category: 'maintenance',
          ),
        );
      } else if (status == MaintenanceStatus.dueToday ||
          status == MaintenanceStatus.dueSoon) {
        items.add(
          DigestItem(
            severity: DigestSeverity.soon,
            title: task.title,
            detail: MaintenanceScheduler.statusLabel(task, now: ref),
            category: 'maintenance',
          ),
        );
      }
    }

    // Forecast reorder + low stock.
    final forecasts = InventoryForecast.forecastAll(beans, brews, now: ref);
    for (final forecast in forecasts) {
      if (forecast.isLowStock) {
        items.add(
          DigestItem(
            severity: DigestSeverity.urgent,
            title: 'Reorder ${forecast.bean.name}',
            detail:
                '~${forecast.daysLeft!.toStringAsFixed(0)} days left at '
                '${forecast.gramsPerDay.toStringAsFixed(1)} g/day',
            category: 'stock',
          ),
        );
      }
    }
    for (final bean in InventoryForecast.lowStockBeans(
      beans,
      preferences.lowStockThresholdGrams,
    )) {
      if (items.any((i) => i.title.contains(bean.name))) continue;
      items.add(
        DigestItem(
          severity: DigestSeverity.soon,
          title: '${bean.name} running low',
          detail:
              '${bean.remainingGrams.toStringAsFixed(0)}g left '
              '(threshold ${preferences.lowStockThresholdGrams.toStringAsFixed(0)}g)',
          category: 'stock',
        ),
      );
    }

    // Freshness: peak ending soon, resting ready, stale.
    for (final bean in beans.where((b) => b.isActive)) {
      final events = StorageTracker.forBean(storageEvents, bean.id);
      final window = StorageTracker.peakWindow(bean, events, now: ref);
      final report = FreshnessCalculator.evaluate(bean.roastDate, now: ref);
      if (window != null &&
          window.toPeakEnd >= 0 &&
          window.toPeakEnd <= preferences.freshnessAlertDays &&
          !StorageTracker.isFrozen(events)) {
        items.add(
          DigestItem(
            severity: DigestSeverity.soon,
            title: '${bean.name} peak ending',
            detail:
                '${window.toPeakEnd.ceil()}d of peak left — brew it or freeze it',
            category: 'freshness',
          ),
        );
      } else if (window != null &&
          window.toPeakStart > 0 &&
          window.toPeakStart <= 1) {
        items.add(
          DigestItem(
            severity: DigestSeverity.info,
            title: '${bean.name} entering peak',
            detail: 'Resting done — good to brew from tomorrow',
            category: 'freshness',
          ),
        );
      }
      if (report.daysSinceRoast != null && report.daysSinceRoast! > 35) {
        items.add(
          DigestItem(
            severity: DigestSeverity.info,
            title: '${bean.name} past prime',
            detail: '${report.daysSinceRoast}d post-roast',
            category: 'freshness',
          ),
        );
      }
    }

    // Top wishlist wish as a gentle nudge.
    final openWishes = wishlistItems.where((i) => !i.isDone).toList()
      ..sort((a, b) => b.priority.compareTo(a.priority));
    if (openWishes.isNotEmpty) {
      final top = openWishes.first;
      items.add(
        DigestItem(
          severity: DigestSeverity.info,
          title: 'Wishlist: ${top.name}',
          detail:
              'Priority ${top.priority}/5'
              '${top.roaster != null ? ' · ${top.roaster}' : ''}',
          category: 'wishlist',
        ),
      );
    }

    items.sort((a, b) => a.severity.index.compareTo(b.severity.index));
    return items;
  }

  /// Plain-text digest preview, as it would read in a notification.
  static String previewText(List<DigestItem> items, {required int digestHour}) {
    final hour = digestHour.toString().padLeft(2, '0');
    if (items.isEmpty) {
      return 'BrewLog digest ($hour:00): all quiet — beans fresh, '
          'stock healthy, no care tasks due.';
    }
    final lines = [
      'BrewLog digest ($hour:00) — ${items.length} '
          '${items.length == 1 ? 'item' : 'items'}:',
      for (final item in items.take(6)) '• ${item.title} — ${item.detail}',
      if (items.length > 6) '• …and ${items.length - 6} more in the Lab',
    ];
    return lines.join('\n');
  }

  static int urgentCount(List<DigestItem> items) =>
      items.where((i) => i.severity == DigestSeverity.urgent).length;
}
