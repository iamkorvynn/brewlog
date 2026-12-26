import 'package:brewlog/domain/logic/photo_timeline.dart';
import 'package:brewlog/domain/logic/saved_filter_engine.dart';
import 'package:brewlog/domain/models/brew_records.dart';
import 'package:brewlog/domain/models/lab_records.dart';
import 'package:flutter_test/flutter_test.dart';

CoffeeBean bean(int id, String name, {String? photo, double remaining = 200}) =>
    CoffeeBean(
      id: id,
      name: name,
      bagSizeGrams: 250,
      remainingGrams: remaining,
      photoPath: photo,
      createdAt: DateTime(2026, 12, id),
      updatedAt: DateTime(2026, 12, id),
    );

BrewSession brew(int id, {double? rating, bool favourite = false}) =>
    BrewSession(
      id: id,
      beanId: 1,
      brewedAt: DateTime(2026, 12, id),
      doseGrams: 15,
      yieldGrams: 240,
      rating: rating,
      isFavourite: favourite,
      createdAt: DateTime(2026, 12, id),
      updatedAt: DateTime(2026, 12, id),
    );

SavedFilter filter({
  String scope = 'brews',
  double? minRating,
  bool favouritesOnly = false,
  String? query,
}) => SavedFilter(
  id: 1,
  name: 'Test filter',
  scope: scope,
  queryText: query,
  minRating: minRating,
  favouritesOnly: favouritesOnly,
  createdAt: DateTime(2026, 12, 1),
  updatedAt: DateTime(2026, 12, 1),
);

void main() {
  final brews = [
    brew(1, rating: 4.5, favourite: true),
    brew(2, rating: 3),
    brew(3, rating: 5),
    brew(4),
  ];
  test('saved brew filter by rating and favourites', () {
    expect(
      SavedFilterEngine.applyToBrews(filter(minRating: 4.5), brews).length,
      2,
    );
    expect(
      SavedFilterEngine.applyToBrews(
        filter(favouritesOnly: true),
        brews,
      ).single.id,
      1,
    );
  });
  test('saved bean filter by text', () {
    final beans = [bean(1, 'Huila'), bean(2, 'Guji')];
    expect(
      SavedFilterEngine.applyToBeans(
        filter(scope: 'beans', query: 'guji'),
        beans,
      ).single.name,
      'Guji',
    );
  });
  test('matchCount and describe', () {
    final f = filter(minRating: 4, favouritesOnly: true);
    expect(SavedFilterEngine.matchCount(f, beans: const [], brews: brews), 1);
    expect(SavedFilterEngine.describe(f), contains('favourites'));
    expect(SavedFilterEngine.describe(f), contains('4.0+'));
  });
  test('validate filter', () {
    expect(SavedFilterEngine.validate(name: ' ', scope: 'brews'), isNotNull);
    expect(SavedFilterEngine.validate(name: 'x', scope: 'bogus'), isNotNull);
    expect(SavedFilterEngine.validate(name: 'x', scope: 'beans'), isNull);
  });
  test('photo timeline merges and sorts newest first', () {
    final items = PhotoTimeline.build(
      beans: [
        bean(1, 'Huila', photo: '/tmp/a.jpg'),
        bean(2, 'No photo'),
      ],
      brewPhotos: [
        BrewPhoto(
          id: 7,
          beanId: 1,
          photoPath: '/tmp/b.jpg',
          caption: 'Pour',
          takenAt: DateTime(2026, 12, 20),
          createdAt: DateTime(2026, 12, 20),
        ),
      ],
      beansById: {1: bean(1, 'Huila')},
    );
    expect(items.length, 2);
    expect(items.first.brewPhotoId, 7);
    expect(items.first.title, 'Huila');
    expect(items.last.brewPhotoId, isNull);
    expect(PhotoTimeline.byMonth(items).keys, ['2026-12']);
  });
}
