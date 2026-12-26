import 'package:brewlog/domain/logic/wishlist_organizer.dart';
import 'package:brewlog/domain/models/lab_records.dart';
import 'package:flutter_test/flutter_test.dart';

WishlistItem item(
  String name, {
  String kind = 'beans',
  int priority = 3,
  double? price,
  bool done = false,
  int day = 1,
}) => WishlistItem(
  id: day,
  name: name,
  kind: kind,
  priority: priority,
  estimatedPrice: price,
  isDone: done,
  createdAt: DateTime(2026, 12, day),
  updatedAt: DateTime(2026, 12, day),
);

RoasterEntry roaster(String name, {double? rating, String? location}) =>
    RoasterEntry(
      id: name.length,
      name: name,
      rating: rating,
      location: location,
      createdAt: DateTime(2026, 12, 1),
      updatedAt: DateTime(2026, 12, 1),
    );

void main() {
  final items = [
    item('Low priority', priority: 1, day: 1),
    item('High priority', priority: 5, price: 800, day: 2),
    item('Done wish', priority: 5, price: 500, done: true, day: 3),
    item('Cafe visit', kind: 'cafe', priority: 4, day: 4),
  ];
  test('sorted: open by priority, done last', () {
    expect(WishlistOrganizer.sorted(items).map((i) => i.name), [
      'High priority',
      'Cafe visit',
      'Low priority',
      'Done wish',
    ]);
  });
  test('filterByKind', () {
    expect(
      WishlistOrganizer.filterByKind(items, 'cafe').single.name,
      'Cafe visit',
    );
    expect(WishlistOrganizer.filterByKind(items, null).length, 4);
  });
  test('open totals and counts', () {
    expect(WishlistOrganizer.openEstimatedTotal(items), 800);
    expect(WishlistOrganizer.openCount(items), 3);
    expect(WishlistOrganizer.countByKind(items)['beans'], 2);
  });
  test('roasters sorted by rating, unrated last', () {
    final roasters = [
      roaster('Unrated'),
      roaster('Great', rating: 5),
      roaster('Good', rating: 4),
    ];
    expect(WishlistOrganizer.roastersSorted(roasters).map((r) => r.name), [
      'Great',
      'Good',
      'Unrated',
    ]);
    expect(WishlistOrganizer.averageRoasterRating(roasters), 4.5);
    expect(WishlistOrganizer.averageRoasterRating([roaster('X')]), isNull);
  });
  test('search roasters by name and location', () {
    final roasters = [
      roaster('Blue Tokai', location: 'Bengaluru'),
      roaster('Subko', location: 'Mumbai'),
    ];
    expect(
      WishlistOrganizer.searchRoasters(roasters, 'mumbai').single.name,
      'Subko',
    );
    expect(WishlistOrganizer.searchRoasters(roasters, '').length, 2);
  });
  test('validation', () {
    expect(
      WishlistOrganizer.validateItem(
        name: ' ',
        priority: 3,
        estimatedPrice: null,
      ),
      isNotNull,
    );
    expect(
      WishlistOrganizer.validateItem(
        name: 'x',
        priority: 9,
        estimatedPrice: null,
      ),
      isNotNull,
    );
    expect(
      WishlistOrganizer.validateItem(
        name: 'x',
        priority: 3,
        estimatedPrice: -1,
      ),
      isNotNull,
    );
    expect(WishlistOrganizer.validateRoaster(name: 'x', rating: 6), isNotNull);
    expect(WishlistOrganizer.validateRoaster(name: 'x'), isNull);
  });
}
