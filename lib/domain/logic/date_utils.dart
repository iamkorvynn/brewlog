/// Pure calendar and duration helpers (DST-safe day differences).
abstract final class BrewDateUtils {
  /// Returns midnight local time for [dt].
  static DateTime dateOnly(DateTime dt) => DateTime(dt.year, dt.month, dt.day);

  /// Signed calendar-day difference (`to - from`), DST-safe via UTC date math.
  static int daysBetween(DateTime from, DateTime to) {
    final start = DateTime.utc(from.year, from.month, from.day);
    final end = DateTime.utc(to.year, to.month, to.day);
    return end.difference(start).inDays;
  }

  /// Monday at 00:00 of the week containing [dt].
  static DateTime startOfWeek(DateTime dt) {
    final day = dateOnly(dt);
    return DateTime(day.year, day.month, day.day - (day.weekday - 1));
  }

  /// First day of the month containing [dt].
  static DateTime startOfMonth(DateTime dt) => DateTime(dt.year, dt.month, 1);

  static const _months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  /// Formats a date like `14 Dec 2026`.
  static String formatShortDate(DateTime dt) =>
      '${dt.day} ${_months[dt.month - 1]} ${dt.year}';

  /// Formats a date like `14 Dec`.
  static String formatDayMonth(DateTime dt) =>
      '${dt.day} ${_months[dt.month - 1]}';

  /// Formats a month like `Dec`.
  static String formatMonthShort(DateTime dt) => _months[dt.month - 1];

  /// Formats a date and 24-hour time like `14 Dec, 08:30`.
  static String formatDateTime(DateTime dt) {
    final hh = dt.hour.toString().padLeft(2, '0');
    final mm = dt.minute.toString().padLeft(2, '0');
    return '${formatDayMonth(dt)}, $hh:$mm';
  }

  /// Formats a brew duration in seconds as `m:ss` (or `h:mm:ss` for long cold brews).
  static String formatDurationSeconds(int seconds) {
    final safe = seconds < 0 ? 0 : seconds;
    final hours = safe ~/ 3600;
    final mins = (safe % 3600) ~/ 60;
    final secs = safe % 60;
    if (hours > 0) {
      return '$hours:${mins.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
    }
    return '$mins:${secs.toString().padLeft(2, '0')}';
  }

  /// Parses duration input: either `mm:ss`, `h:mm:ss`, or plain integer seconds.
  /// Returns `null` if invalid or negative.
  static int? parseDurationSeconds(String raw) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) return null;
    if (trimmed.contains(':')) {
      final parts = trimmed.split(':');
      if (parts.length == 2) {
        final mins = int.tryParse(parts[0].trim());
        final secs = int.tryParse(parts[1].trim());
        if (mins == null || secs == null || mins < 0 || secs < 0 || secs >= 60) {
          return null;
        }
        return mins * 60 + secs;
      }
      if (parts.length == 3) {
        final hrs = int.tryParse(parts[0].trim());
        final mins = int.tryParse(parts[1].trim());
        final secs = int.tryParse(parts[2].trim());
        if (hrs == null ||
            mins == null ||
            secs == null ||
            hrs < 0 ||
            mins < 0 ||
            mins >= 60 ||
            secs < 0 ||
            secs >= 60) {
          return null;
        }
        return hrs * 3600 + mins * 60 + secs;
      }
      return null;
    }
    final parsed = int.tryParse(trimmed);
    if (parsed == null || parsed < 0) return null;
    return parsed;
  }

  /// Human-friendly relative age string like `Today`, `Yesterday`, `5d ago`.
  static String formatRelativeDays(DateTime dt, {DateTime? now}) {
    final ref = now ?? DateTime.now();
    final diff = daysBetween(dt, ref);
    if (diff == 0) return 'Today';
    if (diff == 1) return 'Yesterday';
    if (diff > 1) return '${diff}d ago';
    if (diff == -1) return 'Tomorrow';
    return 'In ${-diff}d';
  }
}
