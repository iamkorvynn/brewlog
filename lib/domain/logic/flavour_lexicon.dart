/// Static reference flavour lexicon (copy only — never seeded as user data)
/// plus validation, lookup, search, and palate trend analysis.
library;

import '../models/brew_records.dart';
import '../models/lab_records.dart';

/// One flavour category in the reference wheel taxonomy.
class FlavourCategory {
  const FlavourCategory({
    required this.name,
    required this.descriptors,
  });

  final String name;
  final List<String> descriptors;
}

/// Pure functions over the reference flavour wheel taxonomy.
abstract final class FlavourLexicon {
  /// Reference taxonomy of coffee flavour categories and descriptors.
  static const List<FlavourCategory> categories = [
    FlavourCategory(
      name: 'Fruity',
      descriptors: [
        'Berry',
        'Citrus',
        'Stone fruit',
        'Tropical',
        'Apple',
        'Grape',
      ],
    ),
    FlavourCategory(
      name: 'Floral',
      descriptors: [
        'Jasmine',
        'Bergamot',
        'Rose',
        'Lavender',
        'Honeysuckle',
        'Chamomile',
      ],
    ),
    FlavourCategory(
      name: 'Sweet',
      descriptors: [
        'Caramel',
        'Honey',
        'Brown sugar',
        'Vanilla',
        'Maple',
        'Molasses',
      ],
    ),
    FlavourCategory(
      name: 'Nutty',
      descriptors: [
        'Almond',
        'Hazelnut',
        'Peanut',
        'Walnut',
        'Pecan',
        'Toasted nut',
      ],
    ),
    FlavourCategory(
      name: 'Cocoa',
      descriptors: [
        'Dark chocolate',
        'Milk chocolate',
        'Cacao nib',
        'Fudge',
        'Mocha',
        'Cocoa powder',
      ],
    ),
    FlavourCategory(
      name: 'Spice',
      descriptors: [
        'Cinnamon',
        'Clove',
        'Cardamom',
        'Nutmeg',
        'Black pepper',
        'Anise',
      ],
    ),
    FlavourCategory(
      name: 'Roasted',
      descriptors: [
        'Toast',
        'Malt',
        'Smoky',
        'Cedar',
        'Tobacco',
        'Ash',
      ],
    ),
    FlavourCategory(
      name: 'Sour-Green',
      descriptors: [
        'Herbal',
        'Grassy',
        'Green tea',
        'Tart',
        'Winey',
        'Vegetal',
      ],
    ),
    FlavourCategory(
      name: 'Other',
      descriptors: [
        'Earthy',
        'Musty',
        'Woody',
        'Butter',
        'Cream',
        'Mineral',
      ],
    ),
  ];

  /// Ordered list of category names.
  static List<String> get categoryNames =>
      [for (final c in categories) c.name];

  /// Returns descriptors belonging to [category] (case-insensitive),
  /// or an empty list if not found.
  static List<String> descriptorsFor(String category) {
    final target = category.trim().toLowerCase();
    for (final c in categories) {
      if (c.name.toLowerCase() == target) return c.descriptors;
    }
    return const [];
  }

  /// Looks up the category name for a given [descriptor] (case-insensitive).
  /// Returns `'Other'` if the descriptor is not in the static taxonomy.
  static String categoryForDescriptor(String descriptor) {
    final target = descriptor.trim().toLowerCase();
    if (target.isEmpty) return 'Other';
    for (final c in categories) {
      for (final d in c.descriptors) {
        if (d.toLowerCase() == target) return c.name;
      }
    }
    return 'Other';
  }

  /// Searches descriptors matching [query] (case-insensitive substring).
  /// Returns `(category, descriptor)` pairs.
  static List<({String category, String descriptor})> searchDescriptors(
    String query,
  ) {
    final q = query.trim().toLowerCase();
    final results = <({String category, String descriptor})>[];
    for (final c in categories) {
      for (final d in c.descriptors) {
        if (q.isEmpty ||
            d.toLowerCase().contains(q) ||
            c.name.toLowerCase().contains(q)) {
          results.add((category: c.name, descriptor: d));
        }
      }
    }
    return results;
  }

