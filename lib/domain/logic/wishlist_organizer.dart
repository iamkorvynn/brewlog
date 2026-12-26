import '../models/lab_records.dart';

/// Café/beans/gear wishlist and roaster directory organization.
abstract final class WishlistOrganizer {
  static const List<String> kinds = ['beans', 'cafe', 'gear', 'roaster'];

  static String kindLabel(String kind) => switch (kind) {
    'beans' => 'Beans',
    'cafe' => 'Café',
    'gear' => 'Gear',
    'roaster' => 'Roaster',
    _ => kind,
  };

  /// Open items first by priority (5 highest), then newest; done last.
  static List<WishlistItem> sorted(List<WishlistItem> items) {
    return [...items]..sort((a, b) {
      if (a.isDone != b.isDone) return a.isDone ? 1 : -1;
      final byPriority = b.priority.compareTo(a.priority);
      if (byPriority != 0) return byPriority;
      return b.createdAt.compareTo(a.createdAt);
    });
  }

  static List<WishlistItem> filterByKind(
    List<WishlistItem> items,
    String? kind,
  ) {
    if (kind == null) return sorted(items);
    return sorted(items.where((i) => i.kind == kind).toList());
  }

  static double openEstimatedTotal(List<WishlistItem> items) => items
      .where((i) => !i.isDone && i.estimatedPrice != null)
      .fold(0.0, (sum, i) => sum + i.estimatedPrice!);

  static int openCount(List<WishlistItem> items) =>
      items.where((i) => !i.isDone).length;

  static Map<String, int> countByKind(List<WishlistItem> items) {
    final counts = <String, int>{};
    for (final item in items.where((i) => !i.isDone)) {
      counts[item.kind] = (counts[item.kind] ?? 0) + 1;
    }
    return counts;
  }

  /// Roasters sorted by rating (unrated last), then name.
  static List<RoasterEntry> roastersSorted(List<RoasterEntry> roasters) {
    return [...roasters]..sort((a, b) {
      final ar = a.rating;
      final br = b.rating;
      if (ar == null && br == null) return a.name.compareTo(b.name);
      if (ar == null) return 1;
      if (br == null) return -1;
      final byRating = br.compareTo(ar);
      return byRating != 0 ? byRating : a.name.compareTo(b.name);
    });
  }

  static double? averageRoasterRating(List<RoasterEntry> roasters) {
    final rated = roasters.where((r) => r.rating != null).toList();
    if (rated.isEmpty) return null;
    return rated.fold(0.0, (sum, r) => sum + r.rating!) / rated.length;
  }

  static List<RoasterEntry> searchRoasters(
    List<RoasterEntry> roasters,
    String query,
  ) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return roastersSorted(roasters);
    return roastersSorted(
      roasters
          .where(
            (r) =>
                r.name.toLowerCase().contains(q) ||
                (r.location?.toLowerCase().contains(q) ?? false),
          )
          .toList(),
    );
  }

  static String? validateItem({
    required String name,
    required int priority,
    required double? estimatedPrice,
  }) {
    if (name.trim().isEmpty) return 'Name what you want to try.';
    if (priority < 1 || priority > 5) return 'Priority is 1-5.';
    if (estimatedPrice != null && estimatedPrice < 0) {
      return 'Estimated price cannot be negative.';
    }
    return null;
  }

  static String? validateRoaster({required String name, double? rating}) {
    if (name.trim().isEmpty) return 'Name the roaster.';
    if (rating != null && (rating < 1 || rating > 5)) {
      return 'Rating is 1-5.';
    }
    return null;
  }
}
