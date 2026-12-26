import '../models/brew_records.dart';
import '../models/freshness_status.dart';
import '../models/lab_records.dart';
import '../models/roast_level.dart';
import 'query_engine.dart';

/// Applies saved filter presets to beans/brews via the existing query
/// engine, and describes them in plain language.
abstract final class SavedFilterEngine {
  static BeanQuery beanQueryFor(SavedFilter filter) {
    return BeanQuery(
      text: filter.queryText ?? '',
      roastLevel: filter.roastLevel == null
          ? null
          : RoastLevel.fromCode(filter.roastLevel),
      freshness: filter.freshness == null
          ? null
          : FreshnessStatus.fromCode(filter.freshness),
      sort:
          BeanSortOrder.values
              .where((s) => s.code == filter.sortOrder)
              .firstOrNull ??
          BeanSortOrder.roastDateDesc,
    );
  }

  static BrewQuery brewQueryFor(SavedFilter filter) {
    return BrewQuery(
      text: filter.queryText ?? '',
      minRating: filter.minRating,
      favouritesOnly: filter.favouritesOnly,
      sort:
          BrewSortOrder.values
              .where((s) => s.code == filter.sortOrder)
              .firstOrNull ??
          BrewSortOrder.dateDesc,
    );
  }

  static List<CoffeeBean> applyToBeans(
    SavedFilter filter,
    List<CoffeeBean> beans,
  ) {
    return QueryEngine.filterAndSortBeans(beans, beanQueryFor(filter));
  }

  static List<BrewSession> applyToBrews(
    SavedFilter filter,
    List<BrewSession> brews, {
    Map<int, CoffeeBean> beansById = const {},
    Map<int, BrewMethod> methodsById = const {},
  }) {
    return QueryEngine.filterAndSortBrews(
      brews,
      brewQueryFor(filter),
      beansById: beansById,
      methodsById: methodsById,
    );
  }

  static int matchCount(
    SavedFilter filter, {
    required List<CoffeeBean> beans,
    required List<BrewSession> brews,
    Map<int, CoffeeBean> beansById = const {},
    Map<int, BrewMethod> methodsById = const {},
  }) {
    return filter.scope == 'beans'
        ? applyToBeans(filter, beans).length
        : applyToBrews(
            filter,
            brews,
            beansById: beansById,
            methodsById: methodsById,
          ).length;
  }

  static String describe(SavedFilter filter) {
    final parts = <String>[filter.scope == 'beans' ? 'Beans' : 'Brews'];
    if (filter.queryText != null && filter.queryText!.isNotEmpty) {
      parts.add('“${filter.queryText}”');
    }
    if (filter.minRating != null) {
      parts.add('rated ${filter.minRating!.toStringAsFixed(1)}+');
    }
    if (filter.favouritesOnly) parts.add('favourites only');
    if (filter.roastLevel != null) parts.add('roast ${filter.roastLevel}');
    if (filter.freshness != null) parts.add(filter.freshness!);
    if (filter.sortOrder != null) parts.add('sort ${filter.sortOrder}');
    return parts.join(' · ');
  }

  static String? validate({required String name, required String scope}) {
    if (name.trim().isEmpty) return 'Name the filter.';
    if (scope != 'beans' && scope != 'brews') return 'Pick beans or brews.';
    return null;
  }
}