  /// Validates a new flavour entry draft. Returns an error message or null.
  static String? validate({
    required String category,
    required String descriptor,
    required double intensity,
  }) {
    if (category.trim().isEmpty) return 'Select a flavour category.';
    if (descriptor.trim().isEmpty) return 'Select or enter a descriptor.';
    if (intensity.isNaN || intensity < 0 || intensity > 5) {
      return 'Intensity must be between 0 and 5.';
    }
    return null;
  }

  /// Analyses user tasting entries and brew flavour tags to surface palate
  /// trends: category shares, average intensity, top descriptors,
  /// recent-vs-earlier shifts, and descriptors linked to high-rated brews.
  static PalateSummary analyzePalate({
    required List<FlavourEntry> entries,
    required List<BrewSession> brews,
    double highRatingThreshold = 4.0,
    int topLimit = 6,
  }) {
    final categoryCounts = <String, int>{};
    final intensitySums = <String, double>{};
    final intensityCounts = <String, int>{};
    final descriptorCounts = <String, int>{};
    final descriptorCategories = <String, String>{};

    // High-rated brew descriptor tracking.
    final ratingSums = <String, double>{};
    final ratingCounts = <String, int>{};
    final brewById = <int, BrewSession>{for (final b in brews) b.id: b};

    void recordItem(String category, String descriptor, {double? intensity}) {
      final cleanDesc = descriptor.trim();
      if (cleanDesc.isEmpty) return;
      final cleanCat = category.trim().isEmpty
          ? categoryForDescriptor(cleanDesc)
          : category.trim();
      categoryCounts[cleanCat] = (categoryCounts[cleanCat] ?? 0) + 1;
      final key = cleanDesc.toLowerCase();
      descriptorCounts[key] = (descriptorCounts[key] ?? 0) + 1;
      descriptorCategories.putIfAbsent(key, () => cleanCat);
      if (intensity != null) {
        intensitySums[cleanCat] = (intensitySums[cleanCat] ?? 0) + intensity;
        intensityCounts[cleanCat] = (intensityCounts[cleanCat] ?? 0) + 1;
      }
    }

    void recordRating(String descriptor, double rating) {
      final key = descriptor.trim().toLowerCase();
      if (key.isEmpty) return;
      ratingSums[key] = (ratingSums[key] ?? 0) + rating;
      ratingCounts[key] = (ratingCounts[key] ?? 0) + 1;
    }

    for (final entry in entries) {
      recordItem(entry.category, entry.descriptor, intensity: entry.intensity);
      final linkedBrew = entry.brewId == null ? null : brewById[entry.brewId!];
      final rating = linkedBrew?.rating;
      if (rating != null && rating >= highRatingThreshold) {
        recordRating(entry.descriptor, rating);
      }
    }

    for (final brew in brews) {
      for (final tag in brew.flavourTags) {
        final cat = categoryForDescriptor(tag);
        recordItem(cat, tag);
        if (brew.rating != null && brew.rating! >= highRatingThreshold) {
          recordRating(tag, brew.rating!);
        }
      }
    }

    final total = categoryCounts.values.fold<int>(0, (a, b) => a + b);
    final categoryShares = <String, double>{
      for (final e in categoryCounts.entries)
        e.key: total == 0 ? 0 : e.value / total,
    };
    final averageIntensity = <String, double>{
      for (final e in intensitySums.entries)
        e.key: e.value / intensityCounts[e.key]!,
    };

    // Preserve display casing using first match from entries/brews.
    final displayNames = <String, String>{};
    for (final e in entries) {
      displayNames.putIfAbsent(
        e.descriptor.trim().toLowerCase(),
        () => e.descriptor.trim(),
      );
    }
    for (final b in brews) {
      for (final t in b.flavourTags) {
        displayNames.putIfAbsent(t.trim().toLowerCase(), () => t.trim());
      }
    }

    final topDescriptors = [
      for (final e in descriptorCounts.entries)
        DescriptorCount(
          descriptor: displayNames[e.key] ?? e.key,
          category: descriptorCategories[e.key] ?? 'Other',
          count: e.value,
        ),
    ]..sort((a, b) {
        final cmp = b.count.compareTo(a.count);
        return cmp != 0 ? cmp : a.descriptor.compareTo(b.descriptor);
      });

    final highRatingAssociations = [
      for (final e in ratingSums.entries)
        DescriptorAssociation(
          descriptor: displayNames[e.key] ?? e.key,
          category:
              descriptorCategories[e.key] ?? categoryForDescriptor(e.key),
          count: ratingCounts[e.key]!,
          averageRating: e.value / ratingCounts[e.key]!,
        ),
    ]..sort((a, b) {
        final cmp = b.averageRating.compareTo(a.averageRating);
        if (cmp != 0) return cmp;
        final c2 = b.count.compareTo(a.count);
        return c2 != 0 ? c2 : a.descriptor.compareTo(b.descriptor);
      });

    final trend = _computeRecentTrend(entries);

    return PalateSummary(
      totalObservations: total,
      categoryCounts: categoryCounts,
      categoryShares: categoryShares,
      averageIntensityByCategory: averageIntensity,
      topDescriptors: topDescriptors.take(topLimit).toList(),
      highRatingAssociations: highRatingAssociations.take(topLimit).toList(),
      recentTrend: trend,
    );
  }

