import 'package:flutter_test/flutter_test.dart';
import 'package:shopmate/services/storage_service.dart';
import 'package:shopmate/services/wishlist_repository.dart';
import 'package:shopmate/state/wishlist_provider.dart';

void main() {
  late WishlistProvider wishlist;

  setUp(() async {
    wishlist = WishlistProvider(WishlistRepository(InMemoryStore()));
    await wishlist.load();
  });

  group('WishlistProvider', () {
    test('starts empty', () {
      expect(wishlist.productIds, isEmpty);
    });

    test('toggle adds a product id not already present', () async {
      await wishlist.toggle('p001');
      expect(wishlist.contains('p001'), isTrue);
    });

    test('toggle removes a product id already present', () async {
      await wishlist.toggle('p001');
      await wishlist.toggle('p001');
      expect(wishlist.contains('p001'), isFalse);
    });

    test('remove deletes a specific id without affecting others', () async {
      await wishlist.toggle('p001');
      await wishlist.toggle('p002');
      await wishlist.remove('p001');
      expect(wishlist.contains('p001'), isFalse);
      expect(wishlist.contains('p002'), isTrue);
    });

    test('wishlist contents survive a reload from the same store', () async {
      await wishlist.toggle('p003');
      await wishlist.toggle('p004');
      final reloaded = WishlistProvider(wishlist.repository);
      await reloaded.load();
      expect(reloaded.contains('p003'), isTrue);
      expect(reloaded.contains('p004'), isTrue);
      expect(reloaded.productIds.length, 2);
    });
  });
}
