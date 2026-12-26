import '../models/brew_records.dart';
import '../models/lab_records.dart';

/// Bean storage / degassing model.
///
/// Freezing pauses ageing: days spent frozen count at [frozenAgeFactor]
/// (near-zero) toward effective age, so a bag frozen at peak stays near
/// peak after thawing. Degassing follows a simple exponential CO2 release
/// curve over the first days post-roast.
abstract final class StorageTracker {
  static const List<String> eventTypes = [
    'opened',
    'frozen',
    'thawed',
    'degassing-note',
    'vacuum-sealed',
    'moved',
  ];

  /// Fraction of a frozen day that counts toward effective age.
  static const double frozenAgeFactor = 0.05;

  static String eventLabel(String type) => switch (type) {
    'opened' => 'Opened',
    'frozen' => 'Frozen',
    'thawed' => 'Thawed',
    'degassing-note' => 'Degassing note',
    'vacuum-sealed' => 'Vacuum sealed',
    'moved' => 'Moved',
    _ => type,
  };

  static List<StorageEvent> forBean(List<StorageEvent> events, int beanId) {
    final list = events.where((e) => e.beanId == beanId).toList()
      ..sort((a, b) => a.occurredAt.compareTo(b.occurredAt));
    return list;
  }

  /// Whether the bean is currently frozen (last freeze/thaw event wins).
  static bool isFrozen(List<StorageEvent> beanEvents) {
    var frozen = false;
    for (final e in beanEvents) {
      if (e.eventType == 'frozen') frozen = true;
      if (e.eventType == 'thawed') frozen = false;
    }
    return frozen;
  }

  /// Total days spent frozen up to [now] (open freeze interval included).
  static double frozenDays(List<StorageEvent> beanEvents, {DateTime? now}) {
    final ref = now ?? DateTime.now();
    var total = 0.0;
    DateTime? frozenSince;
    for (final e in beanEvents) {
      if (e.eventType == 'frozen') frozenSince ??= e.occurredAt;
      if (e.eventType == 'thawed' && frozenSince != null) {
        total += e.occurredAt.difference(frozenSince).inMinutes / 1440;
        frozenSince = null;
      }
    }
    if (frozenSince != null && ref.isAfter(frozenSince)) {
      total += ref.difference(frozenSince).inMinutes / 1440;
    }
    return total < 0 ? 0 : total;
  }

  /// Effective age in days: calendar age with frozen time discounted.
  static double? effectiveAgeDays(
    CoffeeBean bean,
    List<StorageEvent> beanEvents, {
    DateTime? now,
  }) {
    final roast = bean.roastDate;
    if (roast == null) return null;
    final ref = now ?? DateTime.now();
    final calendar = ref.difference(roast).inMinutes / 1440;
    if (calendar < 0) return null;
    final frozen = frozenDays(beanEvents, now: ref);
    final effective = calendar - frozen * (1 - frozenAgeFactor);
    return effective < 0 ? 0 : effective;
  }

  /// Estimated CO2 degassing remaining, 0..1 (exponential decay, ~3-day
  /// half-life over effective age). 1 = just roasted.
  static double degassingRemaining(double effectiveAgeDays) {
    if (effectiveAgeDays <= 0) return 1;
    // exp(-ln2 * age / 3)
    var value = 1.0;
    var remaining = effectiveAgeDays;
    // Avoid dart:math dependency cycles in tests: use pow via loop-free exp.
    value = _exp(-0.23104906018664842 * remaining);
    return value.clamp(0.0, 1.0);
  }

  static double _exp(double x) {
    // Taylor series is inaccurate for large |x|; clamp domain first.
    if (x < -20) return 0;
    var term = 1.0;
    var sum = 1.0;
    for (var i = 1; i <= 24; i++) {
      term *= x / i;
      sum += term;
    }
    return sum;
  }

  /// Days until peak window starts (effective age 4) / ends (21).
  /// Negative when already past that boundary; null without roast date.
  static ({double toPeakStart, double toPeakEnd})? peakWindow(
    CoffeeBean bean,
    List<StorageEvent> beanEvents, {
    DateTime? now,
  }) {
    final age = effectiveAgeDays(bean, beanEvents, now: now);
    if (age == null) return null;
    return (toPeakStart: 4 - age, toPeakEnd: 21 - age);
  }

  /// Plain-language storage status for a bean.
  static String statusSummary(
    CoffeeBean bean,
    List<StorageEvent> beanEvents, {
    DateTime? now,
  }) {
    final age = effectiveAgeDays(bean, beanEvents, now: now);
    if (age == null) return 'Add a roast date to track freshness.';
    final frozen = isFrozen(beanEvents);
    final base = switch (age) {
      < 4 => 'Resting — degassing, peak in ${(4 - age).ceil()}d',
      <= 21 => 'Peak window — ${(21 - age).ceil()}d of peak left',
      <= 35 => 'Fading — use soon or freeze the rest',
      _ => 'Past prime — best for milk drinks or cold brew',
    };
    return frozen ? '$base · currently frozen (ageing paused)' : base;
  }

  /// Grams currently frozen across events (frozen minus thawed amounts).
  static double frozenGrams(List<StorageEvent> beanEvents) {
    var grams = 0.0;
    for (final e in beanEvents) {
      if (e.grams == null) continue;
      if (e.eventType == 'frozen') grams += e.grams!;
      if (e.eventType == 'thawed') grams -= e.grams!;
    }
    return grams < 0 ? 0 : grams;
  }

  static String? validate({
    required int? beanId,
    required String eventType,
    required double? grams,
  }) {
    if (beanId == null) return 'Pick a bean first.';
    if (!eventTypes.contains(eventType)) return 'Pick an event type.';
    if (grams != null && grams < 0) return 'Grams cannot be negative.';
    return null;
  }
}