  static PalateTrend? _computeRecentTrend(List<FlavourEntry> entries) {
    if (entries.length < 2) return null;
    final sorted = [...entries]
      ..sort((a, b) => a.tastedAt.compareTo(b.tastedAt));
    final mid = sorted.length ~/ 2;
    final earlier = sorted.sublist(0, mid);
    final recent = sorted.sublist(mid);

    String? topCategory(List<FlavourEntry> slice) {
      final counts = <String, int>{};
      for (final e in slice) {
        counts[e.category] = (counts[e.category] ?? 0) + 1;
      }
      if (counts.isEmpty) return null;
      return (counts.entries.toList()
            ..sort((a, b) => b.value.compareTo(a.value)))
          .first
          .key;
    }

    final earlierAvg =
        earlier.fold<double>(0, (s, e) => s + e.intensity) / earlier.length;
    final recentAvg =
        recent.fold<double>(0, (s, e) => s + e.intensity) / recent.length;

    return PalateTrend(
      earlierTopCategory: topCategory(earlier),
      recentTopCategory: topCategory(recent),
      intensityDelta: recentAvg - earlierAvg,
      recentAverageIntensity: recentAvg,
    );
  }
}

/// Frequency of a single descriptor across entries and brew tags.
class DescriptorCount {
  const DescriptorCount({
    required this.descriptor,
    required this.category,
    required this.count,
  });

  final String descriptor;
  final String category;
  final int count;
}

/// Descriptor associated with high-rated brews.
class DescriptorAssociation {
  const DescriptorAssociation({
    required this.descriptor,
    required this.category,
    required this.count,
    required this.averageRating,
  });

  final String descriptor;
  final String category;
  final int count;
  final double averageRating;
}

/// Comparison of the recent half of tasting entries against the earlier half.
class PalateTrend {
  const PalateTrend({
    required this.earlierTopCategory,
    required this.recentTopCategory,
    required this.intensityDelta,
    required this.recentAverageIntensity,
  });

  final String? earlierTopCategory;
  final String? recentTopCategory;
  final double intensityDelta;
  final double recentAverageIntensity;

  String get directionLabel {
    if (intensityDelta > 0.25) return 'More intense';
    if (intensityDelta < -0.25) return 'Lighter';
    return 'Steady';
  }
}

/// Aggregate palate insights derived from user entries and brew tags.
class PalateSummary {
  const PalateSummary({
    required this.totalObservations,
    required this.categoryCounts,
    required this.categoryShares,
    required this.averageIntensityByCategory,
    required this.topDescriptors,
    required this.highRatingAssociations,
    required this.recentTrend,
  });

  final int totalObservations;
  final Map<String, int> categoryCounts;
  final Map<String, double> categoryShares;
  final Map<String, double> averageIntensityByCategory;
  final List<DescriptorCount> topDescriptors;
  final List<DescriptorAssociation> highRatingAssociations;
  final PalateTrend? recentTrend;

  bool get isEmpty => totalObservations == 0;
}
