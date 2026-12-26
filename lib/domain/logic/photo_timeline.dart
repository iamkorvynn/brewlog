import '../models/brew_records.dart';
import '../models/lab_records.dart';

/// One item on the photo timeline (bean bag photo or brew photo).
class PhotoTimelineItem {
  const PhotoTimelineItem({
    required this.photoPath,
    required this.takenAt,
    required this.title,
    this.caption,
    this.brewPhotoId,
  });

  final String photoPath;
  final DateTime takenAt;
  final String title;
  final String? caption;

  /// Set when this came from a deletable BrewPhoto record.
  final int? brewPhotoId;
}

/// Merges bean bag photos and brew photos into one chronological timeline.
abstract final class PhotoTimeline {
  static List<PhotoTimelineItem> build({
    required List<CoffeeBean> beans,
    required List<BrewPhoto> brewPhotos,
    Map<int, CoffeeBean> beansById = const {},
  }) {
    final items = <PhotoTimelineItem>[
      for (final bean in beans)
        if (bean.photoPath != null && bean.photoPath!.isNotEmpty)
          PhotoTimelineItem(
            photoPath: bean.photoPath!,
            takenAt: bean.createdAt,
            title: bean.name,
            caption: bean.roaster,
          ),
      for (final photo in brewPhotos)
        PhotoTimelineItem(
          photoPath: photo.photoPath,
          takenAt: photo.takenAt,
          title: beansById[photo.beanId]?.name ?? 'Brew photo',
          caption: photo.caption,
          brewPhotoId: photo.id,
        ),
    ]..sort((a, b) => b.takenAt.compareTo(a.takenAt));
    return items;
  }

  /// Groups timeline items by month label `YYYY-MM`, newest first.
  static Map<String, List<PhotoTimelineItem>> byMonth(
    List<PhotoTimelineItem> items,
  ) {
    final grouped = <String, List<PhotoTimelineItem>>{};
    for (final item in items) {
      final key =
          '${item.takenAt.year}-${item.takenAt.month.toString().padLeft(2, '0')}';
      grouped.putIfAbsent(key, () => []).add(item);
    }
    return grouped;
  }
}
