/// Static reference flavour lexicon (copy only — never seeded as user data)
/// plus validation, lookup, and search helpers.
library;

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
}
