import '../models/brew_records.dart';
import '../models/freshness_status.dart';
import '../models/roast_level.dart';
import 'freshness_calculator.dart';

enum BeanSortOrder {
  roastDateDesc('roast_date_desc', 'Newest roast'),
  roastDateAsc('roast_date_asc', 'Oldest roast'),
  remainingDesc('remaining_desc', 'Most remaining'),
  remainingAsc('remaining_asc', 'Least remaining'),
  nameAsc('name_asc', 'Name A–Z');

  const BeanSortOrder(this.code, this.label);
  final String code;
  final String label;
}

class BeanQuery {
  const BeanQuery({
    this.text = '',
    this.roastLevel,
    this.freshness,
    this.includeFinishedOrArchived = false,
    this.sort = BeanSortOrder.roastDateDesc,
  });

  final String text;
  final RoastLevel? roastLevel;
  final FreshnessStatus? freshness;
  final bool includeFinishedOrArchived;
  final BeanSortOrder sort;

  bool get hasActiveFilters =>
      text.trim().isNotEmpty ||
      roastLevel != null ||
      freshness != null ||
      includeFinishedOrArchived;

  BeanQuery copyWith({
    String? text,
    Object? roastLevel = _sentinel,
    Object? freshness = _sentinel,
    bool? includeFinishedOrArchived,
    BeanSortOrder? sort,
  }) {
    return BeanQuery(
      text: text ?? this.text,
      roastLevel: roastLevel == _sentinel
          ? this.roastLevel
          : roastLevel as RoastLevel?,
      freshness:
          freshness == _sentinel ? this.freshness : freshness as FreshnessStatus?,
      includeFinishedOrArchived:
          includeFinishedOrArchived ?? this.includeFinishedOrArchived,
      sort: sort ?? this.sort,
    );
  }
}

enum BrewSortOrder {
  dateDesc('date_desc', 'Newest first'),
  dateAsc('date_asc', 'Oldest first'),
  ratingDesc('rating_desc', 'Highest rated'),
  ratioDesc('ratio_desc', 'Widest ratio'),
  ratioAsc('ratio_asc', 'Tightest ratio');

  const BrewSortOrder(this.code, this.label);
  final String code;
  final String label;
}

class BrewQuery {
  const BrewQuery({
    this.text = '',
    this.methodId,
    this.beanId,
    this.minRating,
    this.favouritesOnly = false,
    this.sort = BrewSortOrder.dateDesc,
  });

  final String text;
  final int? methodId;
  final int? beanId;
  final double? minRating;
  final bool favouritesOnly;
  final BrewSortOrder sort;

  bool get hasActiveFilters =>
      text.trim().isNotEmpty ||
      methodId != null ||
      beanId != null ||
      minRating != null ||
      favouritesOnly;

  BrewQuery copyWith({
    String? text,
    Object? methodId = _sentinel,
    Object? beanId = _sentinel,
    Object? minRating = _sentinel,
    bool? favouritesOnly,
    BrewSortOrder? sort,
  }) {
    return BrewQuery(
      text: text ?? this.text,
      methodId: methodId == _sentinel ? this.methodId : methodId as int?,
      beanId: beanId == _sentinel ? this.beanId : beanId as int?,
      minRating: minRating == _sentinel ? this.minRating : minRating as double?,
      favouritesOnly: favouritesOnly ?? this.favouritesOnly,
      sort: sort ?? this.sort,
    );
  }
}

/// Pure filtering and sorting engine for beans and brews.
abstract final class QueryEngine {
  static List<CoffeeBean> filterAndSortBeans(
    List<CoffeeBean> beans,
    BeanQuery query, {
    DateTime? now,
  }) {
    final search = query.text.trim().toLowerCase();
    final filtered = beans.where((bean) {
      if (!query.includeFinishedOrArchived && !bean.isActive) return false;
      if (query.roastLevel != null && bean.roastLevel != query.roastLevel) {
        return false;
      }
      if (query.freshness != null) {
        final report = FreshnessCalculator.evaluate(bean.roastDate, now: now);
        if (report.status != query.freshness) return false;
      }
      if (search.isNotEmpty) {
        final hay = [
          bean.name,
          bean.roaster ?? '',
          bean.origin ?? '',
          bean.notes ?? '',
          bean.roastLevel.label,
        ].join(' ').toLowerCase();
        if (!hay.contains(search)) return false;
      }
      return true;
    }).toList();

    filtered.sort((a, b) {
      switch (query.sort) {
        case BeanSortOrder.roastDateDesc:
          final ad = a.roastDate;
          final bd = b.roastDate;
          if (ad == null && bd == null) return a.name.toLowerCase().compareTo(b.name.toLowerCase());
          if (ad == null) return 1;
          if (bd == null) return -1;
          final cmp = bd.compareTo(ad);
          return cmp != 0 ? cmp : a.name.toLowerCase().compareTo(b.name.toLowerCase());
        case BeanSortOrder.roastDateAsc:
          final ad = a.roastDate;
          final bd = b.roastDate;
          if (ad == null && bd == null) return a.name.toLowerCase().compareTo(b.name.toLowerCase());
          if (ad == null) return 1;
          if (bd == null) return -1;
          final cmp = ad.compareTo(bd);
          return cmp != 0 ? cmp : a.name.toLowerCase().compareTo(b.name.toLowerCase());
        case BeanSortOrder.remainingDesc:
          final cmp = b.remainingGrams.compareTo(a.remainingGrams);
          return cmp != 0 ? cmp : a.name.toLowerCase().compareTo(b.name.toLowerCase());
        case BeanSortOrder.remainingAsc:
          final cmp = a.remainingGrams.compareTo(b.remainingGrams);
          return cmp != 0 ? cmp : a.name.toLowerCase().compareTo(b.name.toLowerCase());
        case BeanSortOrder.nameAsc:
          return a.name.toLowerCase().compareTo(b.name.toLowerCase());
      }
    });

    return filtered;
  }

  static List<BrewSession> filterAndSortBrews(
    List<BrewSession> brews,
    BrewQuery query, {
    Map<int, CoffeeBean> beansById = const {},
    Map<int, BrewMethod> methodsById = const {},
  }) {
    final search = query.text.trim().toLowerCase();
    final filtered = brews.where((brew) {
      if (query.methodId != null && brew.methodId != query.methodId) {
        return false;
      }
      if (query.beanId != null && brew.beanId != query.beanId) {
        return false;
      }
      if (query.favouritesOnly && !brew.isFavourite) {
        return false;
      }
      if (query.minRating != null) {
        if (brew.rating == null || brew.rating! < query.minRating!) {
          return false;
        }
      }
      if (search.isNotEmpty) {
        final beanName = brew.beanId != null ? (beansById[brew.beanId]?.name ?? '') : '';
        final methodName =
            brew.methodId != null ? (methodsById[brew.methodId]?.name ?? '') : '';
        final hay = [
          beanName,
          methodName,
          brew.grindSetting ?? '',
          brew.tastingNotes ?? '',
          ...brew.flavourTags,
        ].join(' ').toLowerCase();
        if (!hay.contains(search)) return false;
      }
      return true;
    }).toList();

    filtered.sort((a, b) {
      switch (query.sort) {
        case BrewSortOrder.dateDesc:
          return b.brewedAt.compareTo(a.brewedAt);
        case BrewSortOrder.dateAsc:
          return a.brewedAt.compareTo(b.brewedAt);
        case BrewSortOrder.ratingDesc:
          final ar = a.rating ?? -1;
          final br = b.rating ?? -1;
          final cmp = br.compareTo(ar);
          return cmp != 0 ? cmp : b.brewedAt.compareTo(a.brewedAt);
        case BrewSortOrder.ratioDesc:
          final cmp = b.ratio.compareTo(a.ratio);
          return cmp != 0 ? cmp : b.brewedAt.compareTo(a.brewedAt);
        case BrewSortOrder.ratioAsc:
          final cmp = a.ratio.compareTo(b.ratio);
          return cmp != 0 ? cmp : b.brewedAt.compareTo(a.brewedAt);
      }
    });

    return filtered;
  }
}

const Object _sentinel = Object();
